import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sakina/constants/colors.dart';
import 'package:sakina/models/hajj_model.dart';

class HajjScreen extends StatefulWidget {
  const HajjScreen({super.key});

  @override
  State<HajjScreen> createState() => _HajjScreenState();
}

class _HajjScreenState extends State<HajjScreen> {
  HajjModel? _hajjModel;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final String response = await rootBundle.loadString(
        'assets/data/hajj.json',
      );
      final data = json.decode(response);
      if (mounted) {
        setState(() {
          _hajjModel = HajjModel.fromJson(data);
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString();
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (_error != null) {
      return Scaffold(body: Center(child: Text('Error: $_error')));
    }

    if (_hajjModel == null) {
      return const Scaffold(body: Center(child: Text('لا توجد بيانات')));
    }

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: Text(_hajjModel!.worship),
          bottom: TabBar(
            labelStyle: TextStyle(fontSize: 18),
            tabAlignment: TabAlignment.start,
            dividerColor: Colors.transparent,
            isScrollable: true,
            indicatorColor: const Color(0xFFE6B84C),
            unselectedLabelColor: Colors.white70,
            labelColor: const Color(0xFFE6B84C),
            tabs: [
              Tab(text: 'معلومات عامة'),
              Tab(text: 'الأنواع'),
              Tab(text: 'المناسك'),
              Tab(text: 'الكفارات والنصائح'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildGeneralInfoTab(),
            _buildTypesTab(),
            _buildRitualsTab(),
            _buildExpiationsAndTipsTab(),
          ],
        ),
      ),
    );
  }

  Widget _buildGeneralInfoTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildInfoCard('التعريف', _hajjModel!.definition, Icons.menu_book),
          _buildInfoCard('الحكم', _hajjModel!.ruling, Icons.gavel),
          _buildSectionHeader('الأشهر'),
          _buildWrapChips(_hajjModel!.months, AppColors.cardBackground),
          _buildSectionHeader('شروط الاستطاعة'),
          _buildBulletList(_hajjModel!.abilityConditions),
          _buildSectionHeader('الأركان'),
          _buildWrapChips(_hajjModel!.pillars, AppColors.cardBackground),
          _buildSectionHeader('الواجبات'),
          _buildWrapChips(_hajjModel!.obligations, AppColors.cardBackground),
          _buildSectionHeader('السنن'),
          _buildWrapChips(_hajjModel!.sunnahs, AppColors.cardBackground),
        ],
      ),
    );
  }

  Widget _buildTypesTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: _hajjModel!.types.length,
      itemBuilder: (context, index) {
        final type = _hajjModel!.types[index];
        return Card(
          elevation: 3,
          margin: const EdgeInsets.only(bottom: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  type.type,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.accent,
                  ),
                ),
                const Divider(),
                Text(
                  type.description,
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 8),
                if (type.note != null) ...[
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.orange.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.info_outline,
                          size: 20,
                          color: Colors.orange,
                        ),
                        const SizedBox(width: 8),
                        Expanded(child: Text(type.note!)),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildRitualsTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: _hajjModel!.rituals.length,
      itemBuilder: (context, index) {
        final ritual = _hajjModel!.rituals[index];
        return Card(
          elevation: 2,
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ExpansionTile(
            collapsedIconColor: AppColors.textSecondary,
            iconColor: AppColors.accent,
            leading: CircleAvatar(
              backgroundColor: AppColors.background,
              child: Text(
                '${ritual.order}',
                style: TextStyle(color: AppColors.accent),
              ),
            ),
            title: Text(
              ritual.name,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.accent,
              ),
            ),
            subtitle: Text(
              '${ritual.day} - ${ritual.ruling}',
              style: TextStyle(color: AppColors.textSecondary),
            ),
            childrenPadding: const EdgeInsets.all(16.0),
            expandedCrossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (ritual.time != null) _buildInfoRow('الوقت:', ritual.time!),
              if (ritual.actions != null) ...[
                _buildSectionHeader('الأعمال'),
                _buildBulletList(ritual.actions!),
              ],
              if (ritual.prohibitions != null) ...[
                _buildSectionHeader('المحظورات'),
                _buildBulletList(ritual.prohibitions!),
              ],
              if (ritual.talbiyah != null)
                _buildInfoRow('التلبية:', ritual.talbiyah!),
              if (ritual.bestDua != null)
                _buildInfoRow('أفضل الدعاء:', ritual.bestDua!),
              if (ritual.throwingConditions != null) ...[
                _buildSectionHeader('شروط الرمي'),
                _buildBulletList(ritual.throwingConditions!),
              ],
              if (ritual.hadyTypes != null) ...[
                _buildSectionHeader('أنواع الهدي'),
                _buildWrapChips(ritual.hadyTypes!, AppColors.cardBackground),
              ],
              if (ritual.forMen != null)
                _buildInfoRow('للرجال:', ritual.forMen!),
              if (ritual.forWomen != null)
                _buildInfoRow('للنساء:', ritual.forWomen!),
              if (ritual.afterFirstTahallul != null) ...[
                _buildSectionHeader('بعد التحلل الأول'),
                _buildBulletList(ritual.afterFirstTahallul!),
              ],
              if (ritual.jamarat != null) ...[
                _buildSectionHeader('الجمرات'),
                ...ritual.jamarat!.map(
                  (j) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Text(
                      '• ${j.order}: ${j.name} (${j.stonesCount} حصيات)',
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  ),
                ),
              ],
              if (ritual.importantNote != null)
                _buildAlertBox(ritual.importantNote!),
              if (ritual.note != null) _buildAlertBox(ritual.note!),
              if (ritual.description != null)
                Text(
                  ritual.description!,
                  style: TextStyle(color: AppColors.textSecondary),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildExpiationsAndTipsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader('الكفارات (الفدية)'),
          ..._hajjModel!.expiations.map(
            (e) => Card(
              elevation: 2,
              child: ListTile(
                leading: const Icon(
                  Icons.warning_amber_rounded,
                  color: Colors.orange,
                ),
                title: Text(
                  e.violation,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                subtitle: Text(
                  e.expiation,
                  style: TextStyle(color: AppColors.textSecondary),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          _buildSectionHeader('نصائح عامة'),
          _buildBulletList(_hajjModel!.generalTips),
        ],
      ),
    );
  }

  Widget _buildInfoCard(String title, String content, IconData icon) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 30, color: AppColors.icons),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColors.accent,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    content,
                    style: TextStyle(
                      fontSize: 18,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: RichText(
        text: TextSpan(
          style: TextStyle(color: AppColors.textPrimary, fontSize: 16),
          children: [
            TextSpan(
              text: '$label ',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.accent,
              ),
            ),
            TextSpan(
              text: value,
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: AppColors.accent,
        ),
      ),
    );
  }

  Widget _buildWrapChips(List<String> items, Color bgColor) {
    return Wrap(
      spacing: 8.0,
      runSpacing: 8.0,
      children: items
          .map(
            (item) => Chip(
              label: Text(item, style: TextStyle(color: AppColors.accent)),
              backgroundColor: bgColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildBulletList(List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: items
          .map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '• ',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      item,
                      style: TextStyle(
                        fontSize: 18,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildAlertBox(String text) {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.orange.withValues(alpha: 0.12),
        border: Border.all(color: Colors.orange.withValues(alpha: 0.4)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          const Icon(Icons.lightbulb_outline, color: Colors.orange),
          const SizedBox(width: 8),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}
