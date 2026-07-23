import 'package:flutter/material.dart';

import '../models/user.dart';

class UserFormScreen extends StatefulWidget {
  final User? user;

  const UserFormScreen({
    super.key,
    this.user,
  });

  @override
  State<UserFormScreen> createState() => _UserFormScreenState();
}

class _UserFormScreenState extends State<UserFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController nameController;
  late final TextEditingController emailController;

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(
      text: widget.user?.name ?? '',
    );

    emailController = TextEditingController(
      text: widget.user?.email ?? '',
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    super.dispose();
  }

  void guardarUsuario() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final user = User(
      id: widget.user?.id,
      name: nameController.text.trim(),
      email: emailController.text.trim(),
    );

    Navigator.pop(context, user);
  }

  @override
  Widget build(BuildContext context) {
    final editando = widget.user != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          editando ? 'Editar usuario' : 'Nuevo usuario',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Nombre',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Ingrese el nombre';
                  }

                  return null;
                },
              ),
              const SizedBox(height: 18),
              TextFormField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Correo electrónico',
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Ingrese el correo';
                  }

                  if (!value.contains('@')) {
                    return 'Ingrese un correo válido';
                  }

                  return null;
                },
              ),
              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: guardarUsuario,
                  icon: const Icon(Icons.save),
                  label: Text(
                    editando ? 'Actualizar' : 'Guardar',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}