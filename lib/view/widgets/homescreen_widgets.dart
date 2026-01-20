import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomText extends StatelessWidget{
  final String text;
  final double fontSize;
  final FontWeight fontWeight;
  Color? color;
  CustomText({super.key,required this.text,required this.fontSize,required this.fontWeight,this.color});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Text(
      text,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
      ),
    );
  }
}

class CustomContainer extends StatelessWidget{
  final String current;
  final String currentUnit;
  const CustomContainer({super.key,required this.current,required this.currentUnit});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    // TODO: implement build
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Text(current),
          // Text(currentUnit),
          SizedBox(height: 20,),
          CustomText(text: current, fontSize: 15, fontWeight: FontWeight.w400,color: isDark ? Colors.black : Colors.white,),
          Padding(
            padding: const EdgeInsets.only(left: 5.0),
            child: CustomText(text: currentUnit, fontSize: 23, fontWeight: FontWeight.bold,color: isDark ? Colors.black : Colors.white,),
          ),
        ],
      ),
    );
  }
}

class UpComingWeather extends StatelessWidget{
  final List tempData;
  final String tempUnit;
  final String? humidityUnit;
  final List times;
  final List relativeHumidity;
  UpComingWeather({super.key,required this.tempData,required this.tempUnit,required this.humidityUnit,required this.times,required this.relativeHumidity});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    // TODO: implement build
    return SizedBox(
      height: 150,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 12,
        itemBuilder: (context, index) {
          if(tempData.isEmpty){
            return Center(child: CircularProgressIndicator(),);
          }
          final temp = tempData[index];
          final humidity = relativeHumidity[index];
          final dateTime = DateTime.parse(times[index]);
          final time = '${dateTime.hour.toString().padLeft(2, '0')}:00';
          return Padding(
            padding: const EdgeInsets.all(13.0),
            child: Container(
              height: 250,
              width: 120,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: isDark ? Colors.white : Colors.black,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomText(text: time, fontSize: 24, fontWeight: FontWeight.bold,color: isDark ? Colors.black : Colors.white,),
                  Text('Temperature',style: TextStyle(color: isDark ? Colors.black : Colors.white,),),
                  Center(child: Text('$temp $tempUnit',style: TextStyle(color: isDark ? Colors.black : Colors.white,),),),
                  SizedBox(height: 5,),
                  Text('Humidity',style: TextStyle(color: isDark ? Colors.black : Colors.white,),),
                  Center(child: Text('$humidity $humidityUnit',style: TextStyle(color: isDark ? Colors.black : Colors.white,),),),
                  SizedBox(height: 5,),
                  // Center(child: Text('')),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}