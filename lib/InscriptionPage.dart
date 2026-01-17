import 'package:flutter/material.dart';
import 'package:sama_ufr/EtuPage/EtuPage.dart';
import 'package:sama_ufr/login_page.dart';
import 'package:sama_ufr/service/auth.dart';
import 'package:sama_ufr/AdminPage/AdminHomePage.dart';

class InscriptionPage extends StatefulWidget {
  const InscriptionPage({super.key});

  @override
  State<InscriptionPage> createState() => _InscriptionPageState();
}

class _InscriptionPageState extends State<InscriptionPage> {
  String? typeCompte;

  final TextEditingController prenomController = TextEditingController();
  final TextEditingController nomController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isLoading = false;
  bool hidePassword = true;

  void dispose() {
    prenomController.dispose();
    nomController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  // methode d'inscription

  Future<void> registerUser() async {
    // Implémenter la logique d'inscription avec Firebase Auth ici

    if (emailController.text.isEmpty ||
        passwordController.text.isEmpty ||
        prenomController.text.isEmpty ||
        nomController.text.isEmpty) {
      showMessage("Veuillez remplir tous les champs");
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      // Logique d'inscription ici
      await Auth().createUserWithEmailAndPassword(
        email: emailController.text,
        password: passwordController.text,
      );

      showMessage("Inscription réussie !", isError: false);
      Future.delayed(const Duration(seconds: 1), () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const LoginPage()),
        );
      });
    } catch (e) {
      showMessage("Erreur lors de l'inscription: $e");
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  void showMessage(String message, {bool isError = true}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        children: [
          Container(
            padding: EdgeInsets.all(16.0),
            decoration: BoxDecoration(color: Colors.white),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: Text(
                    'Page d\'inscription',
                    style: TextStyle(
                      fontSize: 28,
                      color: Color(0xFF3498DB),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 50),
                Container(
                  padding: const EdgeInsets.only(left: 25),
                  margin: const EdgeInsets.symmetric(horizontal: 40),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white),
                    borderRadius: BorderRadius.circular(12),
                    color: const Color.fromARGB(255, 237, 235, 235),
                  ),
                  child: TextField(
                    controller: prenomController,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Entrer votre Prenom',
                      labelText: "Prenom",
                      icon: Icon(Icons.person_outline),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.only(left: 25),
                  margin: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white),
                    borderRadius: BorderRadius.circular(12),
                    color: const Color.fromARGB(255, 237, 235, 235),
                  ),
                  child: TextField(
                    controller: nomController,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Votre nom',
                      labelText: "nom",
                      icon: Icon(Icons.person_outline),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.only(left: 25),
                  margin: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white),
                    borderRadius: BorderRadius.circular(12),
                    color: const Color.fromARGB(255, 237, 235, 235),
                  ),
                  child: TextField(
                    controller: emailController,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'email',
                      labelText: "votre email professionnel",
                      icon: Icon(Icons.email_outlined),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.only(left: 25),
                  margin: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white),
                    borderRadius: BorderRadius.circular(12),
                    color: const Color.fromARGB(255, 237, 235, 235),
                  ),
                  child: TextField(
                    obscureText: true,
                    controller: passwordController,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'password',
                      labelText: "definir un mot de passe",
                      icon: Icon(Icons.lock_outline),
                      suffixIcon: Icon(Icons.visibility_off_outlined),
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  margin: const EdgeInsets.symmetric(horizontal: 40),
                  child: Row(
                    children: [
                      Text(
                        "type de compte",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),

                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 40),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 255, 255, 255),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      RadioListTile<String>(
                        title: const Text("Compte Étudiant"),
                        value: "Compte Etudiant",
                        groupValue: typeCompte,
                        onChanged: (value) {
                          setState(() {
                            typeCompte = value;
                          });
                        },
                      ),
                      RadioListTile<String>(
                        title: const Text("Compte Professeur"),
                        value: "Compte Professeur",
                        groupValue: typeCompte,
                        onChanged: (value) {
                          setState(() {
                            typeCompte = value;
                          });
                        },
                      ),
                    ],
                  ),
                ),

                Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 20,
                  ),
                  height: 40,
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (typeCompte == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Veuillez sélectionner un type de compte.',
                            ),
                          ),
                        );
                        return;
                      }
                      isLoading ? null : registerUser();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF3498DB),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: Text(
                      "s'inscrire",
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                ),
                Container(
                  alignment: Alignment.center,
                  margin: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 20,
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(top: 10, right: 5),
                        child: Text("Vous avez déjà un compte?"),
                      ),
                      Padding(
                        padding: EdgeInsets.only(top: 10),
                        child: InkWell(
                          onTap: () {
                            // Action à effectuer lors du clic sur "Se connecter"
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => EnseignantHomePage(),
                              ),
                            );
                          },
                          child: Text(
                            "Se connecter",
                            style: TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
