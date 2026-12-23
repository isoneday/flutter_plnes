import 'package:flutter/material.dart';
import 'package:flutter_app_day1/models/product.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {

  final searchController = TextEditingController();
  List<Product> products = [];
  bool loading = true;
  bool initialized = false;
  bool savingPreference = false;
  bool lowStockOnly = false;
  String? errorMessage;
  int _loadRequest = 0;


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    initialize();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(

    );
  }

  Future<void> initialize() async{
    setState(() {
      loading = true;
      errorMessage =null;
    });
    try {
      // final savedFilter
    } catch (error) {
      if(!mounted)return;
      setState(() {
        loading =false;
        errorMessage="Initializetion failed: $error";
      });
    }
  }
}
