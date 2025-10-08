import 'package:flutter/material.dart';
import 'package:winclub/constants/datasetting.dart';
import 'package:winclub/core/widgets/custom_gradient_appbar.dart';
import 'package:winclub/core/widgets/rounded_button_widget.dart';
import 'package:winclub/core/widgets/selectable_button.dart';
import 'package:winclub/core/widgets/transaction_card.dart';
import 'package:winclub/core/widgets/user_info_card.dart';
import 'package:winclub/data/network/apis/auth_api.dart';
import 'package:winclub/di/service_locator.dart';
import 'package:winclub/domain/entity/transaction/program.dart';
import 'package:winclub/domain/entity/transaction/transaction.dart';
import 'package:winclub/screen/login/store/login_store.dart';
import 'package:winclub/utils/function/flushbar_helper.dart';
import 'package:winclub/utils/function/function_utils.dart';
import 'package:winclub/utils/function/team_helper.dart';

enum BetType {
  Player,
  Banker,
}

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AuthApi _authApi = getIt<AuthApi>();
  final UserStore _userStore = getIt<UserStore>();
  ProgramModelList? programList;
  ProgramModel? programCurr;
  TransactionModelList? transactions;

  List<String> groupCode = [];
  bool isProgramLoading = false;
  bool isTransactionLoading = false;
  bool isPostTransaction = false;

  double volBet = 0;
  double volAmounts = 0;
  String insuranceType = '';
  String selectedGroup = '';
  String cageCode = '';
  bool isBetVol = true;

  double playerRate = 0;
  double bankerRate = 0;

  @override
  void initState() {
    _initData(null);
    _refreshAccessToken();
    super.initState();
  }

  Future<void> _refreshAccessToken() async {
    cageCode = await TeamsHelper().refreshAccessToken(_userStore.authToken!);
    setState(() {});
  }

  Future<void> _onRefresh() {
    setState(() {
      isProgramLoading = true;
    });

    return Future.delayed(Duration(milliseconds: 200), () async {
      final result = await _authApi.getListPrograms(cageCode);
      if (result.data != null && result.data!.isNotEmpty) {
        List<String> groupCodes = getUniqueGroupCodes(result);
        ProgramModel firstProgarm = result.data!.first;
        String? targetGroupCode = firstProgarm.accountInfo?.groupCode;

        List<ProgramModel> groupPrograms = result.data!
            .where((p) => p.accountInfo?.groupCode == targetGroupCode)
            .toList();

        setState(() {
          programList = ProgramModelList(data: groupPrograms);
          isProgramLoading = false;
          groupCode = groupCodes;
          selectedGroup = targetGroupCode ?? '';

          if (programCurr == null) {
            _onChangeProgram(result.data!.first);
          }
        });
      }
    });
  }

  _initData(String? group) async {
    setState(() {
      isProgramLoading = true;
    });

    await Future.delayed(Duration(milliseconds: 500));
    final result = await _authApi.getListPrograms(cageCode);
    if (result.data != null && result.data!.isNotEmpty) {
      List<String> groupCodes = getUniqueGroupCodes(result);
      ProgramModel firstProgarm = result.data!.first;
      String? targetGroupCode = group ?? firstProgarm.accountInfo?.groupCode;

      List<ProgramModel> groupPrograms = result.data!
          .where((p) => p.accountInfo?.groupCode == targetGroupCode)
          .toList();

      ProgramModelList programFilter = ProgramModelList(data: groupPrograms);
      setState(() {
        programList = programFilter;
        isProgramLoading = false;
        groupCode = groupCodes;
        selectedGroup = targetGroupCode ?? '';

        _onChangeProgram(programFilter.data!.first);
      });
    }
  }

  _onChangeProgram(ProgramModel program) async {
    setState(() {
      programCurr = program;
      isTransactionLoading = true;
    });

    if (program.id != null) {
      await Future.delayed(Duration(milliseconds: 500));
      _getListTransaction(program.id!);
    }
  }

  _getListTransaction(String programId) async {
    TransactionModelList result = await _authApi.getListTransactions(programId);
    if (result.data != null && result.data!.isNotEmpty) {
      setState(() {
        transactions = result;
        isTransactionLoading = false;
      });
    } else {
      setState(() {
        transactions = TransactionModelList(data: []);
        isTransactionLoading = false;
      });
    }
  }

  _handlePickInsuranceType(String type) {
    _resetStatusBet();
    setState(() {
      insuranceType = type;
    });

    _buildFilterDialog();
  }

  _onAddCapital() async {
    if (programCurr?.id == null) return;
    CapitalParam params = CapitalParam(
      capitalAmount: 1000000,
      programId: programCurr!.id!,
    );

    await _authApi.postAddTIAddCapital(params);
    _showSuccessMessage('Add Capital Amount 1000000 Successfully');
    _initData(selectedGroup);
  }

  List<String> getUniqueGroupCodes(ProgramModelList programList) {
    final allCodes = programList.data
        ?.map((e) => e.accountInfo?.groupCode)
        .whereType<String>()
        .toSet()
        .toList();

    return allCodes ?? [];
  }

  _fetchListPrograms() async {
    final result = await _authApi.getListPrograms(cageCode);
    if (result.data != null) {
      List<ProgramModel> groupPrograms = result.data!
          .where((p) => p.accountInfo?.groupCode == selectedGroup)
          .toList();

      ProgramModelList programFilter = ProgramModelList(data: groupPrograms);

      var program =
          programFilter.data?.firstWhere((x) => x.id == programCurr?.id);
      setState(() {
        programList = programFilter;
        programCurr = program;
        isProgramLoading = false;
      });
    }
  }

  _onAddTITransaction(bool isWin) async {
    if (insuranceType == '' ||
        volBet == 0 ||
        volAmounts == 0 ||
        programCurr == null ||
        programCurr?.id == null) return;

    double wl = (programCurr?.winLoss ?? 0);
    double captureBalance =
        isWin ? (wl + volAmounts) : (wl - (volAmounts * volBet));

    TITransactionParam params = TITransactionParam(
        insuranceAmount: volAmounts,
        rate: volBet,
        gameNumber: "1",
        type: insuranceType,
        programId: programCurr!.id!,
        isWin: isWin,
        playerValue: playerRate,
        bankerValue: bankerRate,
        captureBalance: captureBalance);
    await _authApi.postAddTITransactions(params);

    setState(() {
      insuranceType = '';
      volBet = 0;
      volAmounts = 0;
      playerRate = 0;
      bankerRate = 0;
      isBetVol = true;
      isTransactionLoading = true;
    });

    _fetchListPrograms();
    _getListTransaction(programCurr!.id!);
  }

  _onChangeGroup(String group) async {
    _initData(group);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomGradientAppBar(
          onAddPressed: _onChangeGroup,
          selectedGroup: selectedGroup,
          label: programCurr?.accountInfo?.preferredName,
          groupcodes: groupCode),
      backgroundColor: Colors.white,
      body: RefreshIndicator(
        color: Colors.orange,
        backgroundColor: Colors.white,
        onRefresh: _onRefresh,
        child: Container(
          padding: EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTabsPro(),
              UserInfoCard(
                proCode: programCurr?.name ?? 'Pro No',
                runningTotal: programCurr?.winLoss ?? 0,
                lastChange:
                    (transactions != null && transactions!.data!.isNotEmpty)
                        ? transactions!.data!.first.result ?? 0
                        : 0,
                cap: programCurr?.capital,
                onAddPressed: () {
                  _onAddCapital();
                },
              ),
              _buildInsurance(),
              const SizedBox(height: 3),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: Icon(Icons.timer_sharp, color: Colors.orange),
                  ),
                  Text("Transactions",
                      style:
                          TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                ],
              ),
              _buildTransactionTable(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabsPro() {
    return SizedBox(
      height: 45,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return programList?.data != null &&
                  programList!.data!.isNotEmpty &&
                  !isProgramLoading
              ? ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: programList?.data?.length,
                  itemBuilder: (context, index) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.only(right: 5),
                        child: SelectableButton(
                          label:
                              '${programList!.data![index].accountInfo?.name}-${programList!.data![index].cardNumber}',
                          isSelected:
                              programCurr?.id == programList!.data![index].id,
                          onTap: () {
                            _onChangeProgram(programList!.data![index]);
                          },
                        ),
                      ),
                    );
                  },
                )
              : Center(
                  child: Text("Program Loading!",
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge
                          ?.copyWith(color: Colors.orange, fontSize: 20)));
        },
      ),
    );
  }

  Widget _buildInsurance() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: InkWell(
            onTap: () {
              _handlePickInsuranceType(BetType.Player.name);
            },
            child: Container(
              decoration: BoxDecoration(
                  color: Colors.blueAccent,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.white)),
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.shield_outlined, color: Colors.white),
                      const SizedBox(width: 5),
                      Text("Insurance",
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge
                              ?.copyWith(color: Colors.white, fontSize: 20)),
                      const SizedBox(width: 15),
                    ],
                  ),
                  Text(
                      '${insuranceType == BetType.Player.name ? FunctionUtils().formatNumber(volAmounts) : 0}',
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge
                          ?.copyWith(color: Colors.white, fontSize: 22)),
                  Text(
                      '${insuranceType == BetType.Player.name ? FunctionUtils().formatNumber(volBet) : 0}',
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge
                          ?.copyWith(color: Colors.white, fontSize: 22))
                ],
              ),
            ),
          ),
        ),
        SizedBox(width: 5),
        Expanded(
          child: InkWell(
            onTap: () {
              _handlePickInsuranceType(BetType.Banker.name);
            },
            child: Container(
              decoration: BoxDecoration(
                  color: Colors.redAccent,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.white)),
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.shield_outlined, color: Colors.white),
                      const SizedBox(width: 5),
                      Text("Insurance",
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge
                              ?.copyWith(color: Colors.white, fontSize: 20)),
                      const SizedBox(width: 15),
                    ],
                  ),
                  Text(
                      '${insuranceType == BetType.Player.name ? 0 : FunctionUtils().formatNumber(volAmounts)}',
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge
                          ?.copyWith(color: Colors.white, fontSize: 22)),
                  Text(
                      '${insuranceType == BetType.Player.name ? 0 : FunctionUtils().formatNumber(volBet)}',
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge
                          ?.copyWith(color: Colors.white, fontSize: 22))
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTransactionTable() {
    return isTransactionLoading
        ? Center(
            child: Padding(
            padding: const EdgeInsets.only(top: 10),
            child: LinearProgressIndicator(
              color: Colors.orange,
              backgroundColor: Colors.orange.shade100,
            ),
          ))
        : transactions?.data != null && transactions!.data!.isNotEmpty
            ? Expanded(
                child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: transactions!.data!.length,
                    itemBuilder: (context, index) {
                      return TransactionCard(
                          transaction: transactions!.data![index],
                          onDetailsPressed: () {});
                    }),
              )
            : Center(
                child: Padding(
                padding: const EdgeInsets.only(top: 25),
                child: Text("No transactions yet!",
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(color: Colors.orange, fontSize: 20)),
              ));
  }

  _resetStatusBet() {
    setState(() {
      volBet = 0;
      volAmounts = 0;
      playerRate = 0;
      bankerRate = 0;
    });
  }

  _onBetVol(double value) {
    setState(() {
      volBet = value;
    });
  }

  _onBetAmount(double value) {
    setState(() {
      volAmounts += value;
    });
  }

  _buildFilterDialog() {
    showGeneralDialog(
      barrierLabel: "showFilterDialog",
      barrierDismissible: true,
      barrierColor: Colors.black.withOpacity(0.2),
      transitionDuration: const Duration(milliseconds: 200),
      context: context,
      pageBuilder: (context, _, __) {
        return Builder(builder: (context) {
          return Dismissible(
            key: Key("key"),
            direction: DismissDirection.down,
            onDismissed: (_) {
              setState(() {
                volAmounts = 0;
                volBet = 0;
                isBetVol = true;
                playerRate = 0;
                bankerRate = 0;
              });
              Navigator.of(context).pop();
            },
            child: Align(
                alignment: Alignment.bottomCenter,
                child: _buildDialogContent()),
          );
        });
      },
      transitionBuilder: (_, animation1, __, child) {
        return SlideTransition(
          position: Tween(
            begin: const Offset(0, 1),
            end: const Offset(0, 0),
          ).animate(animation1),
          child: child,
        );
      },
    );
  }

  Widget _buildDialogContent() {
    return StatefulBuilder(
      builder: (context, changeState) {
        return Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                width: 50,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(100),
                ),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.fromLTRB(15, 0, 15, 30),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(24)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, -4),
                    )
                  ],
                ),
                child: Column(children: [
                  Align(
                      alignment: Alignment.topRight,
                      child: IconButton(
                          onPressed: () {
                            _resetStatusBet();
                            changeState(() {
                              isBetVol = true;
                            });
                            Navigator.of(context).pop();
                          },
                          padding: EdgeInsets.zero,
                          icon: Icon(Icons.close, color: Colors.black))),
                  isBetVol
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                              Padding(
                                padding:
                                    const EdgeInsets.only(bottom: 5, left: 10),
                                child: Text("Player",
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.blueAccent)),
                              ),
                              GridView.count(
                                crossAxisCount: 10,
                                crossAxisSpacing: 4,
                                padding: EdgeInsets.zero,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                children: DataSetting.volPlayerVol.map((value) {
                                  final String label = value['label'];
                                  final double total = value['total'];
                                  return GestureDetector(
                                    onTap: () {
                                      changeState(() {
                                        playerRate = total;
                                      });
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: playerRate == total
                                            ? Colors.blueAccent
                                            : Colors.grey.shade400,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      alignment: Alignment.center,
                                      child: Text(
                                        label,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleLarge
                                            ?.copyWith(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 18),
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                              const SizedBox(height: 5),
                              Padding(
                                padding:
                                    const EdgeInsets.only(bottom: 5, left: 10),
                                child: Text("Banker",
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.redAccent)),
                              ),
                              GridView.count(
                                crossAxisCount: 10,
                                crossAxisSpacing: 4,
                                padding: EdgeInsets.zero,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                children: DataSetting.volPlayerVol.map((value) {
                                  final String label = value['label'];
                                  final double total = value['total'];
                                  return GestureDetector(
                                    onTap: () {
                                      changeState(() {
                                        bankerRate = total;
                                      });
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: bankerRate == total
                                            ? Colors.redAccent
                                            : Colors.grey.shade400,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      alignment: Alignment.center,
                                      child: Text(
                                        label,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleLarge
                                            ?.copyWith(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 18),
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                              const SizedBox(height: 15),
                              GridView.count(
                                crossAxisCount: 5,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 10,
                                padding: EdgeInsets.zero,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                children: DataSetting.volBets.map((value) {
                                  final String label = value['label'];
                                  final double total = value['total'];
                                  return GestureDetector(
                                    onTap: () {
                                      _onBetVol(total);
                                      changeState(() {
                                        isBetVol = false;
                                      });
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFFFA726),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      alignment: Alignment.center,
                                      child: Text(
                                        label,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleLarge
                                            ?.copyWith(
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 18),
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ])
                      : GridView.count(
                          crossAxisCount: 5,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          children: DataSetting.betAmounts.map((item) {
                            final label = item['label'].toString();
                            final total = item['total'] ?? 0;
                            return GestureDetector(
                              onTap: () {
                                _onBetAmount(total);
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.blueAccent,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  label,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleLarge
                                      ?.copyWith(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                  const SizedBox(height: 30),
                  Row(children: [
                    Expanded(
                      child: RoundedButtonWidget(
                        buttonTextSize: 18,
                        height: 48,
                        buttonText: 'LOSS',
                        buttonColor: Colors.redAccent,
                        textColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(100)),
                        onPressed: () {
                          if (volBet == 0) {
                            _showErrorMessage('Please Pick Rate!');
                            return;
                          }
                          if (volAmounts == 0) {
                            _showErrorMessage('Please Add Amount Bet!');
                            return;
                          }
                          if (isBetVol) {
                            changeState(() {
                              isBetVol = false;
                            });
                          } else {
                            changeState(() {
                              isBetVol = true;
                            });
                            _onAddTITransaction(false);
                            _showSuccessMessage('Insurance Bet Loss!');
                            Navigator.of(context).pop();
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: RoundedButtonWidget(
                        buttonTextSize: 18,
                        height: 48,
                        buttonText: 'WIN',
                        buttonColor: Colors.blueAccent,
                        textColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(100)),
                        onPressed: () {
                          if (volBet == 0) {
                            _showErrorMessage('Please Pick Rate!');
                            return;
                          }
                          if (volAmounts == 0) {
                            _showErrorMessage('Please Add Amount Bet!');
                            return;
                          }
                          if (isBetVol) {
                            changeState(() {
                              isBetVol = false;
                            });
                          } else {
                            changeState(() {
                              isBetVol = true;
                            });
                            _onAddTITransaction(true);
                            _showSuccessMessage('Insurance Bet Win!');
                            Navigator.of(context).pop();
                          }
                        },
                      ),
                    ),
                  ]),
                ]),
              ),
            ],
          ),
        );
      },
    );
  }

  _showErrorMessage(String message) {
    if (message.isNotEmpty) {
      Future.delayed(Duration(milliseconds: 200), () {
        FlushbarConsHelper.createError(
          message: message,
        ).show(context);
      });
    }
    return SizedBox.shrink();
  }

  _showSuccessMessage(String message) {
    Future.delayed(Duration(milliseconds: 200), () {
      if (message.isNotEmpty) {
        FlushbarConsHelper.createSuccess(
          message: message,
          duration: Duration(seconds: 4),
        )..show(context);
      }
    });

    return SizedBox.shrink();
  }
}
