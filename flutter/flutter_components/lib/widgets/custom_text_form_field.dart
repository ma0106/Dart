import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
     autofocus: true,
     initialValue: 'Jason Duval',
     textCapitalization: TextCapitalization.words,
     onChanged: (value) {
       print('value: $value');
     },
     validator: (value) {
       if(value!.length < 3) return 'Mínimo 3 caracteres';{
       }
     },
     autovalidateMode: AutovalidateMode.onUserInteraction,
     decoration:InputDecoration(
       hintText:'Ingrese el nombre',
       labelText: 'Nombre',
       helperText: 'Solo letras',
       suffixIcon: Icon(Icons.people_outlined),
       //prefixIcon: Icon(Icons.people_outlined),
       icon: Icon(Icons.verified_user_outlined),
       /*border: OutlineInputBorder(
         borderRadius: BorderRadius.only(bottomLeft: Radius.circular(10), topRight: Radius.circular(10))
       )*/
     ),
    );
  }
}