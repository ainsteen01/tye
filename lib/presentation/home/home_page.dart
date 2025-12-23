import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tye/bloc/expense_bloc/expense_bloc.dart';
import 'package:tye/model/expense_response/expense_model_success.dart';
import 'package:tye/presentation/expense_creation/add_expense.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();

    context.read<ExpenseBloc>().add(ExpenseFetchEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Center(
          child: Text(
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
        children: [
          SizedBox(height: 20),
          BlocBuilder<ExpenseBloc, ExpenseState>(
            builder: (BuildContext context, ExpenseState state) {
              List<ExpenseSuccessModel>? data;
              if (state is ExpenseLoaderState) {
                return const Expanded(
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                );

              }
              if (state is ExpenseSuccessState) {
                data = state.expenseSuccess.expenseSuccessModel;
              }

              if(data?.isEmpty==true){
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
                        horizontal: 20,
                        vertical: 10,
                      ),
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => AddExpense(
                                type: "UPDATE",
                                userid: data![index].id.toString(),
                              ),
                            ),
                          ).then((_) {
                            context.read<ExpenseBloc>().add(
                              ExpenseFetchEvent(),
                            );
                          });
                        },
                        child: Container(
                          width: double.infinity,
                          height: 70,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                spreadRadius: 2,
                                blurRadius: 8,
                              ),
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.ac_unit_outlined,
                                  color: Colors.blueAccent,
                                ),
                                SizedBox(width: 10),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      data?[index].description.toString() ?? "",
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(data?[index].date.toString() ?? ""),
                                  ],
                                ),
                                Spacer(flex: 1),
                                Text(
                                  "₹ ${data?[index].amount.toString() ?? ""}",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 17,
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
        onPressed: () {
         // showProgressDialog(context);
          Navigator.push(context, MaterialPageRoute(builder: (context)=> AddExpense(type: '', userid: '',))).then((_){
            context.read<ExpenseBloc>().add(ExpenseFetchEvent());
          });
        },
        backgroundColor: Colors.green.shade50,
        child: Icon(Icons.add),
      ),
    );
  }
}
