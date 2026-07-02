part of '../article_detail_page.dart';

class _PremiumBody extends StatelessWidget {
  const _PremiumBody({required this.paragraph, required this.bodyStyle});

  final String paragraph;
  final TextStyle? bodyStyle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ShaderMask(
          shaderCallback: (rect) => const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.black, Colors.transparent],
            stops: [0.55, 1.0],
          ).createShader(rect),
          blendMode: BlendMode.dstIn,
          child: Text(
            paragraph,
            maxLines: 3,
            overflow: TextOverflow.clip,
            style: bodyStyle,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        const _PremiumPaywall(),
      ],
    );
  }
}
