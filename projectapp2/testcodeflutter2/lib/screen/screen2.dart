import 'package:flutter/material.dart';
import 'package:testcodeflutter2/widget/option_button.dart';

// Ubah ke Stateful karena ada state pilihan
class ScreenTwo extends StatefulWidget {
  const ScreenTwo({super.key});

  @override
  State<ScreenTwo> createState() => _ScreenTwoState();
}

class _ScreenTwoState extends State<ScreenTwo> {
  int selectedIndex = -1; // -1 artinya belum ada yang dipilih

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      body: SafeArea(
        child: Center(
          child: Container(
            width: 320,
            height: 650,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.black, width: 3),
            ),

            child: Padding(
              padding: const EdgeInsets.all(16),

              child: Column(
                children: [
                  // ======================
                  // TOP BAR + BACK + PROGRESS
                  // ======================
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back),

                        // kembali ke halaman sebelumnya
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),

                      const SizedBox(width: 10),

                      Expanded(
                        child: Container(
                          height: 10,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Align(
                            alignment: Alignment.centerLeft,

                            // progress indicator
                            child: Container(
                              width: 40,
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // ======================
                  // PERTANYAAN
                  // ======================
                  Row(
                    children: [
                      Container(
                        width: 35,
                        height: 35,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(),
                        ),
                        child: const Text("1"),
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Text("Kamu mau mulai hafalan dari mana?"),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // ======================
                  // OPTION BUTTON (INTERAKTIF)
                  // ======================
                  OptionButton(
                    text: "Mulai dari depan\nJuz 1",
                    isSelected: selectedIndex == 0,
                    onTap: () {
                      setState(() {
                        selectedIndex = 0;
                      });
                    },
                  ),

                  const SizedBox(height: 15),

                  OptionButton(
                    text: "Mulai dari belakang\nJuz 30",
                    isSelected: selectedIndex == 1,
                    onTap: () {
                      setState(() {
                        selectedIndex = 1;
                      });
                    },
                  ),

                  const Spacer(),

                  // ======================
                  // BUTTON LANJUTKAN
                  // ======================
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        // validasi dulu
                        if (selectedIndex == -1) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Pilih salah satu dulu!"),
                            ),
                          );
                        } else {
                          print("Pilihan: $selectedIndex");
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: const Text("LANJUTKAN"),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
