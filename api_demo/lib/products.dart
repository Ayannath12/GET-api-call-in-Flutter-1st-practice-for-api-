import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Products extends StatefulWidget {
  const Products({super.key});

  @override
  State<Products> createState() => _ProductsState();
}

class _ProductsState extends State<Products> {
  List<dynamic> products = [];

  @override
  void initState() {
    fetchProducts();
    // TODO: implement initState
    super.initState();
  }

  Future<void> fetchProducts() async {
    final response = await http.get(
      Uri.parse('https://fakestoreapi.com/products'),
    );
    if (response.statusCode == 200) {
     
     setState(() {
       products = jsonDecode(response.body);
     });
      
    } else {
      throw Exception('Failed to load products');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text('Products')),
    body: ListView.builder(
      itemCount: products.length ,
      itemBuilder: (context, index) {
      final item = products[index];
      return ListTile(
        leading: Image.network(item["image"],width: 50,height: 50,)  ,
        title:Text(item["title"]) ,
        subtitle:Text(item["price"].toString()),
      );
    } ,
    
    ));
  }
}
