import 'package:flutter/material.dart';
import 'package:my_money/view/screens/page_details/pages_buttombar/grafic_page/grafic_widgets_components/custom_alert.dart';
import 'package:my_money/view/screens/page_details/pages_buttombar/grafic_page/models/colun_data.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class MediaMonthWidget extends StatefulWidget {
  final List<ColunData> listDataColun;
  const MediaMonthWidget({super.key, required this.listDataColun});

  @override
  State<MediaMonthWidget> createState() => _MediaMonthWidgetState();
}

class Datacolun {
  String x;
  double y;
  Datacolun({
    required this.x,
    required this.y,
  });
}

class _MediaMonthWidgetState extends State<MediaMonthWidget> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return SizedBox(
      width: width * 0.98,
      height: height * 0.4,
      child: Column(
        children: [
          Text(
            'Media de Gastos Mensal',
            style: TextStyle(
                color: const Color(0xff5F5DA6),
                fontWeight: FontWeight.bold,
                fontSize: height * 0.03),
          ),
          SizedBox(
            width: width * 0.96,
            height: height * 0.35,
            child: widget.listDataColun.isEmpty
                ? const CustomAlert(
                    mensseger: 'Sem Dados Suficientes...',
                    icon: Icons.bar_chart)
                : SfCartesianChart(
                    margin: const EdgeInsets.all(2),
                    primaryXAxis: CategoryAxis(
                        title: AxisTitle(
                          text: "Meses",
                          textStyle: const TextStyle(
                              color: Color(0xff5F5DA6),
                              fontWeight: FontWeight.bold,
                              fontSize: 15),
                        ),
                        labelStyle: const TextStyle(
                          color: Color(0xff5F5DA6),
                        )),
                    primaryYAxis: NumericAxis(
                        title: AxisTitle(
                          text: "Valor em R\$",
                          textStyle: const TextStyle(
                              color: Color(0xff5F5DA6),
                              fontWeight: FontWeight.bold,
                              fontSize: 15),
                        ),
                        labelStyle: const TextStyle(color: Color(0xff5F5DA6))),
                    series: <CartesianSeries<ColunData, String>>[
                        ColumnSeries(
                          dataSource: widget.listDataColun,
                          xValueMapper: (ColunData data, _) => data.xmonth,
                          yValueMapper: (ColunData data, _) => data.yvalue,
                          dataLabelSettings: DataLabelSettings(
                              isVisible: true, color: Color(0xff5F5DA6)),
                        ),
                      ]),
          )
        ],
      ),
    );
  }
}
