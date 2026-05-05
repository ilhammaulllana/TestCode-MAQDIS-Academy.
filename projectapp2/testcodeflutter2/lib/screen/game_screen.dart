import 'package:flutter/material.dart';
import 'package:testcodeflutter2/widget/play_button.dart';
import 'package:testcodeflutter2/widget/progress_bar.dart';
import 'package:testcodeflutter2/widget/small_box.dart';

// UBAH ke StatefulWidget karena ada state (play & putaran)
class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  bool isPlaying = false; // state untuk play/pause
  int currentRound = 1; // state untuk putaran

  // fungsi toggle play
  void togglePlay() {
    setState(() {
      isPlaying = !isPlaying;
    });
  }

  // fungsi next putaran
  void nextRound() {
    setState(() {
      if (currentRound < 5) {
        currentRound++;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      body: SafeArea(
        child: Center(
          child: Container(
            width: 300,
            height: 600,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.black, width: 3),
              borderRadius: BorderRadius.circular(30),
            ),

            child: Padding(
              padding: const EdgeInsets.all(16),

              child: Column(
                children: [
                  // ======================
                  // TOP BAR
                  // ======================
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [Icon(Icons.close), ProgressBar()],
                  ),

                  const SizedBox(height: 20),

                  // ======================
                  // BOX ATAS
                  // ======================
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SmallBox(text: "karakter\nhewan"),
                      SmallBox(text: "Dengarkan Audio\nnya baik baik"),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // ======================
                  // CARD PUTARAN (DINAMIS)
                  // ======================
                  Container(
                    height: 200,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      border: Border.all(),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Putaran"),
                        const SizedBox(height: 10),

                        // angka berubah sesuai state
                        Text(
                          "$currentRound",
                          style: const TextStyle(fontSize: 40),
                        ),

                        const Text("dari 5"),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ======================
                  // PLAY BUTTON (INTERAKTIF)
                  // ======================
                  PlayButton(isPlaying: isPlaying, onTap: togglePlay),

                  const Spacer(),

                  // ======================
                  // BUTTON LANJUTKAN
                  // ======================
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        nextRound();

                        // kalau sudah selesai
                        if (currentRound == 5) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Game selesai!")),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey,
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
