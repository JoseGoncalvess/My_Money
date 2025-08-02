import 'package:flutter/material.dart';
import 'package:my_money/model/shared_preferences.dart';
import 'package:my_money/view/screens/home_page/home_controller.dart';
import '../../../../widgets/load_widget.dart';
import 'grafic_controller.dart';
import 'grafic_widgets_components/card_info_widget.dart';
import 'grafic_widgets_components/grafic_category_widget.dart';
import 'grafic_widgets_components/media_month_widget.dart';

class GraficButtompag extends StatefulWidget {
  const GraficButtompag({super.key});

  @override
  State<GraficButtompag> createState() => _GraficButtompagState();
}

class _GraficButtompagState extends State<GraficButtompag> {
  final GraficController _graficController = GraficController();
  final HomeController _homeController = HomeController();
  bool _isLoading = false;
  @override
  void initState() {
    super.initState();
    _homeController.addListener(() {
      setState(() {});
    });
    _homeController.getMoney(key: keyUserMoney);
    _graficController.listcategory.addListener(() {
      setState(() {});
    });
    _graficController.listgastomonth.addListener(() {
      setState(() {});
    });

    _graficController.despesas.addListener(() {
      setState(() {});
    });
    _graficController.saldo.addListener(() {
      setState(() {});
    });
    _graficController.state.addListener(() {
      setState(() {});
    });

    _homeController.getevetList(key: keyList).then((value) => {
          _graficController.getcategorylist(list: _homeController.value),
          _graficController.getdataColun(list: _homeController.value),
          _graficController.sumValue(
              eventos: _homeController.value,
              userSaldo: _homeController.userMoney.value!)
        });
    Future.delayed(const Duration(seconds: 1)).then((value) => setState(() {
          _isLoading = true;
        }));
  }

  void _onControllerChanged() {
    setState(() {});
  }

  @override
  void dispose() {
    _homeController.removeListener(_onControllerChanged);
    _homeController.userMoney.removeListener(_onControllerChanged);
    _graficController.listcategory.removeListener(_onControllerChanged);
    _graficController.listgastomonth.removeListener(_onControllerChanged);
    _graficController.despesas.removeListener(_onControllerChanged);
    _graficController.saldo.removeListener(_onControllerChanged);
    _graficController.state.removeListener(_onControllerChanged);

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xff4F4D8C),
        title: const Padding(
          padding: EdgeInsets.only(left: 30.0),
          child: Text('Analise dos Dados'),
        ),
      ),
      body: !_isLoading
          ? const LoadWidget(
              comunic: "Carregando dados..",
            )
          : Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              color: Colors.white,
              child: SingleChildScrollView(
                  child: Column(
                spacing: MediaQuery.of(context).size.height * 0.01,
                children: [
                  Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          CardInfoWidget(
                              state: _graficController.state.value,
                              icon: Icons.attach_money_rounded,
                              nameinfo: 'Saldo',
                              valueinfo: _graficController.saldo.value),
                          CardInfoWidget(
                            state: _graficController.state.value,
                            icon: Icons.arrow_downward_rounded,
                            nameinfo: 'Dividas',
                            valueinfo: _graficController.despesas.value,
                          )
                        ],
                      )),
                  GraficCategoryWidget(
                    listCategory: _graficController.listcategory.value,
                  ),
                  MediaMonthWidget(
                    listDataColun: _graficController.listgastomonth.value,
                  ),
                ],
              )),
            ),
    );
  }
}
