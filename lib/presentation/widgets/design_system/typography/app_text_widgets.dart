import 'package:flutter/material.dart';

// ── Shared mixin ────────────────────────────────────────────────────────────
// Each text widget delegates style resolution to Theme.of(context).textTheme,
// then optionally overrides with 'style', 'color', 'maxLines', 'overflow'.

mixin _AppTextMixin on Widget {
  String get data;
  TextStyle? get style;
  TextAlign? get textAlign;
  int? get maxLines;
  TextOverflow? get overflow;
  Color? get color;

  Widget _build(BuildContext context, TextStyle? base) {
    var resolved = base ?? const TextStyle();
    if (style != null) resolved = resolved.merge(style);
    if (color != null) resolved = resolved.copyWith(color: color);
    return Text(
      data,
      style: resolved,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow ?? (maxLines != null ? TextOverflow.ellipsis : null),
    );
  }
}

// ── Macro to reduce boilerplate ──────────────────────────────────────────────
// Flutter does not allow macros yet, so we define each class explicitly.

class TextDisplayLarge extends StatelessWidget {
  const TextDisplayLarge(this.data, {super.key, this.style, this.textAlign, this.maxLines, this.overflow, this.color});
  final String data; final TextStyle? style; final TextAlign? textAlign; final int? maxLines; final TextOverflow? overflow; final Color? color;
  @override Widget build(BuildContext context) {
    var s = Theme.of(context).textTheme.displayLarge ?? const TextStyle();
    if (style != null) s = s.merge(style); if (color != null) s = s.copyWith(color: color);
    return Text(data, style: s, textAlign: textAlign, maxLines: maxLines, overflow: overflow ?? (maxLines != null ? TextOverflow.ellipsis : null));
  }
}

class TextDisplayMedium extends StatelessWidget {
  const TextDisplayMedium(this.data, {super.key, this.style, this.textAlign, this.maxLines, this.overflow, this.color});
  final String data; final TextStyle? style; final TextAlign? textAlign; final int? maxLines; final TextOverflow? overflow; final Color? color;
  @override Widget build(BuildContext context) {
    var s = Theme.of(context).textTheme.displayMedium ?? const TextStyle();
    if (style != null) s = s.merge(style); if (color != null) s = s.copyWith(color: color);
    return Text(data, style: s, textAlign: textAlign, maxLines: maxLines, overflow: overflow ?? (maxLines != null ? TextOverflow.ellipsis : null));
  }
}

class TextDisplaySmall extends StatelessWidget {
  const TextDisplaySmall(this.data, {super.key, this.style, this.textAlign, this.maxLines, this.overflow, this.color});
  final String data; final TextStyle? style; final TextAlign? textAlign; final int? maxLines; final TextOverflow? overflow; final Color? color;
  @override Widget build(BuildContext context) {
    var s = Theme.of(context).textTheme.displaySmall ?? const TextStyle();
    if (style != null) s = s.merge(style); if (color != null) s = s.copyWith(color: color);
    return Text(data, style: s, textAlign: textAlign, maxLines: maxLines, overflow: overflow ?? (maxLines != null ? TextOverflow.ellipsis : null));
  }
}

class TextHeadlineLarge extends StatelessWidget {
  const TextHeadlineLarge(this.data, {super.key, this.style, this.textAlign, this.maxLines, this.overflow, this.color});
  final String data; final TextStyle? style; final TextAlign? textAlign; final int? maxLines; final TextOverflow? overflow; final Color? color;
  @override Widget build(BuildContext context) {
    var s = Theme.of(context).textTheme.headlineLarge ?? const TextStyle();
    if (style != null) s = s.merge(style); if (color != null) s = s.copyWith(color: color);
    return Text(data, style: s, textAlign: textAlign, maxLines: maxLines, overflow: overflow ?? (maxLines != null ? TextOverflow.ellipsis : null));
  }
}

