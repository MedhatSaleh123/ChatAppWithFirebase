class OptionTile {
  final String image;
  final String title;
  final String subTitle;
  final void Function() onTap;

  OptionTile({
    required this.image,
    required this.title,
    required this.subTitle,
    required this.onTap,
  });
}
