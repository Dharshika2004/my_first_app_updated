import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'ui_loader.dart';

class Page9 extends StatelessWidget {
  final int? moduleNumber;
  final int? completed;
  final int? total;

  const Page9({
    super.key,
    this.moduleNumber,
    this.completed,
    this.total,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>>(
      future: loadPageData('page9'),
      builder: (context, snapshot) {
        // -----------------------------
        // LOADING
        // -----------------------------
        if (snapshot.connectionState ==
            ConnectionState.waiting) {
          return Center(
            child: SizedBox(
              width: 340,
              height: 348,
              child: Material(
                color: Colors.white,
                borderRadius:
                BorderRadius.circular(24),
                child: const Center(
                  child: CircularProgressIndicator(
                    color: Color(0xFF0752A4),
                  ),
                ),
              ),
            ),
          );
        }

        // -----------------------------
        // JSON DATA
        // -----------------------------
        final Map<String, dynamic> data =
            snapshot.data ?? {};

        final int currentModule =
            moduleNumber ?? 3;

        int completedValue =
            completed ?? 5;

        int totalValue =
            total ?? 8;

        // -----------------------------
        // READ PROGRESS FROM JSON
        // -----------------------------
        final dynamic progressText =
        data['moduleProgress'];

        if (completed == null &&
            progressText != null) {
          final String value =
          progressText.toString();

          final RegExpMatch? match =
          RegExp(
            r'(\d+)\s*/\s*(\d+)',
          ).firstMatch(value);

          if (match != null) {
            completedValue =
                int.tryParse(
                  match.group(1)!,
                ) ??
                    5;

            totalValue =
                int.tryParse(
                  match.group(2)!,
                ) ??
                    8;
          }
        }

        // -----------------------------
        // DEFAULT JSON VALUES
        // -----------------------------
        String message =
            data['message']?.toString() ??
                'You need to complete Module 2 first to access this content. Complete the remaining lessons to proceed.';

        String buttonText =
            data['buttonText']?.toString() ??
                'Go to Module 2';

        String progressTitle =
            data['moduleProgressTitle']
                ?.toString() ??
                'Module 2 Progress';

        String dismissText =
            data['dismissText']?.toString() ??
                'Dismiss';

        // -----------------------------
        // MODULE 3 LOCK
        // -----------------------------
        if (currentModule == 3) {
          message =
          'You need to complete Module 2 first to access this content. Complete the remaining lessons to proceed.';

          buttonText =
          'Go to Module 2';

          progressTitle =
          'Module 2 Progress';
        }

        // -----------------------------
        // MODULE 4 LOCK
        // -----------------------------
        else if (currentModule == 4) {
          message =
          'You need to complete Module 3 first to access this content. Complete the remaining lessons to proceed.';

          buttonText =
          'Go to Module 3';

          progressTitle =
          'Module 3 Progress';
        }

        return _buildPopup(
          context,
          message: message,
          progressTitle: progressTitle,
          completedValue: completedValue,
          totalValue: totalValue,
          buttonText: buttonText,
          dismissText: dismissText,
        );
      },
    );
  }

  // ============================================================
  // POPUP
  // ============================================================

  Widget _buildPopup(
      BuildContext context, {
        required String message,
        required String progressTitle,
        required int completedValue,
        required int totalValue,
        required String buttonText,
        required String dismissText,
      }) {
    final double progress =
    totalValue > 0
        ? (completedValue / totalValue)
        .clamp(0.0, 1.0)
        : 0.0;

    return Center(
      child: SizedBox(
        width: 340,
        height: 348,
        child: Material(
          color: Colors.white,
          borderRadius:
          BorderRadius.circular(24),
          clipBehavior: Clip.antiAlias,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              20,
              16,
              20,
              14,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // ==================================================
                // LOCK ICON
                // ==================================================

                Container(
                  width: 56,
                  height: 56,
                  decoration:
                  const BoxDecoration(
                    color: Color(0xFFF4F5F7),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.lock_outline,
                    color: Color(0xFF0752A4),
                    size: 30,
                  ),
                ),

                const SizedBox(height: 8),

                // ==================================================
                // MODULE LOCKED
                // ==================================================

                SizedBox(
                  height: 25,
                  child: Text(
                    'Module Locked',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      color:
                      const Color(0xFF111111),
                      fontSize: 20,
                      fontWeight:
                      FontWeight.w400,
                      height: 1,
                    ),
                  ),
                ),

                const SizedBox(height: 6),

                // ==================================================
                // DESCRIPTION
                // ==================================================

                SizedBox(
                  height: 48,
                  child: Text(
                    message,
                    textAlign: TextAlign.center,
                    maxLines: 3,
                    overflow:
                    TextOverflow.ellipsis,
                    style: GoogleFonts.poppins(
                      color:
                      const Color(0xFF777A80),
                      fontSize: 12,
                      fontWeight:
                      FontWeight.w400,
                      height: 1.3,
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                // ==================================================
                // PROGRESS BOX
                // ==================================================

                Container(
                  width: double.infinity,
                  height: 62,
                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color:
                    const Color(0xFFF6F6F7),
                    borderRadius:
                    BorderRadius.circular(11),
                  ),
                  child: Column(
                    mainAxisSize:
                    MainAxisSize.min,
                    children: [
                      SizedBox(
                        height: 17,
                        child: Row(
                          children: [
                            // MODULE 2 PROGRESS
                            Expanded(
                              child: Text(
                                progressTitle,
                                maxLines: 1,
                                overflow:
                                TextOverflow
                                    .ellipsis,
                                style:
                                GoogleFonts
                                    .poppins(
                                  color:
                                  const Color(
                                    0xFF171717,
                                  ),
                                  fontSize: 12,
                                  fontWeight:
                                  FontWeight.w600,
                                  height: 1,
                                ),
                              ),
                            ),

                            const SizedBox(
                              width: 5,
                            ),

                            // 5 / 8 COMPLETED
                            Text(
                              '$completedValue / $totalValue Completed',
                              style:
                              GoogleFonts
                                  .poppins(
                                color:
                                const Color(
                                  0xFF0752A4,
                                ),
                                fontSize: 12,
                                fontWeight:
                                FontWeight.w600,
                                height: 1,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 7),

                      // PROGRESS BAR
                      SizedBox(
                        width: double.infinity,
                        height: 8,
                        child: ClipRRect(
                          borderRadius:
                          BorderRadius
                              .circular(8),
                          child: Stack(
                            children: [
                              Container(
                                width:
                                double.infinity,
                                height: 8,
                                color:
                                const Color(
                                  0xFFD5D7DC,
                                ),
                              ),
                              FractionallySizedBox(
                                widthFactor:
                                progress,
                                alignment:
                                Alignment
                                    .centerLeft,
                                child: Container(
                                  height: 8,
                                  color:
                                  const Color(
                                    0xFF0752A4,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // ==================================================
                // GO TO MODULE BUTTON
                // ==================================================

                SizedBox(
                  width: double.infinity,
                  height: 45,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style:
                    ElevatedButton.styleFrom(
                      backgroundColor:
                      const Color(
                        0xFF0752A4,
                      ),
                      foregroundColor:
                      Colors.white,
                      elevation: 0,
                      padding: EdgeInsets.zero,
                      shape:
                      RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(
                          24,
                        ),
                      ),
                    ),
                    child: SizedBox(
                      width: 102,
                      height: 21,
                      child: Center(
                        child: Text(
                          buttonText,
                          maxLines: 1,
                          style:
                          GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight:
                            FontWeight.w600,
                            height: 1,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 7),

                // ==================================================
                // DISMISS
                // ==================================================

                SizedBox(
                  height: 18,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      dismissText,
                      style:
                      GoogleFonts.poppins(
                        color: const Color(
                          0xFF66686B,
                        ),
                        fontSize: 12,
                        fontWeight:
                        FontWeight.w400,
                        height: 1,
                        decoration:
                        TextDecoration
                            .underline,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}