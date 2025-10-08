import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:winclub/constants/assets.dart';
import 'package:winclub/constants/colors.dart';
import 'package:winclub/constants/dimens.dart';
import 'package:winclub/core/widgets/rounded_button_widget.dart';
import 'package:winclub/utils/locale/app_localization.dart';

class PopupConfirmWidget extends StatelessWidget {
  const PopupConfirmWidget({
    super.key,
    this.mod = 'warning',
    this.title,
    this.content,
    this.leftText,
    this.rightText,
    this.onClickLeftButton,
    this.confirmOnly = false,
    required this.onClickRightButton,
  });

  final bool confirmOnly;
  final String mod;
  final String? title;
  final String? content;
  final String? leftText;
  final String? rightText;
  final Function? onClickLeftButton;
  final Function onClickRightButton;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: EdgeInsets.all(25),
        margin: EdgeInsets.symmetric(horizontal: Dimens.horizontal_padding),
        decoration: BoxDecoration(
            color: AppConstantsColor.backgroundColor,
            border: Border.all(color: Colors.white, width: 1),
            borderRadius: BorderRadius.circular(16)),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          SvgPicture.asset(
              mod == 'warning'
                  ? Assets.ic_warning
                  : mod == 'faceid'
                      ? Assets.ic_faceid_green
                      : Assets.ic_success,
              height: 64,
              width: 64),
          SizedBox(height: 20),
          Text(title ?? '',
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(color: AppConstantsColor.mainColor)),
          Text(content ?? '',
              style: Theme.of(context).textTheme.labelMedium,
              textAlign: TextAlign.center),
          SizedBox(height: 20),
          Row(
            children: [
              Visibility(
                visible: confirmOnly == false,
                child: Expanded(
                  child: RoundedButtonWidget(
                    height: 48,
                    buttonText: leftText ??
                        AppLocalizations.of(context).translate('btn_cancel'),
                    buttonColor: AppConstantsColor.backgroundColor,
                    textColor: AppConstantsColor.mainColor,
                    shape: RoundedRectangleBorder(
                        side: BorderSide(
                            color: AppConstantsColor.mainColor, width: 1),
                        borderRadius: BorderRadius.circular(6.0)),
                    onPressed: () {
                      _onCancelPopup(context);
                    },
                  ),
                ),
              ),
              Visibility(
                  visible: confirmOnly == false, child: SizedBox(width: 20)),
              Expanded(
                child: RoundedButtonWidget(
                  height: 48,
                  buttonText: rightText ??
                      AppLocalizations.of(context).translate('btn_confirm'),
                  buttonColor: AppConstantsColor.mainColor,
                  textColor: Colors.black,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6)),
                  onPressed: () {
                    _onConfirmPopup(context);
                  },
                ),
              ),
            ],
          ),
        ]),
      ),
    );
  }

  _onCancelPopup(BuildContext context) {
    onClickLeftButton != null
        ? onClickLeftButton!()
        : Navigator.of(context).pop();
  }

  _onConfirmPopup(BuildContext context) {
    onClickRightButton();
  }
}
