import 'package:flutter/material.dart';

class WidgetsPantalla extends StatefulWidget {
  const WidgetsPantalla({super.key});

  @override
  State<WidgetsPantalla> createState() => _WidgetsPantallaState();
}

class _WidgetsPantallaState extends State<WidgetsPantalla> {
  bool _switchValor = true ;
  bool _checkboxValor = true ;
  double _sliderValor= 0.5 ;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ventana 2: Widgets'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          showDialog(context: context , builder: (context) => AlertDialog(
            title: Text('Politicas de privacidad'),
            content: Text('Este mensaje es el contenido de la alerta'),
            actions: [
              TextButton(onPressed: () =>Navigator.pop(context), child: Text('Cerrar') )
            ],
          ),);
        },
        child: Icon(Icons.message),
      ),
      body: ListView(
        children: [
          Text('Tipografria del (textTheme)',
           style: Theme.of(context).textTheme.titleLarge),
           Text('este es un parrafo usando bodylarge',
            style: Theme.of(context).textTheme.bodyLarge),
            SizedBox(height: 30,),
            Divider(),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                ElevatedButton(onPressed: (){}, child: Text('Evalated')),
                 OutlinedButton(onPressed: (){}, child: Text('OuTlide')),
                 TextButton(onPressed: (){}, child: Text('TextButton')),
              ],
            ),
            SizedBox(height: 30,),
            Divider(),
            SizedBox(height: 20,),
            Text('Inputs del (textTheme)',
                        style: Theme.of(context).textTheme.titleLarge),
            SizedBox(height: 20,),
            TextField(
              decoration: InputDecoration(
                labelText: 'Correo Electronico',
                prefixIcon: Icon(Icons.email)
              ),
            ),
            SizedBox(height: 20,),
            TextField(
              decoration: InputDecoration(
                labelText: 'Telefono',
                prefixIcon: Icon(Icons.phone)
              ),
            ),
            SizedBox(height: 25,),
            const Divider(),
            Text('Cards del textTheme',
            style: Theme.of(context).textTheme.titleLarge),
            SizedBox(height: 25,),
            Card(
              child: Padding(
                padding: EdgeInsets.all(15),
                child: Column(
                  children: [
                    SwitchListTile(
                      title: Text('Activar notificaciones'),
                      value: _switchValor, 
                      onChanged: (val)=>setState(() {
                        _switchValor= val;
                      })),
                      CheckboxListTile(
                        title: const Text('Aceptar terminos'),
                        value: _checkboxValor, 
                        onChanged: (val)=> setState(() =>  _checkboxValor=val ?? false),
                      ),
                        Slider(
                          value: _sliderValor, 
                          onChanged: (val)=> setState(() {_sliderValor=val;
                            
                          }))
    
                      
                  ],
                ),)
            ),
            Text('Chips (chipTheme)', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          const Wrap(
            spacing: 8,
            children: [
              Chip(label: Text('Flutter')),
              Chip(label: Text('Dart')),
              Chip(label: Text('Material 3')),
            ],
          ),
              
       
        ],
      )
    );
  }
}