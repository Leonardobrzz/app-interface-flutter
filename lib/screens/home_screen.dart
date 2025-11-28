import 'package:flutter/material.dart';
import '../widgets/custom_drawer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, String>> registros = [
    {
      'nome': 'Leonardo Alves',
      'email': 'leonardoalves@alu.ufc',
      'grupo': 'Moderadores'
    },
      {
      'nome': 'elisa maria',
      'email': 'elisamaria@alu.ufc',
      'grupo': 'Moderadores'
    },

    
  ];

  List<Map<String, String>> registrosFiltrados = [];

  @override
  void initState() {
    super.initState();
    registrosFiltrados = registros;
  }

  void _filtrarRegistros(String query) {
    setState(() {
      if (query.isEmpty) {
        registrosFiltrados = registros;
      } else {
        registrosFiltrados = registros.where((registro) {
          return registro['nome']!.toLowerCase().contains(query.toLowerCase()) ||
                 registro['email']!.toLowerCase().contains(query.toLowerCase()) ||
                 registro['grupo']!.toLowerCase().contains(query.toLowerCase());
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tela Inicial'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      drawer: const CustomDrawer(),
      body: Column(
        children: [
          // Contador de usuários
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.blue.shade200),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.people, size: 24, color: Colors.blue),
                const SizedBox(width: 8),
                Text(
                  'Usuários: ${registros.length}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
          ),

          // Barra de pesquisa
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              controller: _searchController,
              onChanged: _filtrarRegistros,
              decoration: InputDecoration(
                hintText: 'Pesquisar...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          _filtrarRegistros('');
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                filled: true,
                fillColor: Colors.grey.shade100,
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Lista de registros
          Expanded(
            child: registrosFiltrados.isEmpty
                ? const Center(
                    child: Text(
                      'Nenhum registro encontrado',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: registrosFiltrados.length,
                    itemBuilder: (context, index) {
                      final registro = registrosFiltrados[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(16),
                          leading: CircleAvatar(
                            backgroundColor: Colors.blue,
                            child: Text(
                              registro['nome']![0].toUpperCase(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          title: Text(
                            registro['nome']!,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 4),
                              Text(
                                'Email: ${registro['email']}',
                                style: TextStyle(color: Colors.grey.shade700),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'Grupo: ${registro['grupo']}',
                                style: TextStyle(color: Colors.grey.shade700),
                              ),
                            ],
                          ),
                          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Registro ${index + 1} selecionado'),
                                duration: const Duration(seconds: 1),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Adicionar novo registro'),
              duration: Duration(seconds: 1),
            ),
          );
        },
        backgroundColor: Colors.blue,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
