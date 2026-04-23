import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nor_al_eslam/constants/colors.dart';
import 'package:nor_al_eslam/models/umrah_model.dart';

class UmrahScreen extends StatefulWidget {
  const UmrahScreen({super.key});

  @override
  State<UmrahScreen> createState() => _UmrahScreenState();
}

class _UmrahScreenState extends State<UmrahScreen> {
  UmrahModel? _umrahModel;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final String response =
          await rootBundle.loadString('assets/data/umrah.json');
      final data = json.decode(response);
      if (mounted) {
        setState(() {
          _umrahModel = UmrahModel.fromJson(data);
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
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (_error != null) {
      return Scaffold(
        body: Center(child: Text('Error: $_error')),
      );
    }

    if (_umrahModel == null) {
      return const Scaffold(
        body: Center(child: Text('لا توجد بيانات')),
      );
    }

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text(_umrahModel!.worship),
          bottom: const TabBar(
            labelStyle: TextStyle(fontSize: 18),
            tabAlignment: TabAlignment.start,
            dividerColor: AppColors.background,
            isScrollable: true,
            indicatorColor: AppColors.accent,
            labelColor: AppColors.accent,
            tabs: [
              Tab(text: 'معلومات عامة'),
              Tab(text: 'المناسك'),
              Tab(text: 'نصائح'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildGeneralInfoTab(),
            _buildRitualsTab(),
            _buildTipsTab(),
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
          _buildInfoCard('التعريف', _umrahModel!.definition, Icons.book),
          _buildInfoCard('الحكم', _umrahModel!.ruling, Icons.gavel),
          _buildInfoCard('أفضل وقت', _umrahModel!.bestTime, Icons.access_time),
          _buildSectionHeader('الأركان'),
          _buildWrapChips(_umrahModel!.pillars, AppColors.cardBackground),
          _buildSectionHeader('الواجبات'),
          _buildWrapChips(_umrahModel!.obligations, AppColors.cardBackground),
        ],
      ),
    );
  }

  Widget _buildRitualsTab() {
    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: _umrahModel!.rituals.length,
      itemBuilder: (context, index) {
        final ritual = _umrahModel!.rituals[index];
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
                style: const TextStyle(color: AppColors.accent),
              ),
            ),
            title: Text(
              ritual.name,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.accent,
              ),
            ),
            subtitle: Text(
              ritual.ruling,
              style: const TextStyle(color: AppColors.textSecondary),
            ),
            childrenPadding: const EdgeInsets.all(16.0),
            expandedCrossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                ritual.description,
                style: const TextStyle(
                  fontSize: 16,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 12),
              if (ritual.miqats != null) ...[
                _buildSectionHeader('الاماكن'),
                ...ritual.miqats!.toList().map(
                      (m) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.location_on,
                              size: 16,
                              color: AppColors.icons,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${m.key}: ',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppColors.accent,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                m.value,
                                style: const TextStyle(
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
              ],
              if (ritual.actions != null) ...[
                _buildSectionHeader('الأعمال'),
                _buildBulletList(ritual.actions!),
              ],
              if (ritual.prohibitions != null) ...[
                _buildSectionHeader('المحظورات'),
                _buildBulletList(ritual.prohibitions!),
              ],
              if (ritual.talbiyahText != null) ...[
                _buildSectionHeader('صيغة التلبية'),
                Container(
                  padding: const EdgeInsets.all(12),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    ritual.talbiyahText!,
                    style: const TextStyle(
                      fontSize: 18,
                      fontFamily: 'Uthmanic',
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
              if (ritual.conditions != null) ...[
                _buildSectionHeader('الشروط'),
                _buildBulletList(ritual.conditions!),
              ],
              if (ritual.duaBetweenCorners != null)
                _buildInfoRow(
                  'الدعاء بين الركنين:',
                  ritual.duaBetweenCorners!,
                ),
              if (ritual.location != null)
                _buildInfoRow('المكان:', ritual.location!),
              if (ritual.recitation != null) ...[
                _buildSectionHeader('القراءة في الركعتين'),
                _buildInfoRow(
                  'الركعة الأولى:',
                  ritual.recitation!.firstRakah,
                ),
                _buildInfoRow(
                  'الركعة الثانية:',
                  ritual.recitation!.secondRakah,
                ),
              ],
              if (ritual.duaSafaMarwa != null)
                _buildInfoRow(
                  'الدعاء عند الصفا والمروة:',
                  ritual.duaSafaMarwa!,
                ),
              if (ritual.forMen != null)
                _buildInfoRow('للرجال:', ritual.forMen!),
              if (ritual.forWomen != null)
                _buildInfoRow('للنساء:', ritual.forWomen!),
              if (ritual.afterCompletion != null)
                _buildAlertBox(ritual.afterCompletion!),
              if (ritual.notes != null) ...[
                _buildSectionHeader('ملاحظات'),
                _buildBulletList(ritual.notes!),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildTipsTab() {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        _buildSectionHeader('نصائح عامة للمعتمر'),
        Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: _buildBulletList(_umrahModel!.generalTips),
          ),
        ),
      ],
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
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColors.accent,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    content,
                    style: const TextStyle(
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
          style: const TextStyle(color: Colors.black87, fontSize: 16),
          children: [
            TextSpan(
              text: '$label ',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.accent,
              ),
            ),
            TextSpan(
              text: value,
              style: const TextStyle(color: AppColors.textSecondary),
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
        style: const TextStyle(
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
              label: Text(item, style: const TextStyle(color: AppColors.accent)),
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
                  const Text(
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
                      style: const TextStyle(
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
        color: Colors.orange.shade50,
        border: Border.all(color: Colors.orange.shade200),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          const Icon(Icons.lightbulb_outline, color: Colors.orange),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: AppColors.textSecondary),
            ),
          ),
        ],
      ),
    );
  }
}