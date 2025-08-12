import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SnackbarScreen extends StatelessWidget {
  static const name = 'snackbarscreen_screen';

  const SnackbarScreen({super.key});

  void showCustomSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).clearSnackBars();

    final snackBar = SnackBar(content: const Text('Hola'),
    action: SnackBarAction(label: 'OK', onPressed: () {
    
    },),
    duration: Duration(seconds: 2),
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);

  }

  void openDialog(BuildContext context){
    showDialog(
      barrierDismissible: false,
      context: context, builder: (context) => AlertDialog(
        title: const Text('Estas seguro?'),
        content: const Text('Bla Bla Bla Bla Bla Bla Bla Bla Bla Bla Bla Bla Bla Bla Bla'),
        actions: [
          TextButton(onPressed:() => context.pop(), child: const Text('Cancelar')),

          FilledButton(onPressed: () => context.pop(), child: const Text('Aceptar'))
        ],
      ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Snack bar')),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FilledButton.tonal(onPressed: () {
              showAboutDialog(
                context: context,
                children: [
                  Text('Press View licenses to read the licenses')
                ]
                );
            },
             child: Text('Licencias')
            ),
             FilledButton.tonal(onPressed: () {
              openDialog(context);
            },
             child: Text('Mostrar dialogo')
            )
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton.extended(
        label: Text('Mostrar Snackbar'),
        icon: Icon(Icons.remove),
        onPressed: () => showCustomSnackBar(context)
      ),
    );
  }
}
