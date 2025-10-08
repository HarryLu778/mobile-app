import 'package:flutter/material.dart';
import 'package:winclub/constants/datasetting.dart';

class CustomStepSlider extends StatefulWidget {
  @override
  _CustomStepSliderState createState() => _CustomStepSliderState();
  final String title;
  final TextStyle styleTitle;
  final Function onChangeValue;
  final Color colorMain;

  const CustomStepSlider(
      {super.key,
      required this.title,
      required this.onChangeValue,
      this.colorMain = Colors.deepOrange,
      this.styleTitle = const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.deepOrange,
      )});
}

class _CustomStepSliderState extends State<CustomStepSlider> {
  double _sliderIndex = 0;

  @override
  Widget build(BuildContext context) {
    final int selectedIndex = _sliderIndex.round();
    final selected = DataSetting.volPlayerVol[selectedIndex];

    return Material(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('${widget.title}: ${selected["label"]} Point',
              style: widget.styleTitle),
          const SizedBox(height: 5),
          Slider(
            padding: EdgeInsets.symmetric(horizontal: 16),
            secondaryActiveColor: widget.colorMain,
            thumbColor: widget.colorMain,
            activeColor: widget.colorMain,
            inactiveColor: Colors.grey,
            value: _sliderIndex,
            min: 0,
            max: (DataSetting.volPlayerVol.length - 1).toDouble(),
            divisions: DataSetting.volPlayerVol.length - 1,
            label: DataSetting.volPlayerVol[_sliderIndex.round()]['label'],
            onChanged: (value) {
              widget.onChangeValue(
                  DataSetting.volPlayerVol[value.round()]['total'] as double);
              setState(() {
                _sliderIndex = value;
              });
            },
          ),
        ],
      ),
    );
  }
}
