// import 'package:flutter/material.dart';
// import '../core/constants/app_colors.dart';
//
// class JpcLogo extends StatelessWidget {
//   const JpcLogo({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: 290,
//       height: 170,
//       child: Stack(
//         alignment: Alignment.center,
//         children: [
//           Positioned(
//             top: 0,
//             left: 35,
//             right: 25,
//             height: 75,
//             child: CustomPaint(
//               painter: _JpcSwooshPainter(),
//             ),
//           ),
//           Positioned(
//             top: 58,
//             left: 48,
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.end,
//               children: [
//                 const Padding(
//                   padding: EdgeInsets.only(bottom: 7, right: 6),
//                   child: Text(
//                     '★',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 22,
//                     ),
//                   ),
//                 ),
//                 Text(
//                   'JPC',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 74,
//                     height: .85,
//                     fontWeight: FontWeight.w900,
//                     letterSpacing: -3,
//                     shadows: [
//                       Shadow(
//                         color: Colors.black.withOpacity(.15),
//                         blurRadius: 3,
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           const Positioned(
//             bottom: 4,
//             child: Text(
//               'S  T  E  E  L',
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 20,
//                 fontWeight: FontWeight.w600,
//                 letterSpacing: 6,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class _JpcSwooshPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final white = Paint()
//       ..color = Colors.white
//       ..style = PaintingStyle.fill;
//
//     final orange = Paint()
//       ..color = AppColors.orange
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 8
//       ..strokeCap = StrokeCap.round;
//
//     final green = Paint()
//       ..color = AppColors.green
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = 7
//       ..strokeCap = StrokeCap.round;
//
//     final p = Path()
//       ..moveTo(10, 48)
//       ..cubicTo(52, 76, 73, 70, 105, 35)
//       ..cubicTo(130, 8, 156, 2, 183, 4)
//       ..cubicTo(151, 12, 130, 23, 110, 45)
//       ..cubicTo(75, 82, 45, 88, 10, 48)
//       ..close();
//     canvas.drawPath(p, white);
//
//     final orangePath = Path()
//       ..moveTo(107, 36)
//       ..cubicTo(133, 8, 164, 2, 202, 10);
//     canvas.drawPath(orangePath, orange);
//
//     final greenPath = Path()
//       ..moveTo(125, 44)
//       ..cubicTo(151, 20, 181, 17, 213, 28);
//     canvas.drawPath(greenPath, green);
//   }
//
//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
// }
