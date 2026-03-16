import 'package:flutter/material.dart';

class HistoricPage extends StatefulWidget {
  const HistoricPage({super.key, required this.historic});
  final List<String> historic;

  @override
  State<HistoricPage> createState() => _HistoricPageState();
}

class _HistoricPageState extends State<HistoricPage> {

  void deleteItem(int index){
    setState(() {
      widget.historic.removeAt(index);
    });
  }

  void editItem(int index) async{
    TextEditingController controller =
        TextEditingController(text: widget.historic[index]);

    final newValue = await showDialog(
      context: context,
      builder: (context){
        return AlertDialog(
          title: const Text("Editar cálculo"),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: "Novo valor",
            ),
          ),
          actions: [
            TextButton(
              onPressed: (){
                Navigator.pop(context);
              },
              child: const Text("Cancelar"),
            ),
            ElevatedButton(
              onPressed: (){
                Navigator.pop(context, controller.text);
              },
              child: const Text("Salvar"),
            )
          ],
        );
      },
    );

    if(newValue != null && newValue.trim().isNotEmpty){
      setState(() {
        widget.historic[index] = newValue;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Histórico"),
        backgroundColor: Colors.pinkAccent,
      ),
      body: widget.historic.isEmpty
          ? const Center(
              child: Text(
                "Nenhum cálculo realizado",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            )
          : ListView.builder(
              itemCount: widget.historic.length,
              itemBuilder: (context, index){
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text("${index + 1}"),
                    ),
                    title: Text(widget.historic[index]),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: (){
                            editItem(index);
                          },
                          icon: const Icon(Icons.edit, color: Colors.blue),
                        ),
                        IconButton(
                          onPressed: (){
                            deleteItem(index);
                          },
                          icon: const Icon(Icons.delete, color: Colors.red),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}