class AnalysisModelSuccess {
  final bool success;
  final String analysis;
  final Insights insights;
  final String? error;
  final ExpenseSummary expenseSummary;

  const AnalysisModelSuccess({
    required this.success,
    required this.analysis,
    required this.insights,
    this.error,
    required this.expenseSummary,
  });

  factory AnalysisModelSuccess.fromJson(Map<String, dynamic> json) {
    return AnalysisModelSuccess(
      success: json['success'] as bool,
      analysis: json['analysis'] as String,
      insights: Insights.fromJson(json['insights']),
      error: json['error'] as String?,
      expenseSummary: ExpenseSummary.fromJson(json['expense_summary']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'analysis': analysis,
      'insights': insights.toJson(),
      'error': error,
      'expense_summary': expenseSummary.toJson(),
    };
  }
}

class Insights {
  final String analysis;
  final String spendingPatterns;
  final List<CategoryInsight> topCategories;
  final String unusualPatterns;
  final List<String> budgetingRecommendations;
  final List<String> savingsOpportunities;

  const Insights({
    required this.analysis,
    required this.spendingPatterns,
    required this.topCategories,
    required this.unusualPatterns,
    required this.budgetingRecommendations,
    required this.savingsOpportunities,
  });

  factory Insights.fromJson(Map<String, dynamic> json) {
    return Insights(
      analysis: json['analysis'] as String,
      spendingPatterns: json['spending_patterns'] as String,
      topCategories: (json['top_categories'] as List)
          .map((item) => CategoryInsight.fromJson(item))
          .toList(),
      unusualPatterns: json['unusual_patterns'] as String,
      budgetingRecommendations: (json['budgeting_recommendations'] as List)
          .map((item) => item as String)
          .toList(),
      savingsOpportunities: (json['savings_opportunities'] as List)
          .map((item) => item as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'analysis': analysis,
      'spending_patterns': spendingPatterns,
      'top_categories': topCategories.map((e) => e.toJson()).toList(),
      'unusual_patterns': unusualPatterns,
      'budgeting_recommendations': budgetingRecommendations,
      'savings_opportunities': savingsOpportunities,
    };
  }
}

class CategoryInsight {
  final String category;
  final double percentage;
  final String insight;

  const CategoryInsight({
    required this.category,
    required this.percentage,
    required this.insight,
  });

  factory CategoryInsight.fromJson(Map<String, dynamic> json) {
    return CategoryInsight(
      category: json['category'] as String,
      percentage: (json['percentage'] as num).toDouble(),
      insight: json['insight'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'category': category,
      'percentage': percentage,
      'insight': insight,
    };
  }
}

class ExpenseSummary {
  final String user;
  final String period;
  final double totalAmount;
  final int transactionCount;
  final String topCategory;

  const ExpenseSummary({
    required this.user,
    required this.period,
    required this.totalAmount,
    required this.transactionCount,
    required this.topCategory,
  });

  factory ExpenseSummary.fromJson(Map<String, dynamic> json) {
    return ExpenseSummary(
      user: json['user'] as String,
      period: json['period'] as String,
      totalAmount: (json['total_amount'] as num).toDouble(),
      transactionCount: json['transaction_count'] as int,
      topCategory: json['top_category'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user': user,
      'period': period,
      'total_amount': totalAmount,
      'transaction_count': transactionCount,
      'top_category': topCategory,
    };
  }
}