import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unihive/features/Home/presentation/screens/home_screen.dart';
import 'package:unihive/features/auth/cubit/login_rcode_cubit.dart';

class ResetPage extends StatelessWidget {
  const ResetPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ResetCodeCubit(),
      child: ResetCodeForm(),
    );
  }
}

class ResetCodeForm extends StatelessWidget {
  const ResetCodeForm({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ResetCodeCubit>();

    Widget buildTextField(int index) {
      return SizedBox(
        width: 50,
        child: TextFormField(
          maxLength: 1,
          keyboardType: TextInputType.number,
          onChanged: (value) => cubit.updateDigit(index, value),
          decoration: InputDecoration(
            counter: Offstage(),
            enabledBorder: OutlineInputBorder(
              borderSide:
                  const BorderSide(color: Color(0xFF103054), width: 2.5),
              borderRadius: BorderRadius.circular(10),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.0),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios,
              size: 50, color: Color(0xFF103054)),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsetsDirectional.only(end: 100.0, start: 40.0),
              child: Text(
                'Check your email',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF103054),
                ),
              ),
            ),
            const SizedBox(height: 100.0),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Enter 5 digit of code',
                style: TextStyle(color: Color(0xFF103054)),
              ),
            ),
            const SizedBox(height: 10.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(5, buildTextField),
            ),
            const SizedBox(height: 150.0),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15.0),
                color: const Color(0xFF103054),
              ),
              width: double.infinity,
              child: MaterialButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => HomeScreen()),
                ),
                height: 53.0,
                child: const Text(
                  'Reset',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
