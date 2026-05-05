import 'package:newst/imports.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CustomCachedNetworkImage extends StatelessWidget {
  const CustomCachedNetworkImage({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.errorWidget,
    this.placeholder,
    this.fit,
  });

  final String imageUrl;
  final double? width, height;
  final Widget? errorWidget, placeholder;
  final BoxFit? fit;

  @override
  Widget build(BuildContext context) {
    final image = CachedNetworkImage(
      imageUrl: imageUrl,
      fit: fit ?? BoxFit.cover,
      placeholder: (context, url) =>
          placeholder ??
          Skeletonizer(
            child: SizedBox(width: double.infinity, height: height ?? 200),
          ),
      errorWidget: (context, url, error) =>
          errorWidget ??
          Image.asset(AppAssets.homePlaceholder, fit: fit ?? BoxFit.cover),
    );

    if (width != null || height != null) {
      return SizedBox(width: width, height: height, child: image);
    }

    return AspectRatio(aspectRatio: 16 / 9, child: image);
  }
}
