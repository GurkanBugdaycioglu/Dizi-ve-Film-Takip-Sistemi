import 'package:mobile/common/screenutil/screenutil.dart';

extension SizeExtensions on num {
  num get w => ScreenUtil().setWidth(this).toDouble();

  num get h => ScreenUtil().setHeight(this).toDouble();

  num get sp => ScreenUtil().setSp(this).toDouble();
}
