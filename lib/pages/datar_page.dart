import 'package:bloc_exercise/bloc/datar_bloc.dart';
import 'package:bloc_exercise/bloc/datar_event.dart';
import 'package:bloc_exercise/bloc/datar_state.dart';
import 'package:bloc_exercise/components/custom_button.dart';
import 'package:bloc_exercise/components/custom_spacing.dart';
import 'package:bloc_exercise/components/custom_text.dart';
import 'package:bloc_exercise/components/custom_textField.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DatarPage extends StatelessWidget {
  const DatarPage({super.key});

  @override
  Widget build(BuildContext context) {
    final pController = TextEditingController();
    final lController = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        title: CustomText(text: 'Hitung Kel & Luas Persegi Panjang'),
      ),
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: CustomTextfield(
                        label: 'Panjang',
                        hint: 'Panjang',
                        isNumber: false,
                        controller: pController,
                      ),
                    ),
                    const CustomSpacing(width: 8),
                    Expanded(
                      child: CustomTextfield(
                        label: 'Lebar',
                        hint: 'Lebar',
                        isNumber: false,
                        controller: lController,
                      ),
                    ),
                  ],
                ),
                const CustomSpacing(height: 32),
                Row(
                  children: [
                    Expanded(
                      child: CustomButton(
                        text: 'Luas',
                        onPressed: () {
                          final panjang =
                              double.tryParse(pController.text) ?? 0;
                          final lebar = double.tryParse(lController.text) ?? 0;
                          context.read<DatarBloc>().add(
                            HitungPersegiPanjang(
                              panjang: panjang,
                              lebar: lebar,
                              operation: Operasi.luas,
                            ),
                          );
                        },
                        backgroundColor: Colors.amber,
                        foregroundColor: Colors.white,
                      ),
                    ),
                    const CustomSpacing(width: 8),
                    Expanded(
                      child: CustomButton(
                        text: 'Keliling',
                        onPressed: () {
                          final panjang =
                              double.tryParse(pController.text) ?? 0;
                          final lebar = double.tryParse(lController.text) ?? 0;

                          context.read<DatarBloc>().add(
                            HitungPersegiPanjang(
                              panjang: panjang,
                              lebar: lebar,
                              operation: Operasi.keliling,
                            ),
                          );
                        },
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            BlocBuilder<DatarBloc, DatarState>(
              builder: (context, state) {
                return CustomText(
                  text: 'Hasil: ${state.hasil.toString()}',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                );
              },
            ),
            CustomButton(
              text: 'Reset',
              onPressed: () {
                pController.clear();
                lController.clear();
                context.read<DatarBloc>().add(ResetHasil());
              },
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}
