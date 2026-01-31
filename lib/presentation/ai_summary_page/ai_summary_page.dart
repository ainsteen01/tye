import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tye/bloc/analysis_bloc/analysis_bloc.dart';

class AiSummaryPage extends StatefulWidget {
  final String mobNum;
  final String fDate;
  final String tDate;
  const AiSummaryPage({super.key, required this.mobNum, required this.fDate, required this.tDate});

  @override
  State<AiSummaryPage> createState() => _AiSummaryPageState();
}

class _AiSummaryPageState extends State<AiSummaryPage> {
  @override
  void initState() {
    super.initState();
    context.read<AnalysisBloc>().add(
      AnalysisFetchEvent(widget.mobNum, widget.fDate, widget.tDate),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title:const  Text(
          "Spending Insights",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w700,
            fontSize: 25,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: BlocBuilder<AnalysisBloc, AnalysisState>(
          builder: (BuildContext context, AnalysisState state) {
            if (state is AnalysisLoaderState) {
              return Center(
                child: const SizedBox(
                  width: 200,
                  height: 200,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(),
                      Center(child: const Text("Spending report analysis is progress...",style: TextStyle(fontWeight: FontWeight.w700, fontSize: 17),))],
                  ),
                ),
              );
            }
            if (state is AnalysisSuccessState) {
              return SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                
                  children: [
                    Container(
                      padding: EdgeInsets.all(10),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black.withAlpha(50)),
                        color: Colors.blueGrey.shade50,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            offset: Offset(0, 2),
                            blurRadius: 8,
                            spreadRadius: 3,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Total Spend",
                            style: TextStyle(
                              color: Colors.blueGrey,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                
                          Text(
                            state
                                .analysisWorkingModel
                                .analysisModelSuccess
                                .expenseSummary
                                .totalAmount
                                .toString(),
                            style: TextStyle(
                              color: Colors.redAccent,
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            "${state.analysisWorkingModel.analysisModelSuccess.expenseSummary.transactionCount.toString()} transactions",
                          ),
                          Text(
                            "Average spend on ${state.analysisWorkingModel.analysisModelSuccess.expenseSummary.topCategory.toString()}",style: TextStyle(color: Colors.redAccent),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      width: double.infinity,
                    //  height: 150,
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white,
                        border: Border.all(color: Colors.black.withAlpha(50)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            offset: Offset(0, 2),
                            blurRadius: 8,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "AI Insight",
                            style: TextStyle(
                              color: Colors.blueGrey,
                              fontWeight: FontWeight.w700,
                              fontSize: 17,
                            ),
                          ),
                          Text(
                            state
                                .analysisWorkingModel
                                .analysisModelSuccess
                                .insights
                                .analysis,style: TextStyle(fontSize: 12, color: Colors.black, fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      width: double.infinity,
                     // height: 150,
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white,
                        border: Border.all(color: Colors.black.withAlpha(50)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            offset: Offset(0, 2),
                            blurRadius: 8,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Spending Behaviour",
                            style: TextStyle(
                              color: Colors.blueGrey,
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            state
                                .analysisWorkingModel
                                .analysisModelSuccess
                                .insights
                                .spendingPatterns,style: TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),
                    Container(
                      padding: EdgeInsets.all(10),
                      width: double.infinity,
                     // height: 150,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white,
                        border: Border.all(color: Colors.black.withAlpha(50)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            offset: Offset(0, 2),
                            blurRadius: 8,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const  Text(
                            "Recommendations",
                            style: TextStyle(
                              color: Colors.blueGrey,
                              fontWeight: FontWeight.w700,
                              fontSize: 17,
                            ),
                          ),
                          Text(
                            state
                                .analysisWorkingModel
                                .analysisModelSuccess
                                .insights
                                .savingsOpportunities
                                .toString(),style: TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