class TextHeadlineMedium extends StatelessWidget {
  const TextHeadlineMedium(this.data, {super.key, this.style, this.textAlign, this.maxLines, this.overflow, this.color});
  final String data; final TextStyle? style; final TextAlign? textAlign; final int? maxLines; final TextOverflow? overflow; final Color? color;
  @override Widget build(BuildContext context) {
    var s = Theme.of(context).textTheme.headlineMedium ?? const TextStyle();
    if (style != null) s = s.merge(style); if (color != null) s = s.copyWith(color: color);
    return Text(data, style: s, textAlign: textAlign, maxLines: maxLines, overflow: overflow ?? (maxLines != null ? TextOverflow.ellipsis : null));
  }
}

class TextHeadlineSmall extends StatelessWidget {
  const TextHeadlineSmall(this.data, {super.key, this.style, this.textAlign, this.maxLines, this.overflow, this.color});
  final String data; final TextStyle? style; final TextAlign? textAlign; final int? maxLines; final TextOverflow? overflow; final Color? color;
  @override Widget build(BuildContext context) {
    var s = Theme.of(context).textTheme.headlineSmall ?? const TextStyle();
    if (style != null) s = s.merge(style); if (color != null) s = s.copyWith(color: color);
    return Text(data, style: s, textAlign: textAlign, maxLines: maxLines, overflow: overflow ?? (maxLines != null ? TextOverflow.ellipsis : null));
  }
}

class TextTitleLarge extends StatelessWidget {
  const TextTitleLarge(this.data, {super.key, this.style, this.textAlign, this.maxLines, this.overflow, this.color});
  final String data; final TextStyle? style; final TextAlign? textAlign; final int? maxLines; final TextOverflow? overflow; final Color? color;
  @override Widget build(BuildContext context) {
    var s = Theme.of(context).textTheme.titleLarge ?? const TextStyle();
    if (style != null) s = s.merge(style); if (color != null) s = s.copyWith(color: color);
    return Text(data, style: s, textAlign: textAlign, maxLines: maxLines, overflow: overflow ?? (maxLines != null ? TextOverflow.ellipsis : null));
  }
}

class TextTitleMedium extends StatelessWidget {
  const TextTitleMedium(this.data, {super.key, this.style, this.textAlign, this.maxLines, this.overflow, this.color});
  final String data; final TextStyle? style; final TextAlign? textAlign; final int? maxLines; final TextOverflow? overflow; final Color? color;
  @override Widget build(BuildContext context) {
    var s = Theme.of(context).textTheme.titleMedium ?? const TextStyle();
    if (style != null) s = s.merge(style); if (color != null) s = s.copyWith(color: color);
    return Text(data, style: s, textAlign: textAlign, maxLines: maxLines, overflow: overflow ?? (maxLines != null ? TextOverflow.ellipsis : null));
  }
}

class TextTitleSmall extends StatelessWidget {
  const TextTitleSmall(this.data, {super.key, this.style, this.textAlign, this.maxLines, this.overflow, this.color});
  final String data; final TextStyle? style; final TextAlign? textAlign; final int? maxLines; final TextOverflow? overflow; final Color? color;
  @override Widget build(BuildContext context) {
    var s = Theme.of(context).textTheme.titleSmall ?? const TextStyle();
    if (style != null) s = s.merge(style); if (color != null) s = s.copyWith(color: color);
    return Text(data, style: s, textAlign: textAlign, maxLines: maxLines, overflow: overflow ?? (maxLines != null ? TextOverflow.ellipsis : null));
  }
}

