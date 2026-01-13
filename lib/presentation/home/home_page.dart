import 'package:d_chart/commons/data_model/data_model.dart';
import 'package:d_chart/ordinal/bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tye/bloc/date_wise_bloc/date_wise_bloc.dart';
import 'package:tye/bloc/expense_bloc/expense_bloc.dart';
import 'package:tye/model/expense_response/expense_model_success.dart';
import 'package:tye/presentation/expense_creation/add_expense.dart';

import '../../utils.dart';

class HomePage extends StatefulWidget {
  final String mobNum;
  const HomePage({super.key, required this.mobNum});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();

    context.read<ExpenseBloc>().add(ExpenseFetchEvent(widget.mobNum));
    context.read<DateWiseBloc>().add(FetchDateWiseEvent(widget.mobNum));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: InkWell(
              onTap: () {
                showExitDialog(context);
              },
              child: Icon(Icons.logout_outlined),
            ),
          ),
        ],
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Center(
          child: Text(
            textAlign: TextAlign.center,
            "EXPENSES",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w700,
              fontSize: 20,
            ),
          ),
        ),
        backgroundColor: Colors.black12,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BlocBuilder<DateWiseBloc, DateWiseState>(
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
                  ? SizedBox(
                      height: 250,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: SizedBox(
                          width:
                              dtsUpdated.length * 60.0, // 👈 bar width control
                          child: DChartBarO(
                            groupList: [
                              OrdinalGroup(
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
                    )
                  : SizedBox(
                      child: Center(
                        child: Text(
                          "Please wait.....",
                          style: TextStyle(color: Colors.grey, fontSize: 20),
                        ),
                      ),
                    );
            },
          ),
          SizedBox(height: 20),
          BlocBuilder<ExpenseBloc, ExpenseState>(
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
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  AddExpense(type: '', userid: '', mobNUm: widget.mobNum),
            ),
          ).then((_) {
            context.read<DateWiseBloc>().add(FetchDateWiseEvent(widget.mobNum));
            context.read<ExpenseBloc>().add(ExpenseFetchEvent(widget.mobNum));
          });
        },
        backgroundColor: Colors.grey.shade300,
        child: Icon(Icons.add,color: Colors.black,),
      ),
    );
  }
}
