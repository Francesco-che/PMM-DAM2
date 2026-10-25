import 'package:flutter/material.dart';

class SliderScreen extends StatefulWidget {
  const SliderScreen({super.key});

  @override
  State<SliderScreen> createState() => _SliderScreenState();
}

class _SliderScreenState extends State<SliderScreen> {
  double _valorSlider = 100.0;
  bool _valorCheckBox = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sliders'),
      ),
      body: Container(
        padding: const EdgeInsets.only(top: 50.0),
        child: Column(
          children: [
            _crearSlider(),
            _crearCheckBox(),
            _crearSwitch(),
            Expanded(child: _crearImatge()),
          ],
        ),
      ),
    );
  }

  Widget _crearSlider() {
    return Slider(
      activeColor: Color.fromARGB(255, 3, 48, 172),
      label: 'Grandària de la imatge',
      // divisions: 20,
      value: _valorSlider,
      min: 10.0,
      max: 400.0,
      onChanged: (_valorCheckBox)
          ? null
          : (valor) {
              setState(() {
                _valorSlider = valor;
              });
            },
    );
  }

  Widget _crearCheckBox() {
    return CheckboxListTile(
      title: const Text('Bloquejar Slider'),
      value: _valorCheckBox,
      onChanged: (estat) {
        setState(() {
          _valorCheckBox = estat ?? false;
        });
      },
    );
  }

  Widget _crearSwitch() {
    return SwitchListTile(
      title: const Text('Bloquejar Slider'),
      value: _valorCheckBox,
      onChanged: (estat) {
        setState(() {
          _valorCheckBox = estat;
        });
      },
    );
  }

  Widget _crearImatge() {
    return Image(
      image: const NetworkImage('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcREMNgLO74Kbb_mn5ImVQkPVjvGbXr3HthNpKsPzc_paQVYGJtD7c7jpxE&s=10'),
      width: _valorSlider,
      fit: BoxFit.contain,
    );
  }
}