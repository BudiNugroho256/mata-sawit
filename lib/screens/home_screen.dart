import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:image/image.dart' as img;

import 'dart:io';
import 'dart:typed_data';

import '../components/app_top_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  File? selectedImage;

  Interpreter? interpreter;

  String resultLabel = '';

  String confidence = '';

  final ImagePicker picker = ImagePicker();

  @override
  void initState() {
    super.initState();

    loadModel();
  }

  Future<void> loadModel() async {

    interpreter = await Interpreter.fromAsset(
      'assets/model/oil_palm_model.tflite',
    );

    print(
      "Input count: ${interpreter!.getInputTensors().length}"
    );

    for (var tensor in interpreter!.getInputTensors()) {

      print("Name: ${tensor.name}");
      print("Shape: ${tensor.shape}");
      print("Type: ${tensor.type}");
    }
  }

  Future<void> runModel(File imageFile) async {

    final imageBytes =
        await imageFile.readAsBytes();

    img.Image? originalImage =
        img.decodeImage(imageBytes);

    if (originalImage == null) return;

    /// RESIZE
    img.Image resizedImage =
        img.copyResize(
      originalImage,
      width: 224,
      height: 224,
    );

    /// INPUT
    // final input = List.generate(
    //   1,
    //   (index) => List.generate(
    //     224,
    //     (y) => List.generate(
    //       224,
    //       (x) {

    //         final pixel =
    //             resizedImage.getPixel(x, y);

    //         return [
    //           (pixel.r / 127.5) - 1.0,
    //           (pixel.g / 127.5) - 1.0,
    //           (pixel.b / 127.5) - 1.0,
    //         ];
    //       },
    //     ),
    //   ),
    // );

    final rgbInput = List.generate(
      1,
      (_) => List.generate(
        224,
        (y) => List.generate(
          224,
          (x) {

            final pixel = resizedImage.getPixel(x, y);

            return [
              (pixel.r / 127.5) - 1.0,
              (pixel.g / 127.5) - 1.0,
              (pixel.b / 127.5) - 1.0,
            ];
          },
        ),
      ),
    );

    final hsvInput = List.generate(
      1,
      (_) => List.generate(
        224,
        (y) => List.generate(
          224,
          (x) {

            final pixel = resizedImage.getPixel(x, y);

            final r = pixel.r / 255.0;
            final g = pixel.g / 255.0;
            final b = pixel.b / 255.0;

            final maxVal = [r, g, b].reduce((a, b) => a > b ? a : b);
            final minVal = [r, g, b].reduce((a, b) => a < b ? a : b);

            final delta = maxVal - minVal;

            double h = 0;

            if (delta != 0) {
              if (maxVal == r) {
                h = ((g - b) / delta) % 6;
              } else if (maxVal == g) {
                h = ((b - r) / delta) + 2;
              } else {
                h = ((r - g) / delta) + 4;
              }

              h /= 6.0;

              if (h < 0) h += 1;
            }

            final s =
                maxVal == 0 ? 0 : delta / maxVal;

            final v = maxVal;

            return [
              h,
              s,
              v,
            ];
          },
        ),
      ),
    );

    /// OUTPUT
    var output = [
      [0.0, 0.0, 0.0]
    ];

    try {
      interpreter!.runForMultipleInputs(
        [
          rgbInput,
          hsvInput,
        ],
        {
          0: output,
        },
      );

      print('OUTPUT: $output');

    } catch (e) {

      print(e);
    }

    final scores = output[0];

    int predictedIndex = 0;

    double highestScore = scores[0];

    for (int i = 0; i < scores.length; i++) {

      if (scores[i] > highestScore) {

        highestScore = scores[i];

        predictedIndex = i;
      }
    }

    String label = '';

    /// MANUAL MAPPING
    if (predictedIndex == 0) {
      label = 'Belum Masak';
    }
    else if (predictedIndex == 1) {
      label = 'Masak';
    }
    else {
      label = 'Terlalu Masak';
    }

    setState(() {

      resultLabel = label;

      confidence =
          '${(highestScore * 100).toStringAsFixed(0)}%';
    });

    final now = DateTime.now();

    final formattedDate =
        '${now.day.toString().padLeft(2, '0')}/'
        '${now.month.toString().padLeft(2, '0')}/'
        '${now.year} '
        '${now.hour.toString().padLeft(2, '0')}:'
        '${now.minute.toString().padLeft(2, '0')}:'
        '${now.second.toString().padLeft(2, '0')}';

    final box = Hive.box('historyBox');

    box.add({
      'image': imageFile.path,
      'label': label,
      'confidence': confidence,
      'date': formattedDate,
    });
  }

  Future<void> pickFromCamera() async {

    final XFile? image =
        await picker.pickImage(
      source: ImageSource.camera,
    );

    if (image != null) {

      selectedImage = File(image.path);

      setState(() {});

      await runModel(selectedImage!);
    }
  }

  Future<void> pickFromGallery() async {

    final XFile? image =
        await picker.pickImage(
      source: ImageSource.gallery,
    );

    if (image != null) {

      selectedImage = File(image.path);

      setState(() {});

      await runModel(selectedImage!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffFAF7F0),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 12,
          ),

          child: Column(
            children: [

              const AppTopBar(),
              
              const SizedBox(height: 32),

              /// BADGE
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),

                decoration: BoxDecoration(
                  color: const Color(0xffDDEFD8),
                  borderRadius: BorderRadius.circular(30),
                ),

                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.eco_outlined,
                      size: 18,
                      color: Color(0xff2E7D32),
                    ),

                    SizedBox(width: 6),

                    Text(
                      'AI Perkebunan',
                      style: TextStyle(
                        color: Color(0xff2E7D32),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              /// TITLE
              RichText(
                textAlign: TextAlign.center,
                text: const TextSpan(
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'serif',
                  ),
                  children: [
                    TextSpan(
                      text: 'Klasifikasi ',
                      style: TextStyle(
                        color: Colors.black,
                      ),
                    ),

                    TextSpan(
                      text: 'Sawit',
                      style: TextStyle(
                        color: Color(0xffD97706),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              const Text(
                'Foto atau upload gambar buah sawit untuk analisis AI',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 34),

              /// CAMERA CARD
              GestureDetector(
                onTap: pickFromCamera,
                child: buildCameraCard(),
              ),

              const SizedBox(height: 26),

              /// DIVIDER
              Row(
                children: [
                  Expanded(
                    child: Divider(
                      color: Colors.grey.shade300,
                    ),
                  ),

                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      'atau',
                      style: TextStyle(
                        color: Colors.black54,
                      ),
                    ),
                  ),

                  Expanded(
                    child: Divider(
                      color: Colors.grey.shade300,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 26),

              /// UPLOAD CARD
              GestureDetector(
                onTap: pickFromGallery,
                child: buildUploadCard(),
              ),

              const SizedBox(height: 28),

              if (selectedImage != null) ...[

                ClipRRect(
                  borderRadius: BorderRadius.circular(24),

                  child: Image.file(
                    selectedImage!,
                    width: double.infinity,
                    height: 260,
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(height: 20),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.03),
                        blurRadius: 8,
                      ),
                    ],
                  ),

                  child: Column(
                    children: [

                      Text(
                        resultLabel,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'serif',
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        confidence,
                        style: const TextStyle(
                          fontSize: 18,
                          color: Color(0xff2E7D32),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 28),
              ],

              /// FEATURE CARDS
              // Row(
              //   children: [
              //     buildFeatureCard(
              //       title: 'Cepat',
              //       subtitle: '< 3 detik',
              //       color: const Color(0xff2E7D32),
              //     ),

              //     const SizedBox(width: 8),

              //     buildFeatureCard(
              //       title: 'Akurat',
              //       subtitle: '> 90%',
              //       color: const Color(0xffD97706),
              //     ),

              //     const SizedBox(width: 8),

              //     buildFeatureCard(
              //       title: 'Simpan',
              //       subtitle: 'Riwayat',
              //       color: const Color(0xff5D4037),
              //     ),
              //   ],
              // ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildCameraCard() {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.symmetric(
        vertical: 28,
      ),

      decoration: BoxDecoration(
        color: const Color(0xffF9FBF6),

        borderRadius: BorderRadius.circular(24),

        border: Border.all(
          color: const Color(0xffB7D7B0),
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        children: [

          /// ICON
          Container(
            width: 86,
            height: 86,

            decoration: const BoxDecoration(
              color: Color(0xff0B6B1A),
              shape: BoxShape.circle,
            ),

            child: const Icon(
              Icons.camera_alt_rounded,
              color: Colors.white,
              size: 40,
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            'Ambil Foto',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              fontFamily: 'serif',
            ),
          ),

          const SizedBox(height: 12),

          const Text(
            'Gunakan kamera untuk foto langsung',
            style: TextStyle(
              color: Colors.black54,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildUploadCard() {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.symmetric(
        vertical: 28,
      ),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(24),

        border: Border.all(
          color: Colors.grey.shade200,
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        children: [

          /// ICON
          Container(
            width: 78,
            height: 78,

            decoration: BoxDecoration(
              color: const Color(0xffF3E8D7),
              shape: BoxShape.circle,
            ),

            child: const Icon(
              Icons.upload_rounded,
              color: Color(0xff8B5E3C),
              size: 36,
            ),
          ),

          const SizedBox(height: 22),

          const Text(
            'Upload dari Galeri',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              fontFamily: 'serif',
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            'JPG, PNG, WebP',
            style: TextStyle(
              color: Colors.black54,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildFeatureCard({
    required String title,
    required String subtitle,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 8,
            ),
          ],
        ),

        child: Column(
          children: [
            Text(
              title,
              style: TextStyle(
                color: color,
                fontSize: 16,
                fontWeight: FontWeight.bold,
                fontFamily: 'serif',
              ),
            ),

            const SizedBox(height: 8),

            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.black54,
                 fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}