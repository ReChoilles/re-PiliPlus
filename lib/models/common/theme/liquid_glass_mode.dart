/// How much of prism_ui's glass the app draws, matching FlClash's three steps.
enum LiquidGlassMode {
  none('无', '不绘制玻璃，浮层保持实色填充'),
  standard('标准', '浮层用玻璃底色，折射与高光按标准强度'),
  ultra('极致', '浮层用完整玻璃，折射、色散与高光都按最高强度');

  const LiquidGlassMode(this.label, this.desc);

  final String label;
  final String desc;
}
