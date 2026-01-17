import "package:firebase_auth/firebase_auth.dart";
import "package:flutter/material.dart";
import "package:sama_ufr/AdminPage/AdminHomePage.dart";
import "package:sama_ufr/HomePage.dart";
import "package:sama_ufr/InscriptionPage.dart";
import "package:sama_ufr/service/auth.dart";
import "package:sama_ufr/constant.dart";

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  // final TextEditingController statutController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isLoading = false;
  bool hidePassword = true;
  @override
  void dispose() {
    emailController.dispose();
    // statutController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  String valideInput() {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      return "Veuillez remplir tous les champs.";
    }
    /* if (!RegExp(
      r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
    ).hasMatch(email)) {
      return "Veuillez entrer une adresse email valide.";
    }
    */
    return ''; // Input valide
  }

  Future<void> loginUser() async {
    // Implémenter la logique de connexion avec Firebase Auth ici
    String validationMessage = valideInput();
    if (validationMessage.isNotEmpty) {
      showMessage(validationMessage);
      return;
    }
    setState(() {
      isLoading = true;
    });

    try {
      await Auth().signInWithEmailAndPassword(
        email: emailController.text,
        password: passwordController.text,
      );
      if (!mounted) return; // connexion réussie
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => AdminHomePage()),
      );
    } on FirebaseAuthException catch (e) {
      String errorMessage;
      switch (e.code) {
        case 'user-not-found':
          errorMessage = "Aucun utilisateur trouvé pour cet email.";
          break;
        case 'wrong-password':
          errorMessage = "Mot de passe incorrect.";
          break;
        case 'too-many-requests':
          errorMessage =
              "Nombre trop élevé de tentatives de connexion. Veuillez réessayer plus tard.";
          break;
        case 'network-request-failed':
          errorMessage =
              "Échec de la connexion réseau. Vérifiez votre connexion Internet.";
          break;
        default:
          errorMessage = "Erreur de connexion : ${e.message}";
      }
      showMessage(errorMessage);
    } catch (e) {
      showMessage("Erreur de connexion : $e");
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
      body: Stack(
        alignment: Alignment.center,
        children: [
          buildBackgroundImage(),
          SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                //Titre page
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 80),
                  child: Text(
                    "Sama UFR",
                    style: TextStyle(
                      fontSize: 50,
                      fontWeight: FontWeight.w300,
                      color: Colors.white,
                    ),
                  ),
                ),

                //Email
                TextField(
                  controller: emailController,
                  decoration: InputDecoration(
                    labelText: "Email",
                    hintText: "Donner un email valide",
                    prefixIcon: Icon(Icons.mail),
                  ),
                ),
                const SizedBox(height: 10),

                //statut

                //Password
                TextField(
                  controller: passwordController,
                  decoration: InputDecoration(
                    labelText: "Mot de passe",
                    hintText: "Donner le mot de passe",
                    prefixIcon: Icon(Icons.password),
                    suffixIcon: IconButton(
                      icon: Icon(
                        hidePassword ? Icons.visibility_off : Icons.visibility,
                      ),
                      onPressed: () {
                        setState(() {
                          hidePassword = !hidePassword;
                        });
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 5),

                //Mot de passe oublie
                Container(
                  width: double.infinity,
                  alignment: Alignment.bottomRight,
                  child: TextButton(
                    onPressed: () {},
                    child: const Text(
                      "Mot de passe oublie ?",
                      style: AppTextStyle.linkText,
                    ),
                  ),
                ),

                //Boutton connexion
                ElevatedButton(
                  onPressed: () {
                    isLoading ? null : loginUser();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    minimumSize: Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 3,
                          ),
                        )
                      : const Text(
                          "Se connecter",
                          style: AppTextStyle.buttonText,
                        ),
                ),

                Container(
                  width: double.infinity,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const InscriptionPage(),
                        ),
                      );
                    },
                    child: const Text(
                      "Creer un compte",
                      style: AppTextStyle.linkText,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  buildBackgroundImage() => Container(
    height: double.infinity,
    width: double.infinity,
    decoration: const BoxDecoration(
      image: DecorationImage(
        colorFilter: ColorFilter.mode(Colors.black45, BlendMode.darken),
        fit: BoxFit.cover,
        image: AssetImage("assets/images/image.jpg"),
      ),
    ),
  );
}
