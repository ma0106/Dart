import 'package:flutter/material.dart';
import 'package:flutter_components/widgets/widgets.dart';

class InputsScreen extends StatelessWidget {
   
  const InputsScreen({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {

    final myFormKey = GlobalKey<FormState>();
    
    final Map<String, String> formValues = {
      'nombre': 'Jason',
      'apellidos': 'Duval',
      'e-mail': 'jason@gta.com',
      'password': 'ilovelucia',
      'role': 'usuario',
      };

    return Scaffold(
      appBar: AppBar(
        title: const Text('Formularios: Inputs'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
         child: Form(
          key: myFormKey,
           child: Column(
             children: [
               CustomTextFormField(
                 hintText: 'Nombre',
                 labelText: 'Nombre de usuario',
                 helperText: 'Solo letras',
                 suffixIcon: Icons.person,
                 icon: Icons.person_outline,
               ),
               SizedBox(height: 30),
               CustomTextFormField(
                 hintText: 'Apellidos',
                 labelText: 'Apellidos de usuario',
                 icon: Icons.person_outline,
               ),
               SizedBox(height: 30),
               CustomTextFormField(
                 hintText: 'E-mail',
                 labelText: 'E-mail del usuario',
                 icon: Icons.alternate_email,
                 keyboardType: TextInputType.emailAddress,
               ),
               SizedBox(height: 30),
               CustomTextFormField(
                 hintText: 'Contraseña',
                 labelText: 'Contraseña del usuario',
                 icon: Icons.lock,
                 keyboardType: TextInputType.text,
                 obscureText: true,
               ),
                SizedBox(height: 50),
                ElevatedButton(
                  child: SizedBox(
                    width: double.infinity,
                    child: Center(child: Text('Enviar Formulario')),
                  ),
                  onPressed: () {
                    FocusScope.of(context).requestFocus(FocusNode());

                    if(!myFormKey.currentState!.validate()){
                      print('Formulario no válido');
                      return;
                    }
                    print(formValues);
                  },
                )
             ],
           ),
         ),
      ),
    );
  }
}

