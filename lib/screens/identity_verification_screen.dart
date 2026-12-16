
import 'package:flutter/material.dart';

class IdentityVerificationScreen extends StatefulWidget {
  const IdentityVerificationScreen({super.key});

  @override
  State<IdentityVerificationScreen> createState() =>
      _IdentityVerificationScreenState();
}

class _IdentityVerificationScreenState
    extends State<IdentityVerificationScreen> {
  static const Color blue = Color(0xFF004097);
  static const Color background = Color(0xFFF4F8FB);

  static bool hasUnreadNotification = true;

  int currentStep = 1;

  final TextEditingController nameController =
  TextEditingController(text: 'Guru Siddharth');

  final TextEditingController dobController =
  TextEditingController(text: '12/04/1998');

  final TextEditingController addressController =
  TextEditingController(text: 'Chennai, Tamil Nadu');

  final TextEditingController idNumberController =
  TextEditingController(text: 'ABCDE1234F');

  bool frontUploaded = false;
  bool backUploaded = false;
  bool selfieCaptured = false;
  bool confirmAccuracy = true;

  @override
  void dispose() {
    nameController.dispose();
    dobController.dispose();
    addressController.dispose();
    idNumberController.dispose();
    super.dispose();
  }

  Future<void> _openNotifications() async {
    await Navigator.pushNamed(context, '/notifications');

    if (mounted) {
      setState(() {
        hasUnreadNotification = false;
      });
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void _goBack() {
    if (currentStep > 1) {
      setState(() {
        currentStep--;
      });
    } else {
      Navigator.pop(context);
    }
  }

  void _continueToNextStep() {
    if (nameController.text.trim().isEmpty ||
        dobController.text.trim().isEmpty ||
        addressController.text.trim().isEmpty) {
      _showMessage('Please fill in all personal details');
      return;
    }

    setState(() {
      currentStep = 2;
    });
  }

  void _continueFromIdStep() {
    if (idNumberController.text.trim().isEmpty) {
      _showMessage('Please enter your Aadhaar or PAN number');
      return;
    }

    if (!frontUploaded || !backUploaded) {
      _showMessage('Please upload both sides of your ID document');
      return;
    }

    setState(() {
      currentStep = 3;
    });
  }

  void _takeSelfie() {
    // Temporary UI flow until camera integration is added.
    setState(() {
      selfieCaptured = true;
      currentStep = 4;
    });
  }

  void _submitVerification() {
    if (!confirmAccuracy) {
      _showMessage('Please confirm that your information is accurate');
      return;
    }

    _showMessage(
      'Verification submitted. You will be notified via SMS.',
    );
  }

  Widget _buildHeader() {
    return Container(
      height: 72,
      width: double.infinity,
      color: Colors.black,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          SizedBox(
            width: 173,
            child: Row(
              children: [
                GestureDetector(
                  onTap: _goBack,
                  child: const Icon(
                    Icons.arrow_back,
                    size: 20,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'Identity Verification',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          GestureDetector(
            onTap: _openNotifications,
            child: SizedBox(
              width: 30,
              height: 30,
              child: Stack(
                children: [
                  const Center(
                    child: Icon(
                      Icons.notifications_none,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  if (hasUnreadNotification)
                    Positioned(
                      right: 2,
                      top: 2,
                      child: Container(
                        width: 7,
                        height: 7,
                        decoration: const BoxDecoration(
                          color: Color(0xFF22D3C5),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    bool focused = false,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 70,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 18,
            child: Text(
              label,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Color(0xFF18181B),
              ),
            ),
          ),
          const SizedBox(height: 4),
          SizedBox(
            height: 48,
            child: TextField(
              controller: controller,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Color(0xFF18181B),
              ),
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(
                    color: focused
                        ? blue
                        : const Color(0xFFD4D4D8),
                    width: focused ? 1.5 : 1,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(
                    color: focused
                        ? blue
                        : const Color(0xFFD4D4D8),
                    width: focused ? 1.5 : 1,
                  ),
                ),
                focusedBorder: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                  borderSide: BorderSide(
                    color: blue,
                    width: 1.5,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepHeader() {
    String stepTitle;

    if (currentStep == 1) {
      stepTitle = 'Personal Details';
    } else if (currentStep == 2) {
      stepTitle = 'ID Document';
    } else if (currentStep == 3) {
      stepTitle = 'Selfie';
    } else {
      stepTitle = 'Review';
    }

    final double progressWidth = currentStep == 1
        ? 87
        : currentStep == 2
        ? 175
        : currentStep == 3
        ? 262
        : 350;

    return Column(
      children: [
        SizedBox(
          height: 18,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'STEP $currentStep OF 4',
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.6,
                  color: Color(0xFF71717A),
                ),
              ),
              Text(
                stepTitle,
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: blue,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: Container(
            width: double.infinity,
            height: 6,
            color: const Color(0xFFE4E4E7),
            alignment: Alignment.centerLeft,
            child: Container(
              width: progressWidth,
              height: 6,
              decoration: BoxDecoration(
                color: blue,
                borderRadius: BorderRadius.circular(30),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Step 2: Image-only upload boxes
  Widget _buildUploadTile({
    required String asset,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: double.infinity,
        height: 116,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            asset,
            width: double.infinity,
            height: 116,
            fit: BoxFit.fill,
          ),
        ),
      ),
    );
  }

  Widget _buildStepOne() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          width: double.infinity,
          height: 36,
          child: Text(
            'Unlock wallet transfers and higher limits by verifying your identity.',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12,
              fontWeight: FontWeight.w400,
              height: 1.5,
              color: Color(0xFF52525B),
            ),
          ),
        ),
        const SizedBox(height: 16),
        _buildTextField(
          label: 'Full Name (as on ID)',
          controller: nameController,
          focused: true,
        ),
        const SizedBox(height: 16),
        _buildTextField(
          label: 'Date of Birth',
          controller: dobController,
        ),
        const SizedBox(height: 16),
        _buildTextField(
          label: 'Address',
          controller: addressController,
        ),
        const SizedBox(height: 242),
        _buildContinueButton(
          label: 'Continue',
          onPressed: _continueToNextStep,
        ),
      ],
    );
  }

  Widget _buildStepTwo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTextField(
          label: 'Aadhaar or PAN Card Number',
          controller: idNumberController,
          focused: true,
        ),
        const SizedBox(height: 16),
        _buildUploadTile(
          asset: 'assets/images/upload_id.png',
          onTap: () {
            setState(() {
              frontUploaded = true;
            });
          },
        ),
        const SizedBox(height: 16),
        _buildUploadTile(
          asset: 'assets/images/upload_back.png',
          onTap: () {
            setState(() {
              backUploaded = true;
            });
          },
        ),
        const SizedBox(height: 202),
        _buildContinueButton(
          label: 'Continue',
          onPressed: _continueFromIdStep,
        ),
      ],
    );
  }

  Widget _buildStepThree() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: 16),
        SizedBox(
          width: 220,
          height: 220,
          child: Image.asset(
            'assets/images/selfie_frame.png',
            width: 220,
            height: 220,
            fit: BoxFit.contain,
          ),
        ),
        const SizedBox(height: 24),
        const SizedBox(
          width: double.infinity,
          height: 24,
          child: Text(
            'Position your face in the circle',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 16,
              fontWeight: FontWeight.w600,
              height: 1.5,
              color: Color(0xFF18181B),
            ),
          ),
        ),
        const SizedBox(height: 8),
        const SizedBox(
          width: double.infinity,
          height: 18,
          child: Text(
            'Ensure bright lighting and no glasses or hats.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12,
              fontWeight: FontWeight.w400,
              height: 1.5,
              color: Color(0xFF52525B),
            ),
          ),
        ),
        const SizedBox(height: 242),
        _buildContinueButton(
          label: 'Take Selfie',
          onPressed: _takeSelfie,
        ),
      ],
    );
  }

  Widget _buildKeyValueRow({
    required String label,
    required String value,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 24,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: Color(0xFF71717A),
            ),
          ),
          Text(
            value,
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: Color(0xFF18181B),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard() {
    return Container(
      width: double.infinity,
      height: 184,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0F000000),
            blurRadius: 16,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildKeyValueRow(
            label: 'Full Name',
            value: nameController.text,
          ),
          _buildKeyValueRow(
            label: 'Date of Birth',
            value: dobController.text,
          ),
          _buildKeyValueRow(
            label: 'ID Type',
            value: 'PAN Card',
          ),
          _buildKeyValueRow(
            label: 'ID Number',
            value: idNumberController.text,
          ),
          _buildKeyValueRow(
            label: 'Selfie',
            value: selfieCaptured ? 'Captured' : 'Not captured',
          ),
        ],
      ),
    );
  }

  Widget _buildConfirmationCheckbox() {
    return GestureDetector(
      onTap: () {
        setState(() {
          confirmAccuracy = !confirmAccuracy;
        });
      },
      child: Container(
        width: double.infinity,
        height: 63,
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFFD8E9FF),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: blue,
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: confirmAccuracy ? blue : Colors.white,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(
                  color: blue,
                  width: 1.5,
                ),
              ),
              child: confirmAccuracy
                  ? const Icon(
                Icons.check,
                size: 14,
                color: Colors.white,
              )
                  : null,
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Text(
                'I confirm all information is accurate and matches my document.',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  height: 1.5,
                  color: blue,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepFour() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSummaryCard(),
        const SizedBox(height: 16),
        _buildConfirmationCheckbox(),
        const SizedBox(height: 242),
        _buildContinueButton(
          label: 'Submit for Verification',
          onPressed: _submitVerification,
        ),
        const SizedBox(height: 12),
        const SizedBox(
          width: double.infinity,
          height: 15,
          child: Text(
            'Verification usually takes 2–4 hours. You’ll be notified via SMS.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 10,
              fontWeight: FontWeight.w400,
              height: 1.5,
              color: Color(0xFF71717A),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildContinueButton({
    required String label,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: blue,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24),
          shape: const StadiumBorder(),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildCurrentStep() {
    switch (currentStep) {
      case 1:
        return _buildStepOne();
      case 2:
        return _buildStepTwo();
      case 3:
        return _buildStepThree();
      case 4:
        return _buildStepFour();
      default:
        return _buildStepOne();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: background,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(24),
                  ),
                ),
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(24),
                  ),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildStepHeader(),
                        const SizedBox(height: 16),
                        _buildCurrentStep(),
                      ],
                    ),
                  ),
                ),git push origin master
              ),
            ),
          ],
        ),
      ),
    );
  }
}
