import 'package:flutter/material.dart';
import 'package:get/get.dart';

// Change these imports to your actual project paths
import '../../../app/services/storage_service.dart';
import '../controller/subscription_controller.dart';

// ============================================================
// PLANS TAB
// ============================================================
//
// class PlansTab extends StatelessWidget {
//   const PlansTab({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return SingleChildScrollView(
//       physics: const BouncingScrollPhysics(),
//       padding: const EdgeInsets.fromLTRB(24, 45, 24, 80),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.stretch,
//         children: [
//           const Text(
//             'Our Product and Packages',
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               color: Color(0xFF252A30),
//               fontSize: 40,
//               fontWeight: FontWeight.w700,
//             ),
//           ),
//
//           const SizedBox(height: 12),
//
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 24),
//             child: RichText(
//               textAlign: TextAlign.center,
//               text: const TextSpan(
//                 style: TextStyle(
//                   color: Color(0xFF252A30),
//                   fontSize: 21,
//                   fontWeight: FontWeight.w600,
//                 ),
//                 children: [
//                   TextSpan(
//                     text:
//                     'JPC offers various product and packages. For subscription related queries contact: ',
//                   ),
//                   TextSpan(
//                     text: 'subscription@jpcsteel.in',
//                     style: TextStyle(
//                       color: Color(0xFF1677FF),
//                       fontWeight: FontWeight.w700,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//
//           const SizedBox(height: 52),
//
//           // ==========================================================
//           // BASIC + PREMIER
//           // ==========================================================
//
//           LayoutBuilder(
//             builder: (context, constraints) {
//               final isMobile = constraints.maxWidth < 800;
//
//               if (isMobile) {
//                 return Column(
//                   children: [
//                     ProductPlanCard(
//                       title: 'Basic Plan',
//                       subtitle: 'Basic Plan yearly',
//                       price: '₹ 350000/-',
//                       features: const [
//                         'Basic Plan',
//                         'TEST',
//                       ],
//                       isBasic: true,
//                       isSubscribeEnabled:
//                       _isSubscribeEnabled(Plan.basic),
//                       onSubscribe: () {
//                         if (_isSubscribeEnabled(Plan.basic)) {
//                           Get.find<SubscriptionController>()
//                               .showUpgradeDialogFor(Plan.basic);
//                         }
//                       },
//                     ),
//
//                     const SizedBox(height: 24),
//
//                     ProductPlanCard(
//                       title: 'Premier plan',
//                       subtitle: 'premier plan yearly',
//                       price: '₹ 750000/-',
//                       features: const [
//                         'TEST',
//                         'TEST',
//                         'TEST',
//                         'TEST',
//                       ],
//                       isBasic: false,
//                       isSubscribeEnabled:
//                       _isSubscribeEnabled(Plan.premium),
//                       onSubscribe: () {
//                         if (_isSubscribeEnabled(Plan.premium)) {
//                           Get.find<SubscriptionController>()
//                               .showUpgradeDialogFor(Plan.premium);
//                         }
//                       },
//                     ),
//                   ],
//                 );
//               }
//
//               return Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Expanded(
//                     child: ProductPlanCard(
//                       title: 'Basic Plan',
//                       subtitle: 'Basic Plan yearly',
//                       price: '₹ 350000/-',
//                       features: const [
//                         'Basic Plan',
//                         'TEST',
//                       ],
//                       isBasic: true,
//                       isSubscribeEnabled:
//                       _isSubscribeEnabled(Plan.basic),
//                       onSubscribe: () {
//                         if (_isSubscribeEnabled(Plan.basic)) {
//                           Get.find<SubscriptionController>()
//                               .showUpgradeDialogFor(Plan.basic);
//                         }
//                       },
//                     ),
//                   ),
//
//                   const SizedBox(width: 28),
//
//                   Expanded(
//                     child: ProductPlanCard(
//                       title: 'Premier plan',
//                       subtitle: 'premier plan yearly',
//                       price: '₹ 750000/-',
//                       features: const [
//                         'TEST',
//                         'TEST',
//                         'TEST',
//                         'TEST',
//                       ],
//                       isBasic: false,
//                       isSubscribeEnabled:
//                       _isSubscribeEnabled(Plan.premium),
//                       onSubscribe: () {
//                         if (_isSubscribeEnabled(Plan.premium)) {
//                           Get.find<SubscriptionController>()
//                               .showUpgradeDialogFor(Plan.premium);
//                         }
//                       },
//                     ),
//                   ),
//                 ],
//               );
//             },
//           ),
//
//           // ==========================================================
//           // STANDALONE
//           // ==========================================================
//
//           const SizedBox(height: 75),
//
//           const StandaloneSubscriptionSection(),
//
//           const SizedBox(height: 30),
//         ],
//       ),
//     );
//   }
//
//   bool _isSubscribeEnabled(Plan plan) {
//     final role = StorageService().role.toLowerCase().trim();
//
//     if (role == 'admin' || role == 'basic') {
//       return plan != Plan.basic;
//     }
//
//     if (role == 'premium') {
//       return false;
//     }
//
//     return true;
//   }
// }
// // =====================================================================
// // PRODUCT PLAN CARD
// // =====================================================================
//
// class ProductPlanCard extends StatelessWidget {
//   final String title;
//   final String subtitle;
//   final String price;
//   final List<String> features;
//   final bool isBasic;
//   final bool isSubscribeEnabled;
//   final VoidCallback onSubscribe;
//
//   const ProductPlanCard({
//     super.key,
//     required this.title,
//     required this.subtitle,
//     required this.price,
//     required this.features,
//     required this.isBasic,
//     required this.isSubscribeEnabled,
//     required this.onSubscribe,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       constraints: const BoxConstraints(
//         minHeight: 550,
//       ),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(18),
//         border: Border.all(
//           color: isBasic
//               ? const Color(0xFF06457F)
//               : const Color(0xFFE2E2E2),
//           width: isBasic ? 2 : 1.2,
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withValues(alpha: 0.08),
//             blurRadius: 8,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       clipBehavior: Clip.antiAlias,
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // ============================================================
//           // BLUE HEADER
//           // ============================================================
//
//           Container(
//             width: double.infinity,
//             padding: const EdgeInsets.fromLTRB(
//               20,
//               28,
//               20,
//               32,
//             ),
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   Color(0xFF06457F),
//                   Color(0xFF397FEA),
//                 ],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//               borderRadius: BorderRadius.only(
//                 bottomLeft: Radius.circular(24),
//                 bottomRight: Radius.circular(24),
//               ),
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Text(
//                   title,
//                   textAlign: TextAlign.center,
//                   style: const TextStyle(
//                     color: Colors.white,
//                     fontSize: 22,
//                     fontWeight: FontWeight.w700,
//                     height: 1.2,
//                   ),
//                 ),
//
//                 const SizedBox(height: 6),
//
//                 Text(
//                   subtitle,
//                   textAlign: TextAlign.center,
//                   style: const TextStyle(
//                     color: Color(0xFFD5DDF0),
//                     fontSize: 15,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//
//                 const SizedBox(height: 18),
//
//                 Text(
//                   price,
//                   textAlign: TextAlign.center,
//                   style: const TextStyle(
//                     color: Colors.white,
//                     fontSize: 24,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//
//                 const SizedBox(height: 8),
//
//                 const Text(
//                   '+ GST(as applicable)',
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 14,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           // ============================================================
//           // FEATURES
//           // ============================================================
//
//           Padding(
//             padding: const EdgeInsets.fromLTRB(
//               20,
//               20,
//               20,
//               0,
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: List.generate(
//                 features.length,
//                     (index) {
//                   return _PlanFeatureRow(
//                     text: features[index],
//                     showDivider: index != features.length - 1,
//                   );
//                 },
//               ),
//             ),
//           ),
//
//           const SizedBox(height: 24),
//
//           // ============================================================
//           // SUBSCRIBE BUTTON
//           // ============================================================
//
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 20),
//             child: SizedBox(
//               width: double.infinity,
//               height: 48,
//               child: ElevatedButton(
//                 onPressed: isSubscribeEnabled
//                     ? onSubscribe
//                     : null,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: isSubscribeEnabled
//                       ? const Color(0xFF1677FF)
//                       : const Color(0xFFE8E8E8),
//                   disabledBackgroundColor:
//                   const Color(0xFFE8E8E8),
//                   foregroundColor: Colors.white,
//                   disabledForegroundColor:
//                   const Color(0xFF999999),
//                   elevation: 0,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//                 child: Text(
//                   'Subscribe Now',
//                   style: TextStyle(
//                     color: isSubscribeEnabled
//                         ? Colors.white
//                         : const Color(0xFF999999),
//                     fontSize: 16,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // =====================================================================
// // PRODUCT PLAN FEATURE ROW
// // =====================================================================
//
// class _PlanFeatureRow extends StatelessWidget {
//   final String text;
//   final bool showDivider;
//
//   const _PlanFeatureRow({
//     required this.text,
//     required this.showDivider,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.symmetric(
//         vertical: 12,
//       ),
//       decoration: showDivider
//           ? const BoxDecoration(
//         border: Border(
//           bottom: BorderSide(
//             color: Color(0xFFE8E8E8),
//             width: 1,
//           ),
//         ),
//       )
//           : null,
//       child: Row(
//         children: [
//           Container(
//             width: 22,
//             height: 22,
//             decoration: const BoxDecoration(
//               color: Color(0xFF2DB357),
//               shape: BoxShape.circle,
//             ),
//             child: const Icon(
//               Icons.check,
//               color: Colors.white,
//               size: 14,
//             ),
//           ),
//
//           const SizedBox(width: 12),
//
//           Expanded(
//             child: Text(
//               text,
//               style: const TextStyle(
//                 color: Color(0xFF292D32),
//                 fontSize: 15,
//                 fontWeight: FontWeight.w400,
//                 height: 1.3,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // =====================================================================
// // STANDALONE SUBSCRIPTION SECTION
// // =====================================================================
//
// class StandaloneSubscriptionSection extends StatelessWidget {
//   const StandaloneSubscriptionSection({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         // ============================================================
//         // TITLE
//         // ============================================================
//
//         const Text(
//           'Standalone Subscription',
//           textAlign: TextAlign.center,
//           style: TextStyle(
//             color: Color(0xFF252A30),
//             fontSize: 34,
//             fontWeight: FontWeight.w700,
//           ),
//         ),
//
//         const SizedBox(height: 10),
//
//         // ============================================================
//         // SUBTITLE
//         // ============================================================
//
//         const Text(
//           'Choose standalone access for specific report requirements.',
//           textAlign: TextAlign.center,
//           style: TextStyle(
//             color: Color(0xFF5D6166),
//             fontSize: 20,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//
//         const SizedBox(height: 48),
//
//         // ============================================================
//         // STANDALONE CARDS
//         // ============================================================
//
//         LayoutBuilder(
//           builder: (context, constraints) {
//             final isMobile = constraints.maxWidth < 850;
//
//             final cards = [
//               const StandalonePlanCard(
//                 title: 'Performance Review',
//                 subtitle: 'January standalone',
//                 price: '₹ 25000/-',
//                 features: [
//                   'test',
//                 ],
//               ),
//
//               const StandalonePlanCard(
//                 title: 'Annual Statistics',
//                 subtitle: 'Annual Statistics standalone',
//                 price: '₹ 75000/-',
//                 features: [
//                   'TEST',
//                 ],
//               ),
//
//               const StandalonePlanCard(
//                 title: 'Test Standalone',
//                 subtitle: 'Standalone standalone',
//                 price: '₹ 75000/-',
//                 features: [
//                   'TEST',
//                 ],
//               ),
//             ];
//
//             // ========================================================
//             // MOBILE
//             // ========================================================
//
//             if (isMobile) {
//               return Column(
//                 children: [
//                   cards[0],
//
//                   const SizedBox(height: 24),
//
//                   cards[1],
//
//                   const SizedBox(height: 24),
//
//                   cards[2],
//                 ],
//               );
//             }
//
//             // ========================================================
//             // DESKTOP
//             // ========================================================
//
//             return Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Expanded(
//                   child: cards[0],
//                 ),
//
//                 const SizedBox(width: 26),
//
//                 Expanded(
//                   child: cards[1],
//                 ),
//
//                 const SizedBox(width: 26),
//
//                 Expanded(
//                   child: cards[2],
//                 ),
//               ],
//             );
//           },
//         ),
//       ],
//     );
//   }
// }
//
// // =====================================================================
// // STANDALONE PLAN CARD
// // =====================================================================
//
// class StandalonePlanCard extends StatelessWidget {
//   final String title;
//   final String subtitle;
//   final String price;
//   final List<String> features;
//
//   const StandalonePlanCard({
//     super.key,
//     required this.title,
//     required this.subtitle,
//     required this.price,
//     required this.features,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//
//       // Fixed minimum height prevents layout issues inside
//       // SingleChildScrollView.
//       constraints: const BoxConstraints(
//         minHeight: 480,
//       ),
//
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(22),
//         border: Border.all(
//           color: const Color(0xFFE2E2E2),
//           width: 1.2,
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withValues(alpha: 0.08),
//             blurRadius: 8,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//
//       clipBehavior: Clip.antiAlias,
//
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // ============================================================
//           // BLUE HEADER
//           // ============================================================
//
//           Container(
//             width: double.infinity,
//             padding: const EdgeInsets.fromLTRB(
//               20,
//               34,
//               20,
//               40,
//             ),
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   Color(0xFF06457F),
//                   Color(0xFF397FEA),
//                 ],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//               borderRadius: BorderRadius.only(
//                 bottomLeft: Radius.circular(24),
//                 bottomRight: Radius.circular(24),
//               ),
//             ),
//             child: Column(
//               children: [
//                 // ------------------------------------------------------
//                 // TITLE
//                 // ------------------------------------------------------
//
//                 Text(
//                   title,
//                   textAlign: TextAlign.center,
//                   style: const TextStyle(
//                     color: Colors.white,
//                     fontSize: 22,
//                     fontWeight: FontWeight.w700,
//                     height: 1.2,
//                   ),
//                 ),
//
//                 const SizedBox(height: 8),
//
//                 // ------------------------------------------------------
//                 // SUBTITLE
//                 // ------------------------------------------------------
//
//                 Text(
//                   subtitle,
//                   textAlign: TextAlign.center,
//                   style: const TextStyle(
//                     color: Color(0xFFD5DDF0),
//                     fontSize: 16,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//
//                 const SizedBox(height: 25),
//
//                 // ------------------------------------------------------
//                 // PRICE
//                 // ------------------------------------------------------
//
//                 Text(
//                   price,
//                   textAlign: TextAlign.center,
//                   style: const TextStyle(
//                     color: Colors.white,
//                     fontSize: 24,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//
//                 const SizedBox(height: 12),
//
//                 // ------------------------------------------------------
//                 // GST
//                 // ------------------------------------------------------
//
//                 const Text(
//                   '+ GST(as applicable)',
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 16,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           // ============================================================
//           // FEATURES
//           // ============================================================
//
//           Padding(
//             padding: const EdgeInsets.fromLTRB(
//               26,
//               28,
//               26,
//               0,
//             ),
//             child: Column(
//               children: List.generate(
//                 features.length,
//                     (index) {
//                   return _StandaloneFeatureRow(
//                     text: features[index],
//                     showDivider:
//                     index != features.length - 1,
//                   );
//                 },
//               ),
//             ),
//           ),
//
//           // ============================================================
//           // SPACE BEFORE BUTTON
//           // ============================================================
//
//           const SizedBox(height: 45),
//
//           // ============================================================
//           // SUBSCRIBE BUTTON
//           // ============================================================
//
//           Padding(
//             padding: const EdgeInsets.fromLTRB(
//               26,
//               0,
//               26,
//               28,
//             ),
//             child: SizedBox(
//               width: double.infinity,
//               height: 53,
//               child: ElevatedButton.icon(
//                 onPressed: () {
//                   // TODO:
//                   // Add standalone subscription action here.
//                 },
//
//                 icon: const Icon(
//                   Icons.credit_card_outlined,
//                   size: 22,
//                 ),
//
//                 label: const Text(
//                   'Subscribe Now',
//                   style: TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor:
//                   const Color(0xFF1677FF),
//                   foregroundColor: Colors.white,
//                   elevation: 0,
//                   shape: RoundedRectangleBorder(
//                     borderRadius:
//                     BorderRadius.circular(8),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // =====================================================================
// // STANDALONE FEATURE ROW
// // =====================================================================
//
// class _StandaloneFeatureRow extends StatelessWidget {
//   final String text;
//   final bool showDivider;
//
//   const _StandaloneFeatureRow({
//     required this.text,
//     required this.showDivider,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.symmetric(
//         vertical: 13,
//       ),
//       decoration: showDivider
//           ? const BoxDecoration(
//         border: Border(
//           bottom: BorderSide(
//             color: Color(0xFFE8E8E8),
//             width: 1,
//           ),
//         ),
//       )
//           : null,
//       child: Row(
//         children: [
//           // ==========================================================
//           // GREEN CHECK
//           // ==========================================================
//
//           Container(
//             width: 24,
//             height: 24,
//             decoration: const BoxDecoration(
//               color: Color(0xFF2DB357),
//               shape: BoxShape.circle,
//             ),
//             child: const Icon(
//               Icons.check,
//               color: Colors.white,
//               size: 15,
//             ),
//           ),
//
//           const SizedBox(width: 14),
//
//           // ==========================================================
//           // FEATURE TEXT
//           // ==========================================================
//
//           Expanded(
//             child: Text(
//               text,
//               style: const TextStyle(
//                 color: Color(0xFF292D32),
//                 fontSize: 16,
//                 fontWeight: FontWeight.w400,
//                 height: 1.3,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }