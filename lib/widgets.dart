import 'package:flutter/material.dart';

const darkGreen = Color(0xFF0B4F45);
const cream = Color(0xFFFBF6EF);

class HeaderIllustration extends StatelessWidget {
  const HeaderIllustration({super.key});
  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 210,
      width: double.infinity,
      child: CustomPaint(painter: _HillsPainter()),
    );
  }
}

class _HillsPainter extends CustomPainter {
  const _HillsPainter();
  @override
  void paint(Canvas canvas, Size size) {
    final sky = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFFF7DCC8), Color(0xFFF3E3D3)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, sky);

    canvas.drawCircle(
      Offset(size.width * 0.68, size.height * 0.42),
      34,
      Paint()..color = const Color(0xFFF2A56B),
    );

    void hill(Color color, double top, double curve) {
      final path = Path()
        ..moveTo(0, size.height)
        ..lineTo(0, top)
        ..quadraticBezierTo(size.width * 0.35, top - curve, size.width * 0.65, top + 10)
        ..quadraticBezierTo(size.width * 0.85, top + curve * 0.4, size.width, top - 6)
        ..lineTo(size.width, size.height)
        ..close();
      canvas.drawPath(path, Paint()..color = color);
    }

    hill(const Color(0xFFB7C4B2), size.height * 0.62, 34);
    hill(const Color(0xFF7D9B8A), size.height * 0.74, 30);
    hill(const Color(0xFF14524A), size.height * 0.86, 26);

    final bird = Paint()
      ..color = const Color(0xFF3A4A44)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    for (final center in [Offset(size.width * 0.82, 58), Offset(size.width * 0.88, 76)]) {
      final wing = Path()
        ..moveTo(center.dx - 10, center.dy)
        ..quadraticBezierTo(center.dx - 3, center.dy - 6, center.dx, center.dy)
        ..quadraticBezierTo(center.dx + 3, center.dy - 6, center.dx + 10, center.dy);
      canvas.drawPath(wing, bird);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}









Widget inputField({
  required String label,
  required String hint,
  required IconData icon,
  required String? Function(String?) validator,
  TextInputType keyboardType = TextInputType.text,
  bool obscureText = false,
  Widget? suffixIcon,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      TextFormField(
        validator: validator,
        keyboardType: keyboardType,
        obscureText: obscureText,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        decoration: InputDecoration(
          hintText: hint,
          prefixIcon: Icon(icon),
          suffixIcon: suffixIcon,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: Colors.grey.shade400),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: darkGreen, width: 1.5),
          ),
        ),
      ),
    ],
  );
}




Widget primaryButton(String text, VoidCallback onPressed) {
  return SizedBox(
    width: double.infinity,
    height: 56,
    child: ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: darkGreen,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      child: Text(text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    ),
  );
}

Widget facebookButton(String text, VoidCallback onPressed) {
  return SizedBox(
    width: double.infinity,
    height: 56,
    child: OutlinedButton.icon(
      onPressed: onPressed,
      icon: const Icon(Icons.facebook, color: Color(0xFF1877F2), size: 28),
      label: Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
      style: OutlinedButton.styleFrom(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    ),
  );
}

Widget orDivider() {
  return const Row(
    children: [
      Expanded(child: Divider()),
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 12),
        child: Text('or', style: TextStyle(color: Colors.grey)),
      ),
      Expanded(child: Divider()),
    ],
  );
}




