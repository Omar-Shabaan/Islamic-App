import 'package:sakina/widgets/app_ui.dart';
import 'package:sakina/widgets/font_size_slider.dart';
// ignore_for_file: deprecated_member_use, use_super_parameters, unnecessary_string_interpolations

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:sakina/constants/colors.dart';
import 'package:sakina/cubit/prayer_cubit.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:quran/quran.dart' as quran;

class SurahReaderScreen extends StatefulWidget {
  final int initialSurah;
  final int? targetVerse;

  const SurahReaderScreen({
    Key? key,
    required this.initialSurah,
    this.targetVerse,
  }) : super(key: key);

  @override
  State<SurahReaderScreen> createState() => _SurahReaderScreenState();
}

class _SurahReaderScreenState extends State<SurahReaderScreen> {
  late PageController _pageController;
  late int _currentSurah;

  @override
  void initState() {
    super.initState();
    _currentSurah = widget.initialSurah;
    _pageController = PageController(initialPage: widget.initialSurah - 1);
    Hive.box('bookmarks').put('last_surah', _currentSurah);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  String _toArabicNumerals(int number) {
    const Map<String, String> map = {
      '0': '٠',
      '1': '١',
      '2': '٢',
      '3': '٣',
      '4': '٤',
      '5': '٥',
      '6': '٦',
      '7': '٧',
      '8': '٨',
      '9': '٩',
    };
    return number.toString().split('').map((d) => map[d]!).join();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: PageView.builder(
        controller: _pageController,
        reverse: true,
        onPageChanged: (index) {
          setState(() => _currentSurah = index + 1);
          Hive.box('bookmarks').put('last_surah', _currentSurah);
        },
        itemCount: 114,
        itemBuilder: (context, index) {
          return _SurahView(
            surahNumber: index + 1,
            toArabicNumerals: _toArabicNumerals,
            targetVerse: (index + 1 == widget.initialSurah)
                ? widget.targetVerse
                : null,
          );
        },
      ),
    );
  }
}

class _PageBlock {
  final int pageNumber;
  final int surahNumber;
  final List<int> verses;
  final int juz;

  _PageBlock({
    required this.pageNumber,
    required this.surahNumber,
    required this.verses,
    required this.juz,
  });
}

class _SurahView extends StatefulWidget {
  final int surahNumber;
  final String Function(int) toArabicNumerals;
  final int? targetVerse;

  const _SurahView({
    required this.surahNumber,
    required this.toArabicNumerals,
    this.targetVerse,
  });

  @override
  State<_SurahView> createState() => _SurahViewState();
}

