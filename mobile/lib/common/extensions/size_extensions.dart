import 'package:mobile/common/screenutil/screenutil.dart';

extension SizeExtensions on double {
  double get w => ScreenUtil().setWidth(this);

  double get h => ScreenUtil().setHeight(this);

  double get sp => ScreenUtil().setSp(this);
}
