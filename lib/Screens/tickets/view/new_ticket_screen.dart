import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/new_ticket_controller.dart';
import '../widgets/dropdown_field.dart';
import '../widgets/field_label.dart';
import '../widgets/input_field.dart';
import '../widgets/priority_button.dart';

class NewTicketScreen extends GetView<NewTicketController> {
  const NewTicketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),

      appBar: AppBar(
        backgroundColor: const Color(0xFF064E8C),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'New Support Ticket',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Text(
                'Create a new ticket',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF20262D),
                ),
              ),

              const SizedBox(height: 4),

              const Text(
                'Tell us about your issue and our support team will help you.',
                style: TextStyle(
                  fontSize: 11,
                  color: Color(0xFF7C858F),
                ),
              ),

              const SizedBox(height: 18),

              // ====================================================
              // CATEGORY
              // ====================================================
              const FieldLabel(
                title: 'Category',
                required: true,
              ),

              const SizedBox(height: 6),

              Obx(
                () => DropdownField(
                  value: controller.selectedCategory.value,
                  items: controller.categories,
                  onChanged: controller.selectCategory,
                ),
              ),

              const SizedBox(height: 14),

              // ====================================================
              // SUBJECT
              // ====================================================
              const FieldLabel(
                title: 'Subject',
                required: true,
              ),

              const SizedBox(height: 6),

              InputField(
                controller: controller.subjectController,
                hint: 'Enter ticket subject',
              ),

              const SizedBox(height: 14),

              // ====================================================
              // PRIORITY
              // ====================================================
              const FieldLabel(
                title: 'Priority',
              ),

              const SizedBox(height: 6),

              Row(
                children: [
                  Obx(
                    () => PriorityButton(
                      title: 'Low',
                      selected: controller.selectedPriority.value == 'Low',
                      color: const Color(0xFF18A957),
                      onTap: () => controller.selectPriority('Low'),
                    ),
                  ),

                  const SizedBox(width: 8),

                  Obx(
                    () => PriorityButton(
                      title: 'Medium',
                      selected: controller.selectedPriority.value == 'Medium',
                      color: const Color(0xFFF28B20),
                      onTap: () => controller.selectPriority('Medium'),
                    ),
                  ),

                  const SizedBox(width: 8),

                  Obx(
                    () => PriorityButton(
                      title: 'High',
                      selected: controller.selectedPriority.value == 'High',
                      color: const Color(0xFFE53935),
                      onTap: () => controller.selectPriority('High'),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // ====================================================
              // DESCRIPTION
              // ====================================================
              const FieldLabel(
                title: 'Description',
                required: true,
              ),

              const SizedBox(height: 6),

              InputField(
                controller: controller.descriptionController,
                hint: 'Describe your issue...',
                maxLines: 6,
              ),

              const SizedBox(height: 14),

              // ====================================================
              // ATTACHMENT
              // ====================================================
              // const FieldLabel(
              //   title: 'Attachment',
              // ),
              //
              // const SizedBox(height: 6),

              // GestureDetector(
              //   onTap: () {
              //     // File picker can be added here
              //   },
              //   child: Container(
              //     width: double.infinity,
              //     height: 82,
              //     decoration: BoxDecoration(
              //       color: Colors.white,
              //       borderRadius: BorderRadius.circular(9),
              //       border: Border.all(
              //         color: const Color(0xFFDCE2EA),
              //       ),
              //     ),
              //     child: const Column(
              //       mainAxisAlignment: MainAxisAlignment.center,
              //       children: [
              //         Icon(
              //           Icons.cloud_upload_outlined,
              //           color: Color(0xFF4268A8),
              //           size: 25,
              //         ),
              //         SizedBox(height: 5),
              //         Text(
              //           'Tap to upload a file',
              //           style: TextStyle(
              //             fontSize: 11,
              //             fontWeight: FontWeight.w600,
              //             color: Color(0xFF4E5E73),
              //           ),
              //         ),
              //         SizedBox(height: 2),
              //         Text(
              //           'PDF, JPG, PNG up to 10 MB',
              //           style: TextStyle(
              //             fontSize: 10,
              //             color: Color(0xFF9099A5),
              //           ),
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
              //
              // const SizedBox(height: 24),

              // ====================================================
              // CREATE TICKET
              // ====================================================
              Obx(
                () => SizedBox(
                  width: double.infinity,
                  height: 46,
                  child: ElevatedButton(
                    onPressed: controller.isSubmitting.value
                        ? null
                        : controller.createTicket,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0D5CFF),
                      disabledBackgroundColor: const Color(0xFF0D5CFF).withValues(alpha: 0.6),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(9),
                      ),
                    ),
                    child: controller.isSubmitting.value
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.5,
                              color: Colors.white,
                            ),
                          )
                        : const Text(
                            'Submit Ticket',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
