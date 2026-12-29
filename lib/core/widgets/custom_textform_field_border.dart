import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:tracking/core/theme/app_theme.dart';
import 'package:tracking/core/utils/formatters.dart';

class CustomTextformFieldBorder extends StatefulWidget {
  final TextEditingController controller;
  final double fontSize;
  final FontWeight fontWeight;
  final String hintText;
  final String title;
  final bool isNumberOnly;
  final bool secureType;
  final EdgeInsets padding;
  final double width;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final String? Function(String?) validateFunc;

  const CustomTextformFieldBorder({
    super.key,
    required this.controller,
    required this.title,
    required this.isNumberOnly,
    required this.validateFunc,
    this.secureType = false,
    this.fontSize = 14,
    this.fontWeight = FontWeight.w600,
    this.padding = EdgeInsets.zero,
    required this.hintText,
    this.width = double.infinity,
    this.keyboardType,
    this.inputFormatters,
  });

  @override
  State<CustomTextformFieldBorder> createState() =>
      _CustomTextformFieldBorderState();
}

class _CustomTextformFieldBorderState extends State<CustomTextformFieldBorder> {
  final FocusNode _focusNode = FocusNode();
  Color focusColor = kGreyColor;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    if (!mounted) return;
    setState(() {
      // Ubah warna judul menjadi biru saat fokus, kembali abu-abu saat tidak.
      focusColor = _focusNode.hasFocus ? kPrimaryV2Color : kGreyColor;
    });
  }

  @override
  void dispose() {
    _focusNode
      ..removeListener(_onFocusChange)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width,
      margin: const EdgeInsets.only(bottom: 20),
      padding: widget.padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            toTitleCase(widget.title),
            style: secondaryTextStyle.copyWith(
              fontWeight: semibold,
              fontSize: 14,
              color: focusColor,
            ),
          ),
          const SizedBox(height: 7),
          TextFormField(
            focusNode: _focusNode,
            style: blackTextStyle.copyWith(
              fontSize: widget.fontSize,
              fontWeight: widget.fontWeight,
            ),
            controller: widget.controller,
            obscureText: widget.secureType,
            cursorColor: kBlackColor,
            validator: widget.validateFunc,
            keyboardType:
                widget.keyboardType ??
                (widget.isNumberOnly
                    ? TextInputType.number
                    : TextInputType.text),
            inputFormatters: widget.inputFormatters,
            autocorrect: !widget.secureType,
            enableSuggestions: !widget.secureType,
            onTapOutside: (_) => FocusScope.of(context).unfocus(),
            decoration: InputDecoration(
              hintText: widget.hintText,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: kPrimaryV2Color,
                  width: 1,
                ), // Ganti warna dan lebar sesuai kebutuhan
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: kPrimaryV2Color, width: 2),
              ),
              errorStyle: redTextStyle.copyWith(fontSize: 10),
              errorMaxLines: 1,
            ),
          ),
        ],
      ),
    );
  }
}
