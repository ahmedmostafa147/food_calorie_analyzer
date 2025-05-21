import 'package:flutter/material.dart';
import 'package:food_calorie_analyzer/widgets/loading_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:io';
import 'package:http/http.dart' as http; // أضف
import 'dart:convert'; // أضف
import 'package:food_calorie_analyzer/widgets/failure_snack_bar.dart';
import 'dart:developer' as developer;
import 'package:path/path.dart' as path;
import 'package:http_parser/http_parser.dart';

class ScanningScreen extends StatefulWidget {
  final String imagePath;

  const ScanningScreen({super.key, required this.imagePath});

  @override
  State<ScanningScreen> createState() => _ScanningScreenState();
}

class _ScanningScreenState extends State<ScanningScreen> {
  bool _isScanning = false;
  String? _errorMessage; // من fortest
  Map<String, dynamic>? _result; // من fortest

// رابط API من fortest (يمكن وضعه في ملف config)
  final String apiUrl = 'https://food-model-twja.onrender.com/analyze/';

  bool _isValidImageFile(String filePath) {
    final ext = path.extension(filePath).toLowerCase();
    return ['.jpg', '.jpeg', '.png'].contains(ext);
  }

  Future<void> _startScanning() async {
    if (!_isValidImageFile(widget.imagePath)) {
      _showError(
        'Invalid File',
        'Please select a valid image file (JPG or PNG)',
      );
      return;
    }

    setState(() {
      _isScanning = true;
      _errorMessage = null;
    });

    try {
      var request = http.MultipartRequest('POST', Uri.parse(apiUrl));
      request.files.add(
        await http.MultipartFile.fromPath(
          'file',
          widget.imagePath,
          contentType: MediaType(
            'image',
            path.extension(widget.imagePath).replaceAll('.', ''),
          ),
        ),
      );

      var response = await request.send();
      var responseData = await response.stream.bytesToString();

      // Print response details for debugging
      developer.log('Response status: ${response.statusCode}');
      developer.log('Response body: $responseData');

      if (response.statusCode == 200 && context.mounted) {
        try {
          _result = json.decode(responseData);
          context.push('/nutrition_results', extra: _result);
        } catch (e) {
          _showError(
            'Data Error',
            'Could not process server response: ${e.toString()}',
          );
        }
      } else {
        // Try to parse error message from response if possible
        Map<String, dynamic>? errorResponse;
        try {
          errorResponse = json.decode(responseData);
        } catch (_) {}

        String errorMessage = errorResponse?['message'] ??
            errorResponse?['error'] ??
            'Server returned status code: ${response.statusCode}';

        if (errorMessage.contains('File must be an image')) {
          errorMessage = 'Please select a valid food image';
        }

        _showError(
          'Analysis Failed',
          errorMessage,
        );

        // Log complete error details
        developer.log('Error Response: $responseData');
        developer.log('Status Code: ${response.statusCode}');
        developer.log('Headers: ${response.headers}');
      }
    } catch (e, stackTrace) {
      // Log detailed error information
      developer.log(
        'Error during scanning',
        error: e,
        stackTrace: stackTrace,
      );

      _showError(
        'Connection Error',
        'Please check your internet connection and try again.',
      );
    } finally {
      if (mounted) {
        setState(() => _isScanning = false);
      }
    }
  }

  void _showError(String title, String message) {
    if (mounted) {
      setState(() => _errorMessage = message);
      ScaffoldMessenger.of(context).showSnackBar(
        FailureSnackBar(
          context: context,
          title: title,
          message: message,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Food Analysis'),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20.h),
            // Image Preview
            Container(
              margin: EdgeInsets.symmetric(horizontal: 20.h),
              height: MediaQuery.of(context).size.height *
                  0.4, // 40% of screen height
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(12.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 8,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: Image.file(
                  File(widget.imagePath),
                  fit: BoxFit.contain, // Changed to contain instead of cover
                ),
              ),
            ),
            SizedBox(height: 30.h),

            // Error Message
            if (_errorMessage != null)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.h),
                child: Container(
                  padding: EdgeInsets.all(12.h),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(color: Colors.red.shade200),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.error_outline, color: Colors.red),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: Text(
                          _errorMessage!,
                          style: TextStyle(color: Colors.red.shade700),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            // Loading or Action Buttons
            Padding(
              padding: EdgeInsets.all(16.h),
              child: _isScanning
                  ? Column(
                      children: [
                        LoadingWidget(),
                        SizedBox(height: 16.h),
                        Text(
                          'Analyzing your food...',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    )
                  : Column(
                      children: [
                        MaterialButton(
                          onPressed: _startScanning,
                          child: Text(
                            _errorMessage == null
                                ? 'Start Analysis'
                                : 'Try Again',
                            style: TextStyle(fontSize: 16.sp),
                          ),
                          color: Theme.of(context).primaryColor,
                          textColor: Colors.white,
                          minWidth: double.infinity,
                          height: 50.h,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                        ),
                        if (_errorMessage != null) ...[
                          SizedBox(height: 8.h),
                          TextButton(
                            onPressed: () => context.pop(),
                            child: Text('Choose Another Image'),
                          ),
                        ],
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
