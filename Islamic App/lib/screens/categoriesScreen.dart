import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nor_al_eslam/constants/colors.dart';
import 'package:nor_al_eslam/models/ad3ya_azkar_model.dart';
import 'package:nor_al_eslam/widgets/ad3ya_zikrCard.dart';

class Categoriesscreen extends StatefulWidget {
  const Categoriesscreen({super.key});

  @override
  State<Categoriesscreen> createState() => _CategoriesscreenState();
}

class _CategoriesscreenState extends State<Categoriesscreen> {
  List<Ad3yaAzkarModel>? _categoriesList;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final String response = await rootBundle.loadString('assets/data/ad3ya_azkar.json');
      final List<dynamic> data = json.decode(response);
      
      if (mounted) {
        setState(() {
          _categoriesList = data.map((e) => Ad3yaAzkarModel.fromJson(e)).toList();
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
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "أدعية و أذكار",
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator(color: AppColors.accent));
    }

    if (_error != null) {
      return Center(child: Text('Error: $_error'));
    }

    if (_categoriesList == null || _categoriesList!.isEmpty) {
      return const Center(child: Text('No Data'));
    }

    return ListView.builder(
      physics: const BouncingScrollPhysics(), 
      itemCount: _categoriesList!.length,
      itemBuilder: (context, index) {
        final model = _categoriesList![index];
        
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(4.0),
              child: Ad3yaZikrcard(ad3yaAzkarModel: model),
            ),
          ),
        );
      },
    );
  }
}