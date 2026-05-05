import 'package:flutter/material.dart';
import 'package:testcodeflutter2/screen/screen2.dart';

// Screen pertama (tidak perlu state karena hanya navigasi)
class ScreenOne extends StatelessWidget {
  const ScreenOne({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200], // background abu

      body: SafeArea(
        child: Center(
          child: Container(
            width: 320,
            height: 650,

            // Container utama (frame seperti mockup HP)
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
                  // TOP BAR (BACK BUTTON)
                  // ======================
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back),

                        // Navigasi kembali ke halaman sebelumnya
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // ======================
                  // BUBBLE TEXT
                  // ======================
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      "siap ya ada 2 pertanyaan dulu sebelum mulai",
                      textAlign: TextAlign.center,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // ======================
                  // BOX KARAKTER
                  // ======================
                  Container(
                    width: 120,
                    height: 120,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(border: Border.all()),
                    child: const Text("karakter\nbergerak"),
                  ),

                  const Spacer(),

                  // ======================
                  // BUTTON LANJUTKAN
                  // ======================
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        // Navigasi ke ScreenTwo
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ScreenTwo(),
                          ),
                        );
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
