
import 'package:flutter/material.dart';

class DeleteAccountScreen extends StatefulWidget {
  const DeleteAccountScreen({super.key});

  @override
  State<DeleteAccountScreen> createState() => _DeleteAccountScreenState();
}

class _DeleteAccountScreenState extends State<DeleteAccountScreen> {
  static const Color primaryBlue = Color(0xFF004097);
  static const Color dangerRed = Color(0xFFEF4444);
  static const Color appBackground = Color(0xFFF4F8FB);

  bool understood = true;


  final TextEditingController otpController = TextEditingController();

  @override
  void dispose() {
    otpController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(fontFamily: 'Poppins'),
        ),
      ),
    );
  }

  void _deleteAccount() {
    if (!understood) {
      _showMessage('Please confirm that you understand this action.');
      return;
    }

    if (otpController.text.trim().length != 6) {
      _showMessage('Please enter your 6-digit OTP.');
      return;
    }

    _showMessage(
      'OTP verification and account deletion are not connected yet.',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      // Status bar safe area added
      body: SafeArea(
        top: true,
        bottom: false,
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: appBackground,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(24),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildWarningCard(),
                        const SizedBox(height: 16),
                        const Text(
                          'Your data will be erased from our databases within 30 days.',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            height: 1.5,
                            color: Color(0xFF71717A),
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildConfirmationCheckbox(),
                        const SizedBox(height: 16),
                        _buildOtpField(),
                        const SizedBox(height: 16),
                        _buildDeleteButton(),
                        const SizedBox(height: 16),
                        _buildCancelButton(),
                        const SizedBox(height: 16),
                        Center(
                          child: GestureDetector(
                            onTap: () {
                              _showMessage(
                                'Data download will be available soon.',
                              );
                            },
                            child: const Text(
                              'Download my data before deletion',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                height: 1.5,
                                color: primaryBlue,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // HEADER - 390 x 72
  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      height: 72,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      color: Colors.black,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const SizedBox(
              width: 141,
              height: 21,
              child: Row(
                children: [
                  Icon(
                    Icons.arrow_back,
                    size: 20,
                    color: Colors.white,
                  ),
                  SizedBox(width: 12),
                  SizedBox(
                    width: 109,
                    child: Text(
                      'Delete Account',
                      maxLines: 1,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        height: 1.5,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, '/notifications');
            },
            child: const SizedBox(
              width: 24,
              height: 24,
              child: Icon(
                Icons.notifications_none,
                size: 24,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWarningCard() {
    return Container(
      width: double.infinity,
      height: 182,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF2F2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFFFCA5A5),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'This action is permanent and cannot be undone.',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12,
              fontWeight: FontWeight.w600,
              height: 1.5,
              color: dangerRed,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'The following data will be permanently deleted',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 12,
              fontWeight: FontWeight.w400,
              height: 1.5,
              color: Color(0xFF18181B),
            ),
          ),
          const SizedBox(height: 8),
          _buildWarningItem('Personal profile and KYC documents'),
          _buildWarningItem('Enrolled courses and learning progress'),
          _buildWarningItem('Issued certificates and transcripts'),
          _buildWarningItem('Wallet balance and transaction statements'),
        ],
      ),
    );
  }

  Widget _buildWarningItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          const SizedBox(
            width: 14,
            height: 18,
            child: Icon(
              Icons.close,
              size: 14,
              color: dangerRed,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12,
                fontWeight: FontWeight.w400,
                height: 1.5,
                color: Color(0xFF52525B),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConfirmationCheckbox() {
    return GestureDetector(
      onTap: () {
        setState(() {
          understood = !understood;
        });
      },
      child: Container(
        width: double.infinity,
        height: 47,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: understood
              ? const Color(0xFFD8E9FF)
              : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: understood
                ? primaryBlue
                : const Color(0xFFD4D4D8),
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: understood ? primaryBlue : Colors.white,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(
                  color: primaryBlue,
                  width: 1.5,
                ),
              ),
              child: understood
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
                'I understand this action is irreversible',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  height: 1.5,
                  color: primaryBlue,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOtpField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Enter OTP to verify identity',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 12,
            fontWeight: FontWeight.w600,
            height: 1.5,
            color: Color(0xFF18181B),
          ),
        ),
        const SizedBox(height: 4),
        Container(
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: const Color(0xFFD4D4D8),
              width: 1,
            ),
          ),
          child: Center(
            child: TextField(
              controller: otpController,
              obscureText: true,
              keyboardType: TextInputType.number,
              maxLength: 6,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 14,
                color: Color(0xFF18181B),
              ),
              decoration: const InputDecoration(
                hintText: '••••••',
                hintStyle: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  color: Color(0xFF18181B),
                ),
                counterText: '',
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDeleteButton() {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: _deleteAccount,
        style: ElevatedButton.styleFrom(
          backgroundColor: dangerRed,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: const StadiumBorder(),
        ),
        child: const Text(
          'Delete My Account',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildCancelButton() {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: OutlinedButton(
        onPressed: () => Navigator.pop(context),
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: primaryBlue,
          side: const BorderSide(
            color: primaryBlue,
            width: 1.5,
          ),
          shape: const StadiumBorder(),
        ),
        child: const Text(
          'Cancel',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: primaryBlue,
          ),
        ),
      ),
    );
  }
}
