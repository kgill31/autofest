import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';
import '../browse/browse_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  String? _selectedState;
  String? _selectedCity;

  bool _hidePassword = true;
  bool _hideConfirmPassword = true;


  final List<String> _states = [
    'Punjab',
    'Haryana',
    'Himachal Pradesh',
    'Delhi',
    'Rajasthan',
  ];

  final Map<String, List<String>> _citiesByState = {
    'Punjab': [
      'Sri Muktsar Sahib',
      'Khanna',
      'Ludhiana',
      'Amritsar',
      'Jalandhar',
      'Patiala',
      'Mohali',
    ],
    'Haryana': [
      'Ambala',
      'Karnal',
      'Panipat',
      'Gurugram',
      'Faridabad',
    ],
    'Himachal Pradesh': [
      'Shimla',
      'Solan',
      'Mandi',
      'Dharamshala',
    ],
    'Delhi': [
      'New Delhi',
      'North Delhi',
      'South Delhi',
      'West Delhi',
    ],
    'Rajasthan': [
      'Jaipur',
      'Jodhpur',
      'Kota',
      'Udaipur',
    ],
  };

  Future<void> _handleSignup() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_selectedState == null || _selectedCity == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select state and city'),
        ),
      );
      return;
    }

    final bool success = await context.read<AuthProvider>().signup(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
      password: _passwordController.text,
      state: _selectedState!,
      city: _selectedCity!,
    );

    if (!mounted) return;

    if (success) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_) => const BrowseScreen(),
        ),
            (route) => false,
      );
    } else {
      final String message =
          context.read<AuthProvider>().errorMessage ??
              'Account creation failed.';

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
    }
  }


  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
  final bool isLoading =context.watch<AuthProvider>().isLoading;
    return Scaffold(
      appBar: AppBar(title: const Text("Create Account")),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),

              const Icon(Icons.directions_car, size: 70),

              const SizedBox(height: 15),

              const Text(
                "AutoNest",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              const Text("Create your account", textAlign: TextAlign.center),

              const SizedBox(height: 35),

              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: "Full Name",
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "please enter your name";
                  }
                  return null; //Everything is correct.
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: "Email Address",
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Please enter email";
                  }
                  if (!value.contains('@')) {
                    return "Please enter valid Email";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _passwordController,
                obscureText: _hidePassword,
                decoration: InputDecoration(
                  labelText: "Password",
                  prefixIcon: const Icon(Icons.lock),
                  border: OutlineInputBorder(),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        _hidePassword = !_hidePassword;
                      });
                    },
                    icon: Icon(
                      _hidePassword ? Icons.visibility : Icons.visibility_off,
                    ),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter your Password";
                  }
                  if (value.length < 6) {
                    return "Password should be atleast 6 char long";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _confirmPasswordController,
                obscureText: _hideConfirmPassword,
                decoration: InputDecoration(
                  labelText: "Confirm Password",
                  prefixIcon: const Icon(Icons.lock),
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _hideConfirmPassword
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        _hideConfirmPassword = !_hideConfirmPassword;
                      });
                    },
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please confirm password";
                  }

                  if (value != _passwordController.text) {
                    return "Passwords do not match";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 30),
              TextFormField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: "Mobile Number",
                  prefixIcon: Icon(Icons.phone),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Please enter mobile number";
                  }

                  if (value.length != 10) {
                    return "Enter a valid mobile number";
                  }

                  return null;
                },
              ),
              const SizedBox(height: 20,),
              DropdownButtonFormField<String>(
                value: _selectedState,
                  decoration: const InputDecoration(
                    labelText: "Select State",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.map),
                  ),
                  items: _states.map((state){
                    return DropdownMenuItem<String>(
                      value: state,
                        child: Text(state),
                    );
                  }).toList(),
                  onChanged: (value){
                  setState(() {
                    _selectedState = value;
                    _selectedCity = null;
                  });
                  },
                validator: (value){
                  if(value == null){
                    return "Please select a state";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<String>(
                  value: _selectedCity,
                decoration: const InputDecoration(
                  labelText: "Select City",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.location_city),
                ),
                  items: _selectedState==null
                  ? []
                  : _citiesByState[_selectedState]!.map((city){
                    return DropdownMenuItem<String>(
                        value: city,
                        child: Text(city)
                    );
                  }).toList(),
                  onChanged: _selectedState == null
                  ? null
                  : (value){
                    setState(() {
                      _selectedCity = value;
                    });
                  },
                validator: (value){
                    if(value == null){
                    return "Please select a city";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 55,
                child: ElevatedButton(
                  onPressed: isLoading ? null : _handleSignup,
                  child: isLoading
                      ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                    ),
                  )
                  : const Text(
                    "Create Account",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Already have an account?"),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text("Login"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
