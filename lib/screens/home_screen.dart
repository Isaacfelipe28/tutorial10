import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/memory_provider.dart';
import 'detail_screen.dart';

class Homescreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final memoryProvider = Provider.of<MemoryProvider>(context);
    final memories = memoryProvider.memories;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Diario de Memórias'),
        centerTitle: true,
      ),
      body: memories.isEmpty
          ? const Center(
        child: Text(
          'Nenhuma memória adicionada ainda.\nClique no botão abaixo para adicionar.',
          style: TextStyle(fontSize: 16,color: Colors.grey)
        )
      )
          : GridView.builder(
        padding: const EdgeInsets.all(8.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 8.0,
          mainAxisSpacing: 8.0,
        ),
        itemCount: memories.length,
        itemBuilder: (context, index) {
          final memory = memories[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailScreen(imagePath: item.imagePath),

                ),
              );
            },

      )
    );
  }
}
