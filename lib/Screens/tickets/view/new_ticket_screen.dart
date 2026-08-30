import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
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
      backgroundColor: AppColors.bgLightCool,

      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        foregroundColor: AppColors.white,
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
                  color: AppColors.textLight,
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
                      color: AppColors.green,
                      onTap: () => controller.selectPriority('Low'),
                    ),
                  ),

                  const SizedBox(width: 8),

                  Obx(
                    () => PriorityButton(
                      title: 'Medium',
                      selected: controller.selectedPriority.value == 'Medium',
                      color: AppColors.warning,
                      onTap: () => controller.selectPriority('Medium'),
                    ),
                  ),

                  const SizedBox(width: 8),

                  Obx(
                    () => PriorityButton(
                      title: 'High',
                      selected: controller.selectedPriority.value == 'High',
                      color: AppColors.error,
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
                      backgroundColor: AppColors.accentBlue,
                      disabledBackgroundColor: AppColors.accentBlue.withValues(alpha: 0.6),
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
                              color: AppColors.white,
                            ),
                          )
                        : const Text(
                            'Submit Ticket',
                            style: TextStyle(
                              color: AppColors.white,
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
