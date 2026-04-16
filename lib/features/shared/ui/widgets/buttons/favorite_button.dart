import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/features/home/domain/repository/home_repository.dart';
import 'package:dajajati/features/shared/ui/widgets/snack_bar/error_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FavoriteButton extends StatefulWidget {
  final bool inWishlist;
  final double size;
  final double iconSize;
  final int id;

  const FavoriteButton({
    super.key,
    required this.inWishlist,
    this.size = 26,
    this.iconSize = 18,
    required this.id,
  });

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton> with ApiHelperMixin {
  final _homeRepo = Get.find<HomeRepository>();
  bool isFavorite = false;
  bool loading = false;

  @override
  void initState() {
    isFavorite = widget.inWishlist;
    super.initState();
  }

  Future<void> addToFavorite() async {
    if (loading) return;
    final prevState = isFavorite;
    setState(() {
      isFavorite = !isFavorite;
    });
    await executeApi(
      action: () async {
        loading = true;
        setState(() {});
        await _homeRepo.addToFavorite(params: widget.id);
      },
      errorHandler: (error) {
        isFavorite = prevState;
        showErrorSnackBar(error.message ?? '');
        setState(() {});
      },
      after: () {
        loading = false;
        setState(() {});
      },
    );
  }

  Future<void> removeFromFavorite() async {
    if (loading) return;
    final prevState = isFavorite;
    setState(() {
      isFavorite = !isFavorite;
    });
    await executeApi(
      action: () async {
        loading = true;
        setState(() {});
        await _homeRepo.removeFromFavorite(params: widget.id);
      },
      errorHandler: (error) {
        isFavorite = prevState;
        showErrorSnackBar(error.message ?? '');
        setState(() {});
      },
      after: () {
        loading = false;
        setState(() {});
      },
    );
  }

  void onTapFavorite() {
    if (isFavorite) {
      removeFromFavorite();
    } else {
      addToFavorite();
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTapFavorite,
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(shape: .circle, color: Get.theme.cardColor),
        child: Icon(
          isFavorite ? Icons.favorite : Icons.favorite_border_outlined,
          size: widget.iconSize,
          color: Get.theme.colorScheme.primaryContainer,
        ),
      ),
    );
  }
}