class _SurahViewState extends State<_SurahView>
    with AutomaticKeepAliveClientMixin {
  late List<_PageBlock> pageBlocks;

  final ItemScrollController _itemScrollController = ItemScrollController();

  final ItemPositionsListener _itemPositionsListener =
      ItemPositionsListener.create();
  int _currentJuz = 1;
  int _currentHizb = 1;

  @override
  bool get wantKeepAlive => true;

  int _calcHizb(int surah, int verse) {
    int juz = quran.getJuzNumber(surah, verse);
    int juzStarPage = juz == 1 ? 1 : ((juz - 1) * 20) + 2;
    int currentPage = quran.getPageNumber(surah, verse);
    int hizb = ((juz - 1) * 2) + 1;
    if (currentPage - juzStarPage >= 10) {
      hizb += 1;
    }
    return hizb;
  }

  @override
  void initState() {
    super.initState();

    pageBlocks = _buildPageBlocks(widget.surahNumber);
    _currentJuz = quran.getJuzNumber(widget.surahNumber, 1);
    _currentHizb = _calcHizb(widget.surahNumber, 1);

    _itemPositionsListener.itemPositions.addListener(() {
      final positions = _itemPositionsListener.itemPositions.value;
      if (positions.isNotEmpty) {
        int firstIndex = positions
            .where((p) => p.itemTrailingEdge > 0)
            .reduce(
              (min, p) => p.itemLeadingEdge < min.itemLeadingEdge ? p : min,
            )
            .index;
        if (firstIndex >= 0 && firstIndex <= pageBlocks.length) {
          _PageBlock block = pageBlocks[firstIndex > 0 ? firstIndex - 1 : 0];
          int hizb = _calcHizb(block.surahNumber, block.verses.first);
          if (_currentJuz != block.juz || _currentHizb != hizb) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) {
                setState(() {
                  _currentJuz = block.juz;
                  _currentHizb = hizb;
                });
              }
            });
          }
        }
      }
    });

    if (widget.targetVerse != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _scrollToTarget();
      });
    }
  }

  @override
  void didUpdateWidget(covariant _SurahView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.targetVerse != oldWidget.targetVerse &&
        widget.targetVerse != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _scrollToTarget();
      });
    }
  }

  void _scrollToTarget() {
    if (widget.targetVerse == null) return;

    int targetBlockIndex = pageBlocks.indexWhere(
      (block) => block.verses.contains(widget.targetVerse),
    );

    if (targetBlockIndex == -1) return;

    int scrollIndex = targetBlockIndex + 1;

    Future.delayed(const Duration(milliseconds: 200), () {
      if (_itemScrollController.isAttached) {
        _itemScrollController.scrollTo(
          index: scrollIndex,
          duration: const Duration(milliseconds: 900),
          curve: Curves.easeInOutCubic,
        );
      } else {
        Future.delayed(const Duration(milliseconds: 300), _scrollToTarget);
      }
    });
  }

  List<_PageBlock> _buildPageBlocks(int surahNumber) {
    int verseCount = quran.getVerseCount(surahNumber);
    List<_PageBlock> blocks = [];
    int? currentPage;
    List<int> currentVerses = [];

    for (int verse = 1; verse <= verseCount; verse++) {
      int versePage = quran.getPageNumber(surahNumber, verse);

      if (currentPage != null && versePage != currentPage) {
        blocks.add(
          _PageBlock(
            pageNumber: currentPage,
            surahNumber: surahNumber,
            verses: List.from(currentVerses),
            juz: quran.getJuzNumber(surahNumber, currentVerses.first),
          ),
        );
        currentVerses.clear();
      }

      currentPage = versePage;
      currentVerses.add(verse);
    }

    if (currentVerses.isNotEmpty && currentPage != null) {
      blocks.add(
        _PageBlock(
          pageNumber: currentPage,
          surahNumber: surahNumber,
          verses: List.from(currentVerses),
          juz: quran.getJuzNumber(surahNumber, currentVerses.first),
        ),
      );
    }

    return blocks;
  }

  void _showVerseMenu(BuildContext context, int surah, int verse) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.cardBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'سورة ${quran.getSurahNameArabic(surah)} - آية ${widget.toArabicNumerals(verse)}',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                  fontFamily: 'Uthmanic',
                ),
              ),
              const Divider(thickness: 1, height: 30),
              ListTile(
                leading: Icon(
                  Icons.bookmark_add,
                  color: AppColors.accent,
                  size: 28,
                ),
                title: Text(
                  'حفظ في المحفوظات',
                  style: TextStyle(
                    fontSize: 18,
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onTap: () {
                  var box = Hive.box('bookmarks');
                  List savedVerses = box.get(
                    'saved_verses_list',
                    defaultValue: [],
                  );
                  bool isExist = savedVerses.any(
                    (v) => v['surah'] == surah && v['verse'] == verse,
                  );
                  if (!isExist) {
                    savedVerses.add({'surah': surah, 'verse': verse});
                    box.put('saved_verses_list', savedVerses);
                  }
                  Navigator.pop(context);
                  setState(() {});
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        isExist
                            ? 'الآية محفوظة مسبقاً!'
                            : 'تم إضافة الآية للمحفوظات بنجاح!',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Uthmanic',
                          fontSize: 18,
                        ),
                      ),
                      backgroundColor: isExist
                          ? AppColors.accent
                          : AppColors.primary,
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
              ),
              ListTile(
                leading: Icon(Icons.delete_outline, color: AppColors.error),
                title: Text(
                  'حذف من المحفوظات',
                  style: TextStyle(
                    fontSize: 18,
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onTap: () {
                  var box = Hive.box('bookmarks');
                  List savedVerses = box.get(
                    'saved_verses_list',
                    defaultValue: [],
                  );

                  bool isExist = savedVerses.any(
                    (v) => v['surah'] == surah && v['verse'] == verse,
                  );

                  if (isExist) {
                    savedVerses.removeWhere(
                      (v) => v['surah'] == surah && v['verse'] == verse,
                    );
                    box.put('saved_verses_list', savedVerses);
                  }

                  Navigator.pop(context);
                  setState(() {});
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        isExist
                            ? 'تم حذف الآية من المحفوظات بنجاح!'
                            : 'الآية غير محفوظة بالفعل!',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Uthmanic',
                          fontSize: 18,
                        ),
                      ),
                      backgroundColor: isExist
                          ? AppColors.primary
                          : AppColors.error,
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    context.select<PrayerCubit, int>((c) => c.state.fontSize);
    return Column(
      children: [
        SizedBox(height: MediaQuery.paddingOf(context).top + 6),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 12),
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
          decoration: BoxDecoration(
            gradient: kEmerald,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            children: [
              const BackButton(color: Colors.white),
              Expanded(
                child: Column(
                  children: [
                    Text(
                      'سورة ${quran.getSurahNameArabic(widget.surahNumber)}',
                      style: const TextStyle(
                        fontFamily: 'Uthmanic',
                        fontSize: 22,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'الجزء $_currentJuz • الحزب $_currentHizb',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => showFontSizeSheet(context),
                icon: const Icon(Icons.format_size_rounded, color: kGold),
              ),
            ],
          ),
        ),
        Expanded(
          child: ScrollablePositionedList.builder(
            itemScrollController: _itemScrollController,
            itemPositionsListener: _itemPositionsListener,
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
            itemCount: pageBlocks.length + 1,
            itemBuilder: (context, index) {
              if (index == 0) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 8),
                    Container(
                      margin: const EdgeInsets.symmetric(
                        vertical: 18,
                        horizontal: 10,
                      ),
                      padding: const EdgeInsets.symmetric(
                        vertical: 18,
                        horizontal: 20,
                      ),
                      decoration: BoxDecoration(
                        gradient: kEmerald,
                        borderRadius: BorderRadius.circular(26),
                        border: Border.all(color: kGold.withValues(alpha: 0.6)),
                      ),
                      child: Row(
                        children: [
                          const CustomPaint(
                            size: Size(26, 26),
                            painter: CrescentPainter(kGold),
                          ),
                          Expanded(
                            child: Text(
                              'سورة ${quran.getSurahNameArabic(widget.surahNumber)}',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 30,
                                fontFamily: 'Uthmanic',
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const CustomPaint(
                            size: Size(26, 26),
                            painter: CrescentPainter(kGold),
                          ),
                        ],
                      ),
                    ),
                    if (widget.surahNumber != 1 && widget.surahNumber != 9)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Text(
                          quran.basmala,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize:
                                context
                                    .read<PrayerCubit>()
                                    .fontSize
                                    .toDouble() +
                                10.0,
                            fontFamily: 'Uthmanic',
                            color: AppColors.textPrimary.withOpacity(0.7),
                          ),
                        ),
                      ),
                  ],
                );
              }

              int blockIndex = index - 1;
              _PageBlock block = pageBlocks[blockIndex];
              var box = Hive.box('bookmarks');
              List savedVerses = box.get('saved_verses_list', defaultValue: []);

              List<InlineSpan> spans = [];
              final RegExp signsRegex = RegExp(r'([ۖۗۚۙۘۛ])');

              for (int verse in block.verses) {
                bool isSaved = savedVerses.any(
                  (v) =>
                      v['surah'] == widget.surahNumber && v['verse'] == verse,
                );

                Color textColor = isSaved
                    ? AppColors.accent
                    : AppColors.textPrimary.withOpacity(0.7);

                TextDecoration textDecoration = isSaved
                    ? TextDecoration.underline
                    : TextDecoration.none;

                String verseText = quran.getVerse(widget.surahNumber, verse);
                List<String> parts = verseText.split(signsRegex);
                List<Match> matches = signsRegex.allMatches(verseText).toList();

                final tapRecognizer = TapGestureRecognizer()
                  ..onTap = () {
                    _showVerseMenu(context, widget.surahNumber, verse);
                  };

                for (int j = 0; j < parts.length; j++) {
                  if (parts[j].isNotEmpty) {
                    spans.add(
                      TextSpan(
                        text: parts[j],
                        recognizer: tapRecognizer,
                        style: TextStyle(
                          fontFamily: 'Uthmanic',
                          fontSize:
                              context.read<PrayerCubit>().fontSize.toDouble() +
                              4.0,
                          color: textColor,
                          decoration: textDecoration,
                          decorationColor: AppColors.accent,
                          height: 2.0,
                        ),
                      ),
                    );
                  }
                  if (j < matches.length) {
                    spans.add(
                      TextSpan(
                        text: matches[j].group(0),
                        recognizer: tapRecognizer,
                        style: TextStyle(
                          fontFamily: 'Uthmanic',
                          fontSize: 28,
                          color: textColor,
                          decoration: textDecoration,
                          decorationColor: AppColors.accent,
                          height: 2.0,
                        ),
                      ),
                    );
                  }
                }

                spans.add(
                  TextSpan(
                    text: '${widget.toArabicNumerals(verse)}',
                    recognizer: tapRecognizer,
                    style: TextStyle(
                      fontFamily: 'Uthmanic',
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: AppColors.accent.withOpacity(0.4),
                    ),
                  ),
                );
              }

              RichText richTextWidget = RichText(
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.center,
                textWidthBasis: TextWidthBasis.parent,
                text: TextSpan(children: spans),
              );

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 20),
                  richTextWidget,
                  SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: Center(
                      child: Text(
                        widget.toArabicNumerals(block.pageNumber),
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                  Divider(color: AppColors.textSecondary),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
