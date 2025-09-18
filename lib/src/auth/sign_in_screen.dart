import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:appquitanda/src/auth/components/custom_text_field.dart';
import 'package:appquitanda/src/auth/sign_up_screen.dart';
import 'package:appquitanda/src/config/custom_colors.dart';
import 'package:flutter/material.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: CustomColors.customSwatchColor,
      body: SingleChildScrollView(
        child: SizedBox(
          height: size.height,
          width: size.width,
          child: Column(

            children: [
              Expanded(child: Column(

                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  /// Nome do App
                  Text.rich(TextSpan(
                    style: TextStyle(fontSize: 40),
                    children: [
                      TextSpan(
                        text: 'Green',
                        style: TextStyle(color: Colors.white,
                        fontWeight: FontWeight.bold)
                      ),
                      TextSpan(
                        text: 'grocer',
                        style: TextStyle(color:CustomColors.customContrastColor)
                      )
                    ]
                  )),

                SizedBox(
                  height: 30,
                  child: DefaultTextStyle(
                    style: TextStyle(fontSize: 25),
                    child: AnimatedTextKit(
                        repeatForever: true,
                        pause: Duration.zero,
                        animatedTexts: [

                      FadeAnimatedText('Frutas'),
                      FadeAnimatedText('Verduras'),
                      FadeAnimatedText('Legumes'),
                      FadeAnimatedText('Carnes'),
                      FadeAnimatedText('Cereias'),
                      FadeAnimatedText('Laticínios'),
                    ]),
                  ),
                )

                ],
              )),
             /// Formulário--------
              Container(
                padding: EdgeInsets.symmetric(horizontal: 32, vertical: 40),

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(45)),
                  color: Colors.white,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [


                    const CustomTextField(icon: Icons.email, label: 'Email'),
                    const CustomTextField(
                      icon: Icons.lock,
                      label: 'Senha',
                      isSecret: true,
                    ),


                  /// Botão Entrar-----------------------
                    
                    SizedBox(
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {},
                        child: Text('Entrar', style: TextStyle(fontSize: 18)),
                      ),
                    ),

                    /// Esqueceu a senha ---------------

                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {},
                        child: Text(
                          'Esqueceu a senha',
                          style: TextStyle(color: CustomColors.customContrastColor),
                        ),
                      ),
                    ),

                    SizedBox(height: 15,),

                    /// Divisor-------------------

                    Row(
                      children: [
                        Expanded(
                          child: Divider(
                            color: Colors.grey.withAlpha(90),
                            thickness: 2,
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: Text('Ou'),
                        ),

                        Expanded(
                          child: Divider(
                            color: Colors.grey.withAlpha(90),
                            thickness: 2,
                          ),
                        ),
                      ],
                    ),

                   /// Criar uma Conta--------------------------

              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: SizedBox(
                  height: 50,
                  child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(
              width: 2,
              color: Colors.green
                        )
                      ),
                      onPressed: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>SignUpScreen()));
                        
                      }, child: Text('Criar conta',style: TextStyle(fontSize: 18),)),
                ),
              )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
