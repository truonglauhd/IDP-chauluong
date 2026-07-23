import 'dart:convert';

import 'package:flutter/material.dart';

import 'order.dart';
import 'order_data.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Order App',
      home: const OrderPage(),
    );
  }
}

class OrderPage extends StatefulWidget {
  const OrderPage({super.key});

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {

  List<Order> orders = [];
  List<Order> filteredOrders = [];

  final itemController = TextEditingController();
  final itemNameController = TextEditingController();
  final priceController = TextEditingController();
  final quantityController = TextEditingController();
  final currencyController = TextEditingController();
  final searchController = TextEditingController();

  @override
  void initState() {
    super.initState();

    List json = jsonDecode(orderJson);

    orders = json.map((e) => Order.fromJson(e)).toList();

    filteredOrders = List.from(orders);
  }

  void addOrder() {

    if(itemController.text.isEmpty ||
        itemNameController.text.isEmpty ||
        priceController.text.isEmpty ||
        quantityController.text.isEmpty ||
        currencyController.text.isEmpty){
      return;
    }

    setState(() {

      orders.add(

        Order(

          item: itemController.text,
          itemName: itemNameController.text,
          price: double.parse(priceController.text),
          currency: currencyController.text,
          quantity: int.parse(quantityController.text),

        ),

      );

      filteredOrders = List.from(orders);

      itemController.clear();
      itemNameController.clear();
      priceController.clear();
      quantityController.clear();
      currencyController.clear();

    });

  }

  void search(String keyword){

    setState(() {

      filteredOrders = orders.where((element){

        return element.itemName.toLowerCase().contains(keyword.toLowerCase());

      }).toList();

    });

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("My Order"),
      ),

      body: Padding(

        padding: const EdgeInsets.all(16),

        child: Column(

          children: [

            TextField(
              controller: searchController,
              decoration: const InputDecoration(
                labelText: "Search Item Name",
              ),
              onChanged: search,
            ),

            const SizedBox(height:20),

            TextField(
              controller: itemController,
              decoration: const InputDecoration(
                labelText: "Item",
              ),
            ),

            TextField(
              controller: itemNameController,
              decoration: const InputDecoration(
                labelText: "Item Name",
              ),
            ),

            TextField(
              controller: priceController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Price",
              ),
            ),

            TextField(
              controller: quantityController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Quantity",
              ),
            ),

            TextField(
              controller: currencyController,
              decoration: const InputDecoration(
                labelText: "Currency",
              ),
            ),

            const SizedBox(height:20),

            ElevatedButton(

              onPressed: addOrder,

              child: const Text("Add Order"),

            ),

            const SizedBox(height:20),

            Expanded(

              child: SingleChildScrollView(

                scrollDirection: Axis.horizontal,

                child: SingleChildScrollView(

                  child: DataTable(

                    columns: const [

                      DataColumn(label: Text("Item")),

                      DataColumn(label: Text("Item Name")),

                      DataColumn(label: Text("Price")),

                      DataColumn(label: Text("Quantity")),

                      DataColumn(label: Text("Currency")),

                    ],

                    rows: filteredOrders.map((e){

                      return DataRow(

                        cells: [

                          DataCell(Text(e.item)),

                          DataCell(Text(e.itemName)),

                          DataCell(Text(e.price.toString())),

                          DataCell(Text(e.quantity.toString())),

                          DataCell(Text(e.currency)),

                        ],

                      );

                    }).toList(),

                  ),

                ),

              ),

            )

          ],

        ),

      ),

    );

  }

}