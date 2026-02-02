import 'package:d_chart/d_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tye/bloc/date_wise_bloc/date_wise_bloc.dart';
import 'package:tye/bloc/flitered_transaction_bloc/flitered_transaction_bloc.dart';
import 'package:tye/presentation/ai_summary_page/ai_summary_page.dart';
import 'package:tye/presentation/expense_creation/add_expense.dart';
import '../../model/flitered_transaction_model/flitered_transaction_success_model.dart';
import '../../utils.dart';
import '../planner/planner_page.dart';

class HomePage extends StatefulWidget {
  final String mobNum;

  const HomePage({super.key, required this.mobNum});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? dateType;
  final String _thisWeek= "THIS_WEEK";
  final String _today= "TODAY";
  final String _thisMonth= "THIS_MONTH";
  final String _thisMonthFilter= "THMN";
  final String _thisWeekFilter= "THWK";

  List<String> dateCalculator(int dys) {
    List<String> ld = [];
    var td = DateTime.now();
    var wb = DateTime.now().subtract(Duration(days: dys));
    ld.add(wb.toString().substring(0, 10));
    ld.add(td.toString().substring(0, 10));

    return ld;
  }

  @override
  void initState() {
    super.initState();
    //dateCalculator(7);
    dateType = _thisWeek;
    context.read<FilterTransactionBloc>().add(
      FilterFetchTransaction(
        widget.mobNum,
        dateCalculator(7)[0].trim(),
        dateCalculator(7)[1].trim(),
      ),
    );
    //context.read<ExpenseBloc>().add(ExpenseFetchEvent(widget.mobNum));
    context.read<DateWiseBloc>().add(FetchDateWiseEvent(widget.mobNum));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: buildAppBar(context),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          chartViewBuilder(),
          SizedBox(height: 20),
          dateWiseRowWidget(context),
          /* BlocBuilder<ExpenseBloc, ExpenseState>(
            builder: (BuildContext context, ExpenseState state) {
              List<ExpenseSuccessModel>? data;

              if (state is ExpenseLoaderState) {
                return const Expanded(
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              if (state is ExpenseSuccessState) {
                data = state.expenseSuccess.expenseSuccessModel;
              }

              if (data?.isEmpty == true) {
                return const Expanded(
                  child: Center(child: Text("No expenses found")),
                );
              }
              return Expanded(
                child: ListView.builder(
                  itemCount: data?.length,
                  itemBuilder: (BuildContext context, int index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 3,
                      ),
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => AddExpense(
                                type: "UPDATE",
                                userid: data![index].id.toString(),
                                mobNUm: widget.mobNum,
                              ),
                            ),
                          ).then((_) {
                            context.read<ExpenseBloc>().add(
                              ExpenseFetchEvent(widget.mobNum),
                            );
                            context.read<DateWiseBloc>().add(
                              FetchDateWiseEvent(widget.mobNum),
                            );
                          });
                        },
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade100),
                            borderRadius: BorderRadius.circular(5),
                            color: Colors.white,
                            // border: BorderSide.none
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.bookmark_add_sharp,
                                  color: Colors.grey,
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        data?[index].description.toString() ??
                                            "",
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),

                                      Text(
                                        data?[index].date.toString() ?? "",
                                        style: TextStyle(fontSize: 11),
                                      ),
                                      BlocBuilder<DateWiseBloc, DateWiseState>(
                                        builder: (BuildContext context, DateWiseState state) {
                                          List<String> dts = [];
                                          if (state is DateWiseSuccessState) {
                                            for (var x
                                                in state
                                                    .dateWiseTransactionSuccess
                                                    .dateWiseTransactionSuccessModel) {
                                              var day = x.date.day.toString();
                                              var month = x.date.month
                                                  .toString();
                                              var year = x.date.year.toString();
                                              if (month.length == 1) {
                                                month = "0$month";
                                              }
                                              if (day.length == 1) {
                                                day = "0$day";
                                              }
                                              dts.add("$year-$month-$day");
                                            }
                                            for (var d in dts) {
                                              if (data![index].date == d &&
                                                  index < data.length - 1 &&
                                                  data[index].date !=
                                                      data[index + 1].date) {
                                                return Container(
                                                  width: double.infinity,
                                                  decoration: BoxDecoration(
                                                    border: Border.all(
                                                      color: Colors.grey,
                                                    ),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: Colors.black12,
                                                        blurRadius: 8,
                                                        spreadRadius: 2,
                                                        offset: Offset(1, 0),
                                                      ),
                                                    ],
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          5,
                                                        ),
                                                    color: Colors.red.shade200,
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.symmetric(
                                                          horizontal: 5,
                                                          vertical: 3,
                                                        ),
                                                    child: Text(
                                                      "Expense : ${state.dateWiseTransactionSuccess.dateWiseTransactionSuccessModel[dts.indexOf(d)].totalAmount}",
                                                      style: TextStyle(
                                                        color: Colors.white,
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              }
                                            }

                                            if (index == data!.length - 1) {
                                              return Container(
                                                width: double.infinity,
                                                decoration: BoxDecoration(
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: Colors.black12,
                                                      blurRadius: 8,
                                                      spreadRadius: 2,
                                                      offset: Offset(1, 0),
                                                    ),
                                                  ],
                                                  borderRadius:
                                                      BorderRadius.circular(5),
                                                  color: Colors.red.shade200,
                                                ),
                                                child: Padding(
                                                  padding: const EdgeInsets.all(
                                                    8.0,
                                                  ),
                                                  child: Text(
                                                    "Expense : ${state.dateWiseTransactionSuccess.dateWiseTransactionSuccessModel.last.totalAmount}",
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }
                                          }
                                          return SizedBox();
                                        },
                                      ),
                                    ],
                                  ),
                                ),

                                Spacer(flex: 1),
                                Container(
                                  padding: EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5),
                                    color: Colors.blue.shade50,
                                  ),
                                  child: Text(
                                    "₹ ${data?[index].amount.toString() ?? ""}",
                                    style: TextStyle(
                                      color: Colors.blue,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),*/
          expenseListBlocBuilder(),
        ],
      ),
      floatingActionButton: expenseAddButton(context),
    );
  }

  FloatingActionButton expenseAddButton(BuildContext context) {
    return FloatingActionButton(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                AddExpense(type: '', userid: '', mobNUm: widget.mobNum),
          ),
        ).then((_) {
          context.read<FilterTransactionBloc>().add(
            FilterFetchTransaction(widget.mobNum, dateCalculator(7)[0], dateCalculator(7)[1],),);
          //context.read<ExpenseBloc>().add(ExpenseFetchEvent(widget.mobNum),);
          context.read<DateWiseBloc>().add(FetchDateWiseEvent(widget.mobNum));
        });
      },
      backgroundColor: Colors.indigo.shade300,
      child: Icon(Icons.add, color: Colors.white),
    );
  }

  BlocBuilder<FilterTransactionBloc, FilteredTransactionState> expenseListBlocBuilder() {
    return BlocBuilder<FilterTransactionBloc, FilteredTransactionState>(
          builder: (BuildContext context, FilteredTransactionState state) {
            List<TransactionItem>? data;

            if (state is FilteredTransactionLoaderState) {
              return const Expanded(
                child: Center(child: CircularProgressIndicator()),
              );
            }
            if (state is FilteredTransactionSuccessState &&
                state
                    .filteredTransactionSuccess
                    .filteredTransactionSuccess
                    .items
                    .isNotEmpty) {
              data = state
                  .filteredTransactionSuccess
                  .filteredTransactionSuccess
                  .items;
            }else if(state is FilteredTransactionFailState){
              return const Expanded(
                child: Center(child: Text(EmptyExpData)),
              );
            }

            if (data?.isEmpty == true) {
              return const Expanded(
                child: Center(child: const Text(EmptyExpData)),
              );
            }
            return Expanded(
              child: ListView.builder(
                itemCount: data?.length,
                itemBuilder: (BuildContext context, int index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AddExpense(
                              type: "UPDATE",
                              userid: data![index].id.toString(),
                              mobNUm: widget.mobNum,
                            ),
                          ),
                        ).then((_) {
                          context.read<FilterTransactionBloc>().add(
                            FilterFetchTransaction(widget.mobNum, dateCalculator(7)[0], dateCalculator(7)[1],),);
                          //context.read<ExpenseBloc>().add(ExpenseFetchEvent(widget.mobNum),);
                          context.read<DateWiseBloc>().add(FetchDateWiseEvent(widget.mobNum),
                          );
                        });
                      },
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.indigo.shade100),
                          borderRadius: BorderRadius.circular(10),
                          color: Colors.indigo.shade50,
                          // border: BorderSide.none
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.bookmark_add_sharp,
                                color: Colors.indigo.shade300,
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      data?[index].description.toString() ??
                                          "",
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),

                                    Text(
                                      data?[index].date.toString().substring(
                                            0,
                                            11,
                                          ) ??
                                          "",
                                      style: TextStyle(fontSize: 11),
                                    ),
                                    BlocBuilder<DateWiseBloc, DateWiseState>(
                                      builder: (BuildContext context, DateWiseState state) {
                                        List<String> dts = [];
                                        if (state is DateWiseSuccessState) {
                                          for (var x
                                              in state
                                                  .dateWiseTransactionSuccess
                                                  .dateWiseTransactionSuccessModel) {
                                            var day = x.date.day.toString();
                                            var month = x.date.month.toString();
                                            var year = x.date.year.toString();
                                            if (month.length == 1) {
                                              month = "0$month";
                                            }
                                            if (day.length == 1) {
                                              day = "0$day";
                                            }
                                            dts.add("$year-$month-$day");
                                           // print("dts : $dts");
                                          }
                                          for (var d in dts) {
                                            if (data![index].date
                                                        .toString()
                                                        .substring(0, 11).trim() ==
                                                    d &&
                                                index < data.length - 1 &&
                                                data[index].date
                                                        .toString()
                                                        .substring(0, 11).trim() !=
                                                    data[index + 1].date
                                                        .toString()
                                                        .substring(0, 11).trim()) {
                                              return Container(
                                                width: double.infinity,
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                    color: Colors.grey,
                                                  ),
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: Colors.black12,
                                                      blurRadius: 8,
                                                      spreadRadius: 2,
                                                      offset: Offset(1, 0),
                                                    ),
                                                  ],
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        5,
                                                      ),
                                                  color: Colors.red.shade400,
                                                ),
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 5,
                                                        vertical: 3,
                                                      ),
                                                  child: Text(
                                                    "Expense : ${state.dateWiseTransactionSuccess.dateWiseTransactionSuccessModel[dts.indexOf(d)].totalAmount}",
                                                    style: TextStyle(
                                                      fontSize: 10,
                                                      color: Colors.white,fontWeight: FontWeight.w700
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }
                                          }

                                          if (index == data!.length - 1) {
                                            return Container(
                                              width: double.infinity,
                                              decoration: BoxDecoration(
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.black12,
                                                    blurRadius: 8,
                                                    spreadRadius: 2,
                                                    offset: Offset(1, 0),
                                                  ),
                                                ],
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                color: Colors.red.shade400,
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.all(
                                                  8.0,
                                                ),
                                                child: Text(
                                                  "Expense : ${state.dateWiseTransactionSuccess.dateWiseTransactionSuccessModel[0].totalAmount}",
                                                  style: TextStyle(
                                                    fontSize: 10,
                                                    color: Colors.white,fontWeight: FontWeight.w700
                                                  ),
                                                ),
                                              ),
                                            );
                                          }
                                        }
                                        return SizedBox();
                                      },
                                    ),
                                  ],
                                ),
                              ),

                              Spacer(flex: 1),
                              Container(
                                padding: EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  color: Colors.indigo.shade100,
                                ),
                                child: Text(
                                  "₹ ${data?[index].amount.toString() ?? ""}",
                                  style: TextStyle(
                                    color: Colors.indigo,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            );
          },
        );
  }

  Row dateWiseRowWidget(BuildContext context) {
    return Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            InkWell(
              onTap: () {
                setState(() {
                  dateType = _today;
                });
                context.read<FilterTransactionBloc>().add(
                  FilterFetchTransaction(
                    widget.mobNum,
                    DateTime.now().toString().substring(0, 11).toString().trim(),
                    DateTime.now().toString().substring(0, 11).toString().trim(),
                  ),
                );
              },
              child: CircleAvatar(
                backgroundColor: dateType == _today?Colors.grey:Colors.grey.shade300,
                radius: 25,
                child:  Text(_today, style: TextStyle(fontSize: 12,
                    color: dateType == _today?Colors.white:Colors.grey,fontWeight: FontWeight.w600)),
              ),
            ),
            InkWell(
              onTap: () {
                setState(() {
                  dateType = _thisWeek;
                });
                context.read<FilterTransactionBloc>().add(
                  FilterFetchTransaction(
                    widget.mobNum,
                    dateCalculator(7)[0],
                    dateCalculator(7)[1],
                  ),
                );
              },
              child: CircleAvatar(
                backgroundColor: dateType == _thisWeek?Colors.grey:Colors.grey.shade300,
                radius: 25,
                child: Text(_thisWeekFilter, style: TextStyle(fontSize: 12, color: dateType == _thisWeek?Colors.white:Colors.grey,)),
              ),
            ),
            InkWell(
              onTap: () {
                setState(() {
                  dateType = _thisMonth;
                });
                context.read<FilterTransactionBloc>().add(
                  FilterFetchTransaction(
                    widget.mobNum,
                    dateCalculator(30)[0],
                    dateCalculator(30)[1],
                  ),
                );
              },

              child: CircleAvatar(
                backgroundColor: dateType == _thisMonth?Colors.grey:Colors.grey.shade300,
                radius: 25,
                child: Text(_thisMonthFilter, style: TextStyle(fontSize: 12,color: dateType == _thisMonth?Colors.white:Colors.grey)),
              ),
            ),
          ],
        );
  }

  BlocBuilder<DateWiseBloc, DateWiseState> chartViewBuilder() {
    return BlocBuilder<DateWiseBloc, DateWiseState>(
          builder: (BuildContext context, DateWiseState state) {
            List<String> dtsUpdated = [];
            List<double> amtUpdated = [];

            if (state is DateWiseLoaderState) {
              return Center(child: CircularProgressIndicator());
            }
            if (state is DateWiseSuccessState) {
              var data = state
                  .dateWiseTransactionSuccess
                  .dateWiseTransactionSuccessModel;
              for (var x in data) {
                var day = x.date.day.toString();
                var month = x.date.month.toString();
                var year = x.date.year.toString().replaceRange(0, 2, "");
                if (month.length == 1) {
                  month = "0$month";
                }
                if (day.length == 1) {
                  day = "0$day";
                }
                // dtsUpdated.add("$year\n$month-$day");
                dtsUpdated.add("$year/$month/$day");
                amtUpdated.add(x.totalAmount);
              }
            } else if (state is DateWiseFailState) {
              dtsUpdated = [];
              amtUpdated = [];
            }

            return dtsUpdated.isNotEmpty
                ? Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 22),
                      child: SizedBox(
                          height: 250,
                          child: SizedBox(
                            width:
                                dtsUpdated.length * 65.0, // 👈 bar width control
                            child: DChartBarO(
                              measureAxis: MeasureAxis(),
                              allowSliding: true,
                              animate: true,
                              groupList: [
                                 OrdinalGroup(
                                  color: Colors.indigo.shade300,
                                  id: 'Sales',
                                  data: List.generate(dtsUpdated.length, (i) {
                                    return OrdinalData(
                                      domain: dtsUpdated[i],
                                      measure: amtUpdated[i],
                                    );
                                  }),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ),
                  ),
                )
                : const SizedBox(
                    child: Center(
                      child: const Text(
                        "Please wait.....",
                        style: TextStyle(color: Colors.grey, fontSize: 20),
                      ),
                    ),
                  );
          },
        );
  }

  AppBar buildAppBar(BuildContext context) {
    return AppBar(
      actions: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: InkWell(
            onTap: () {
              showExitDialog(context);
            },
            child: Icon(Icons.logout_outlined, color: Colors.white),
          ),
        ),
      ],
      leading: InkWell(
        onTap: () {
          //dateCalculator(7)[0],
          //         dateCalculator(7)[1],
          String fdate =   dateType == _today
              ? DateTime.now().toString().substring(0, 11).toString().trim()
              : dateType == _thisWeek
              ? dateCalculator(7)[0].toString().trim()
              : dateType == _thisMonth
              ? dateCalculator(30)[0].toString():"";
          String tdate =   dateType == _today
              ? DateTime.now().toString().substring(0, 11).toString().trim()
              : dateType == _thisWeek
              ? dateCalculator(7)[1].toString().trim()
              : dateType == _thisMonth
              ? dateCalculator(30)[1].toString().trim():"";
          Navigator.push(context, MaterialPageRoute(builder: (context)=> PlannerPage()));
          // Navigator.push(
          //   context,
          //   MaterialPageRoute(
          //     builder: (context) => AiSummaryPage(
          //       mobNum: widget.mobNum,
          //       fDate:fdate
          //
          //       ,
          //       tDate:tdate,
          //     ),
          //   ),
          // );
        },
        child:
        Padding(
          padding: const EdgeInsets.all(6.0),
          child: CircleAvatar(
              backgroundColor: Colors.indigo.shade300,
              child:  Icon(Icons.support_agent, color: Colors.white
            ,)
                   ),
        ),
      ),
      //automaticallyImplyLeading: false,
      centerTitle: true,
      title: Center(
        child: const Text(
          textAlign: TextAlign.center,
          "EXPENSES",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
      ),
      backgroundColor: Colors.blue.shade300,
    );
  }
}
