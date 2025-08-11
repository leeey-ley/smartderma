import 'package:flutter/material.dart';
import 'package:image/src/image.dart' as img;
import 'package:image_picker/image_picker.dart'; // Import the image_picker package
import 'dart:io'; // For working with File
import 'dart:ui' as ui; // For decoding image
import 'package:tflite_flutter/tflite_flutter.dart'; // Use tflite_flutter package
import 'package:tflite_flutter_helper/tflite_flutter_helper.dart'; // Helper for TensorFlow Lite
import 'package:smartdermav3/dashboard.dart'; // Adjust the import path as necessary
import 'package:smartdermav3/settings_page.dart'; // Adjust the import path as necessary

class ScanPage extends StatefulWidget {
  const ScanPage({super.key});

  @override
  State<ScanPage> createState() => _ScanPageState();
}

class _ScanPageState extends State<ScanPage> {
  File? _selectedImage; // To store the selected image
  String _result = ""; // To store the model's result
  late Interpreter _interpreter; // TensorFlow Lite interpreter
  late List<int> _inputShape; // Input shape of the model
  late List<int> _outputShape; // Output shape of the model
  late TensorBuffer _outputBuffer; // Buffer for model output

  @override
  void initState() {
    super.initState();
    loadModel(); // Load the TensorFlow Lite model when the widget is initialized
  }

  Future<void> loadModel() async {
    try {
      print("Loading model...");
      _interpreter = await Interpreter.fromAsset('models/model.tflite');
      _inputShape = _interpreter.getInputTensor(0).shape;
      _outputShape = _interpreter.getOutputTensor(0).shape;
      _outputBuffer = TensorBuffer.createFixedSize(_outputShape, TfLiteType.float32);
      print("Model loaded successfully");
    } catch (e) {
      print("Error loading model: $e");
    }
  }

  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path); // Convert XFile to File
      });
      _applyModelOnImage(File(pickedFile.path)); // Pass the image to the model
    }
  }

  Future<void> _takePicture() async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile = await picker.pickImage(source: ImageSource.camera);

    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path); // Convert XFile to File
      });
      _applyModelOnImage(File(pickedFile.path)); // Pass the image to the model
    }
  }

  Future<void> _applyModelOnImage(File image) async {
    try {
      // Preprocess the image
      final TensorImage tensorImage = await _preprocessImage(image);

      // Run the model
      _interpreter.run(tensorImage.buffer, _outputBuffer.buffer);

      // Process the output
      setState(() {
        _result = _processOutput(_outputBuffer);
      });

      // Show the results in a dialog box
      _showResultDialog();
    } catch (e) {
      print("Error running model on image: $e");
    }
  }
  Future<TensorImage> _preprocessImage(File imageFile) async {
    // Read the file as bytes
    final bytes = await imageFile.readAsBytes();

    // Decode the bytes into a ui.Image
    final ui.Image decodedImage = await decodeImageFromList(bytes);

    // Create a TensorImage and load the decoded image
    TensorImage tensorImage = TensorImage(TfLiteType.float32);
    // Convert ui.Image to Image from the image package
    tensorImage.loadImage(decodedImage as img.Image);

    // Resize and normalize the image
    final ImageProcessor imageProcessor = ImageProcessorBuilder()
        .add(ResizeOp(_inputShape[1], _inputShape[2], ResizeMethod.BILINEAR))
        .add(NormalizeOp(0, 255)) // Normalize pixel values to [0, 1]
        .build();

    tensorImage = imageProcessor.process(tensorImage);

    return tensorImage;
  }

  String _processOutput(TensorBuffer outputBuffer) {
    // Convert the output buffer to a readable format
    final List<double> probabilities = outputBuffer.getDoubleList();
    final List<String> labels = ["Label1", "Label2", "Label3"]; // Replace with your actual labels

    // Map probabilities to labels
    final List<MapEntry<String, double>> results = List.generate(
      probabilities.length,
      (index) => MapEntry(labels[index], probabilities[index]),
    );

    // Sort results by confidence
    results.sort((a, b) => b.value.compareTo(a.value));

    // Format the results
    return results
        .map((entry) => "${entry.key}: ${(entry.value * 100).toStringAsFixed(2)}%")
        .join("\n");
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Scan Results"),
          content: Text(_result),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: const Text("OK"),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _interpreter.close(); // Release resources when the widget is disposed
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Stack(
        children: [
          // Background Design
          Container(
            width: screenWidth,
            height: screenHeight,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/background.png"), // Replace with the actual path to your background image asset
                fit: BoxFit.cover, // Ensures the image covers the entire container
              ),
            ),
          ),
          // Content
          Column(
            children: [
              const SizedBox(height: 40), // Top padding
              // Image Placeholder
              Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.grey),
                ),
                child: _selectedImage != null
                    ? Image.file(
                        _selectedImage!,
                        fit: BoxFit.cover,
                      )
                    : const Center(
                        child: Icon(Icons.image, size: 100, color: Colors.grey),
                      ),
              ),
              const SizedBox(height: 20),
              // Enlarged Beveled Square Buttons
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Enlarged Upload Button
                    ElevatedButton(
                      onPressed: _pickImage, // Open gallery to pick an image
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10), // Beveled corners
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: 50, // Enlarged by 500%
                          horizontal: 50, // Enlarged by 500%
                        ),
                        backgroundColor: Colors.white,
                        elevation: 5, // Adds shadow for beveled effect
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.cloud_upload, color: Colors.black, size: 40), // Enlarged icon
                          SizedBox(height: 10),
                          Text(
                            "Upload",
                            style: TextStyle(color: Colors.black, fontSize: 20), // Enlarged text
                          ),
                        ],
                      ),
                    ),
                    // Enlarged Camera Button
                    ElevatedButton(
                      onPressed: _takePicture, // Open camera to take a picture
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10), // Beveled corners
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: 50, // Enlarged by 500%
                          horizontal: 50, // Enlarged by 500%
                        ),
                        backgroundColor: Colors.white,
                        elevation: 5, // Adds shadow for beveled effect
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(Icons.camera_alt, color: Colors.black, size: 40), // Enlarged icon
                          SizedBox(height: 10),
                          Text(
                            "Camera",
                            style: TextStyle(color: Colors.black, fontSize: 20), // Enlarged text
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // "Smart Scan" Button
              ElevatedButton(
                onPressed: () {
                  if (_selectedImage != null) {
                    _applyModelOnImage(_selectedImage!); // Run the model on the selected image
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Please upload an image first!')),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  "Smart Scan",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class Navigation extends StatefulWidget {
  const Navigation({super.key});

  @override
  State<Navigation> createState() => _NavigationState();
}

class _NavigationState extends State<Navigation> {
  int myIndex = 0;
  List<Widget> widgetList = const [
    DashboardPage(),
    ScanPage(),
    SettingsPage()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: widgetList[myIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        showUnselectedLabels: true,
        currentIndex: myIndex,
        backgroundColor: Color.fromARGB(181, 243, 164, 144),
        onTap: (index) {
          setState(() {
            myIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.camera), label: 'Scan'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}
