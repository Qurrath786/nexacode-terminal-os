class GlowingBackground extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Opacity(
        opacity: 0.05,
        child: Image.asset('assets/images/nexa_logo.png', fit: BoxFit.cover),
      ),
    );
  }
}
