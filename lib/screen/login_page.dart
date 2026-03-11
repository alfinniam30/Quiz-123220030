import 'package:flutter/material.dart';
import 'moviel_list_page.dart';

class LoginPage extends StatefulWidget {
const LoginPage({super.key});

@override
State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

final TextEditingController usernameController = TextEditingController();
final TextEditingController passwordController = TextEditingController();

void login() {

String username = usernameController.text;
String password = passwordController.text;

if (username == "030" && password == "030") {

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text("Login berhasil")),
  );

  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const MovieListPage(),
    ),
  );

} else {

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text("Login gagal")),
  );

}

}

@override
Widget build(BuildContext context) {

return Scaffold(
  appBar: AppBar(
    title: const Text("Login Page"),
    centerTitle: true,
  ),

  body: Padding(
    padding: const EdgeInsets.all(20),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [

        TextField(
          controller: usernameController,
          decoration: const InputDecoration(
            hintText: "Username",
            border: OutlineInputBorder(),
          ),
        ),

        const SizedBox(height: 20),

        TextField(
          controller: passwordController,
          obscureText: true,
          decoration: const InputDecoration(
            hintText: "Password",
            border: OutlineInputBorder(),
          ),
        ),

        const SizedBox(height: 20),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: login,
            child: const Text("Login"),
          ),
        ),

      ],
    ),
  ),
);

}
}