class TextBodyLarge extends StatelessWidget {
  const TextBodyLarge(this.data, {super.key, this.style, this.textAlign, this.maxLines, this.overflow, this.color});
  final String data; final TextStyle? style; final TextAlign? textAlign; final int? maxLines; final TextOverflow? overflow; final Color? color;
  @override Widget build(BuildContext context) {
    var s = Theme.of(context).textTheme.bodyLarge ?? const TextStyle();
    if (style != null) s = s.merge(style); if (color != null) s = s.copyWith(color: color);
    return Text(data, style: s, textAlign: textAlign, maxLines: maxLines, overflow: overflow ?? (maxLines != null ? TextOverflow.ellipsis : null));
  }
}

class TextBodyMedium extends StatelessWidget {
  const TextBodyMedium(this.data, {super.key, this.style, this.textAlign, this.maxLines, this.overflow, this.color});
  final String data; final TextStyle? style; final TextAlign? textAlign; final int? maxLines; final TextOverflow? overflow; final Color? color;
  @override Widget build(BuildContext context) {
    var s = Theme.of(context).textTheme.bodyMedium ?? const TextStyle();
    if (style != null) s = s.merge(style); if (color != null) s = s.copyWith(color: color);
    return Text(data, style: s, textAlign: textAlign, maxLines: maxLines, overflow: overflow ?? (maxLines != null ? TextOverflow.ellipsis : null));
  }
}

class TextBodySmall extends StatelessWidget {
  const TextBodySmall(this.data, {super.key, this.style, this.textAlign, this.maxLines, this.overflow, this.color});
  final String data; final TextStyle? style; final TextAlign? textAlign; final int? maxLines; final TextOverflow? overflow; final Color? color;
  @override Widget build(BuildContext context) {
    var s = Theme.of(context).textTheme.bodySmall ?? const TextStyle();
    if (style != null) s = s.merge(style); if (color != null) s = s.copyWith(color: color);
    return Text(data, style: s, textAlign: textAlign, maxLines: maxLines, overflow: overflow ?? (maxLines != null ? TextOverflow.ellipsis : null));
  }
}

class TextLabelLarge extends StatelessWidget {
  const TextLabelLarge(this.data, {super.key, this.style, this.textAlign, this.maxLines, this.overflow, this.color});
  final String data; final TextStyle? style; final TextAlign? textAlign; final int? maxLines; final TextOverflow? overflow; final Color? color;
  @override Widget build(BuildContext context) {
    var s = Theme.of(context).textTheme.labelLarge ?? const TextStyle();
    if (style != null) s = s.merge(style); if (color != null) s = s.copyWith(color: color);
    return Text(data, style: s, textAlign: textAlign, maxLines: maxLines, overflow: overflow ?? (maxLines != null ? TextOverflow.ellipsis : null));
  }
}

class TextLabelMedium extends StatelessWidget {
  const TextLabelMedium(this.data, {super.key, this.style, this.textAlign, this.maxLines, this.overflow, this.color});
  final String data; final TextStyle? style; final TextAlign? textAlign; final int? maxLines; final TextOverflow? overflow; final Color? color;
  @override Widget build(BuildContext context) {
    var s = Theme.of(context).textTheme.labelMedium ?? const TextStyle();
    if (style != null) s = s.merge(style); if (color != null) s = s.copyWith(color: color);
    return Text(data, style: s, textAlign: textAlign, maxLines: maxLines, overflow: overflow ?? (maxLines != null ? TextOverflow.ellipsis : null));
  }
}

class TextLabelSmall extends StatelessWidget {
  const TextLabelSmall(this.data, {super.key, this.style, this.textAlign, this.maxLines, this.overflow, this.color});
  final String data; final TextStyle? style; final TextAlign? textAlign; final int? maxLines; final TextOverflow? overflow; final Color? color;
  @override Widget build(BuildContext context) {
    var s = Theme.of(context).textTheme.labelSmall ?? const TextStyle();
    if (style != null) s = s.merge(style); if (color != null) s = s.copyWith(color: color);
    return Text(data, style: s, textAlign: textAlign, maxLines: maxLines, overflow: overflow ?? (maxLines != null ? TextOverflow.ellipsis : null));
  }
}
