import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(const SmcApp());
}

class SmcApp extends StatelessWidget {
  const SmcApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SMC',
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1E88E5),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F7FB),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: Color(0xFF0F172A),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          alignLabelWithHint: true,
          labelStyle: const TextStyle(
            color: Color(0xFF334155),
            fontWeight: FontWeight.w600,
          ),
          hintStyle: const TextStyle(
            color: Color(0xFF94A3B8),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(18),
            borderSide: const BorderSide(
              color: Color(0xFF1E88E5),
              width: 1.5,
            ),
          ),
        ),
      ),
      home: const SoilCalculatorPage(),
    );
  }
}

class SoilController extends GetxController {
  // -----------------------------
  // الجزء الأول: حساب wc1 و wc2 و Wc
  // -----------------------------
  final TextEditingController w1Trial1Controller = TextEditingController();
  final TextEditingController w2Trial1Controller = TextEditingController();
  final TextEditingController w3Trial1Controller = TextEditingController();

  final TextEditingController w1Trial2Controller = TextEditingController();
  final TextEditingController w2Trial2Controller = TextEditingController();
  final TextEditingController w3Trial2Controller = TextEditingController();

  final RxnDouble wc1 = RxnDouble();
  final RxnDouble wc2 = RxnDouble();
  final RxnDouble wc = RxnDouble();

  // -----------------------------
  // الجزء الثاني: A إلى K
  // -----------------------------
  final TextEditingController aController = TextEditingController();
  final TextEditingController bController = TextEditingController();
  final TextEditingController cController = TextEditingController();
  final TextEditingController eController = TextEditingController();
  final TextEditingController gController = TextEditingController();
  final TextEditingController jController = TextEditingController();

  final RxnDouble d = RxnDouble();
  final RxnDouble f = RxnDouble();
  final RxnDouble h = RxnDouble();
  final RxnDouble i = RxnDouble();
  final RxnDouble k = RxnDouble();

  double? _parseNumber(String value) {
    return double.tryParse(value.trim());
  }

  // -----------------------------
  // الجزء الأول
  // -----------------------------
  void calculateWc1() {
    final w1 = _parseNumber(w1Trial1Controller.text);
    final w2 = _parseNumber(w2Trial1Controller.text);
    final w3 = _parseNumber(w3Trial1Controller.text);

    if (w1 == null || w2 == null || w3 == null) {
      _showMessage(
        title: 'خطأ',
        message: 'يرجى إدخال قيم صحيحة للتجربة الأولى',
      );
      return;
    }

    final denominator = (w2 - w3);

    if (denominator == 0) {
      _showMessage(
        title: 'خطأ',
        message: 'لا يمكن القسمة على صفر في حساب wc1',
      );
      return;
    }

    wc1.value = (w1 - w2) / denominator;
    _clearSecondSectionResults();
  }

  void calculateWc2() {
    final w1 = _parseNumber(w1Trial2Controller.text);
    final w2 = _parseNumber(w2Trial2Controller.text);
    final w3 = _parseNumber(w3Trial2Controller.text);

    if (w1 == null || w2 == null || w3 == null) {
      _showMessage(
        title: 'خطأ',
        message: 'يرجى إدخال قيم صحيحة للتجربة الثانية',
      );
      return;
    }

    final denominator = (w2 - w3);

    if (denominator == 0) {
      _showMessage(
        title: 'خطأ',
        message: 'لا يمكن القسمة على صفر في حساب wc2',
      );
      return;
    }

    wc2.value = (w1 - w2) / denominator;
    _clearSecondSectionResults();
  }

  void calculateAverage() {
    if (wc1.value == null || wc2.value == null) {
      _showMessage(
        title: 'تنبيه',
        message: 'يجب حساب wc1 و wc2 أولاً',
      );
      return;
    }

    wc.value = (wc1.value! + wc2.value!) / 2;
    _clearSecondSectionResults();
  }

  // -----------------------------
  // الجزء الثاني
  // -----------------------------
  void calculateSecondSection() {
    if (wc.value == null) {
      _showMessage(
        title: 'تنبيه',
        message: 'يجب حساب متوسط Wc من الفقرة الأولى أولاً',
      );
      return;
    }

    final a = _parseNumber(aController.text);
    final b = _parseNumber(bController.text);
    final c = _parseNumber(cController.text);
    final e = _parseNumber(eController.text);
    final g = _parseNumber(gController.text);
    final j = _parseNumber(jController.text);

    if (a == null ||
        b == null ||
        c == null ||
        e == null ||
        g == null ||
        j == null) {
      _showMessage(
        title: 'خطأ',
        message: 'يرجى إدخال جميع قيم الفقرة الثانية بشكل صحيح',
      );
      return;
    }

    final dValue = a - b - c;

    if (e == 0) {
      _showMessage(
        title: 'خطأ',
        message: 'لا يمكن القسمة على صفر لأن E تساوي صفر',
      );
      return;
    }

    final fValue = dValue / e;

    if (fValue == 0) {
      _showMessage(
        title: 'خطأ',
        message: 'لا يمكن القسمة على صفر لأن F الناتجة تساوي صفر',
      );
      return;
    }

    final hValue = g / fValue;

    final wcValue = wc.value!;
    final denominatorI = 1 + wcValue;

    if (denominatorI == 0) {
      _showMessage(
        title: 'خطأ',
        message: 'لا يمكن حساب I لأن (1 + wc) يساوي صفر',
      );
      return;
    }

    final iValue = hValue / denominatorI;

    if (j == 0) {
      _showMessage(
        title: 'خطأ',
        message: 'لا يمكن القسمة على صفر لأن J تساوي صفر',
      );
      return;
    }

    final kValue = iValue / j;

    d.value = dValue;
    f.value = fValue;
    h.value = hValue;
    i.value = iValue;
    k.value = kValue;
  }

  // -----------------------------
  // أدوات مساعدة
  // -----------------------------
  void clearAll() {
    w1Trial1Controller.clear();
    w2Trial1Controller.clear();
    w3Trial1Controller.clear();

    w1Trial2Controller.clear();
    w2Trial2Controller.clear();
    w3Trial2Controller.clear();

    aController.clear();
    bController.clear();
    cController.clear();
    eController.clear();
    gController.clear();
    jController.clear();

    wc1.value = null;
    wc2.value = null;
    wc.value = null;

    d.value = null;
    f.value = null;
    h.value = null;
    i.value = null;
    k.value = null;
  }

  void _clearSecondSectionResults() {
    d.value = null;
    f.value = null;
    h.value = null;
    i.value = null;
    k.value = null;
  }

  void _showMessage({
    required String title,
    required String message,
  }) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color(0xFF0F172A),
      colorText: Colors.white,
      margin: const EdgeInsets.all(12),
      borderRadius: 14,
    );
  }

  @override
  void onClose() {
    w1Trial1Controller.dispose();
    w2Trial1Controller.dispose();
    w3Trial1Controller.dispose();

    w1Trial2Controller.dispose();
    w2Trial2Controller.dispose();
    w3Trial2Controller.dispose();

    aController.dispose();
    bController.dispose();
    cController.dispose();
    eController.dispose();
    gController.dispose();
    jController.dispose();

    super.onClose();
  }
}

class SoilCalculatorPage extends StatelessWidget {
  const SoilCalculatorPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SoilController());

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'حاسبة SMC',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          IconButton(
            onPressed: controller.clearAll,
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'إعادة تعيين',
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const TopIntroCard(),
            const SizedBox(height: 16),
            const SectionTitle(title: 'الفقرة الأولى: حساب المحتوى المائي'),
            const SizedBox(height: 12),
            TrialCard(
              title: 'التجربة الأولى',
              resultName: 'wc1',
              w1Controller: controller.w1Trial1Controller,
              w2Controller: controller.w2Trial1Controller,
              w3Controller: controller.w3Trial1Controller,
              onPressed: controller.calculateWc1,
              result: controller.wc1,
            ),
            const SizedBox(height: 16),
            TrialCard(
              title: 'التجربة الثانية',
              resultName: 'wc2',
              w1Controller: controller.w1Trial2Controller,
              w2Controller: controller.w2Trial2Controller,
              w3Controller: controller.w3Trial2Controller,
              onPressed: controller.calculateWc2,
              result: controller.wc2,
            ),
            const SizedBox(height: 16),
            AverageCard(controller: controller),
            const SizedBox(height: 24),
            const SectionTitle(
              title: 'الفقرة الثانية: حساب الكثافة ونسبة الدمك',
            ),
            const SizedBox(height: 12),
            SecondSectionCard(controller: controller),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class TopIntroCard extends StatelessWidget {
  const TopIntroCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [
            Color(0xFF1E88E5),
            Color(0xFF1565C0),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1E88E5).withOpacity(0.22),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            'SMC',
            textAlign: TextAlign.right,
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'حاسبة التربة',
            textAlign: TextAlign.right,
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 10),
          Text(
            'الفقرة الأولى لحساب Wc، والفقرة الثانية لحساب D إلى K',
            textAlign: TextAlign.right,
            style: TextStyle(
              color: Colors.white,
              height: 1.6,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;

  const SectionTitle({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Text(
        title,
        textAlign: TextAlign.right,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w800,
          color: Color(0xFF0F172A),
        ),
      ),
    );
  }
}

class TrialCard extends StatelessWidget {
  final String title;
  final String resultName;
  final TextEditingController w1Controller;
  final TextEditingController w2Controller;
  final TextEditingController w3Controller;
  final VoidCallback onPressed;
  final RxnDouble result;

  const TrialCard({
    super.key,
    required this.title,
    required this.resultName,
    required this.w1Controller,
    required this.w2Controller,
    required this.w3Controller,
    required this.onPressed,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            title,
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 16),
          NumberInputField(
            controller: w1Controller,
            label: 'وزن العينة الرطبة',
            hint: 'وزن العينة الرطبة',
          ),
          const SizedBox(height: 12),
          NumberInputField(
            controller: w2Controller,
            label: 'وزن العينة الجافة',
            hint: 'وزن العينة الجافة',
          ),
          const SizedBox(height: 12),
          NumberInputField(
            controller: w3Controller,
            label: 'وزن العلبة',
            hint: 'وزن العلبة',
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onPressed,
              icon: const Icon(Icons.calculate_rounded),
              label: Text('حساب $resultName'),
              style: ElevatedButton.styleFrom(
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: const Color(0xFF1E88E5),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Obx(() {
            return ResultTile(
              title: resultName,
              value:
                  result.value == null ? '--' : result.value!.toStringAsFixed(4),
            );
          }),
        ],
      ),
    );
  }
}

class AverageCard extends StatelessWidget {
  final SoilController controller;

  const AverageCard({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          const Text(
            'حساب المتوسط',
            textAlign: TextAlign.right,
            style: TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Wc = (wc1 + wc2) / 2',
            textAlign: TextAlign.right,
            style: TextStyle(
              color: Colors.white70,
              fontSize: 15,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: controller.calculateAverage,
              icon: const Icon(Icons.analytics_outlined),
              label: const Text('حساب Wc'),
              style: ElevatedButton.styleFrom(
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF0F172A),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Obx(() {
            return ResultTile(
              title: 'Wc',
              value: controller.wc.value == null
                  ? '--'
                  : controller.wc.value!.toStringAsFixed(4),
              dark: true,
            );
          }),
        ],
      ),
    );
  }
}

class SecondSectionCard extends StatelessWidget {
  final SoilController controller;

  const SecondSectionCard({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          const Text(
            'المدخلات والحسابات',
            textAlign: TextAlign.right,
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 16),
          NumberInputField(
            controller: controller.aController,
            label: 'وزن الكلي للرمل القياسي',
            hint: 'وزن الكلي للرمل القياسي',
          ),
          const SizedBox(height: 12),
          NumberInputField(
            controller: controller.bController,
            label: 'وزن الرمل المتبقي في الأسطوانة',
            hint: 'وزن الرمل المتبقي في الأسطوانة',
          ),
          const SizedBox(height: 12),
          NumberInputField(
            controller: controller.cController,
            label: 'وزن الرمل القياسي في الخرطوم',
            hint: 'وزن الرمل القياسي في الخرطوم',
          ),
          const SizedBox(height: 12),
          NumberInputField(
            controller: controller.eController,
            label: 'كثافة الرمل القياسي',
            hint: 'كثافة الرمل القياسي',
          ),
          const SizedBox(height: 12),
          NumberInputField(
            controller: controller.gController,
            label: 'وزن الرمل المحفور في موقع',
            hint: 'وزن الرمل المحفور في موقع',
          ),
          const SizedBox(height: 12),
          NumberInputField(
            controller: controller.jController,
            label: 'كثافة العملية',
            hint: 'كثافة العملية',
          ),
          const SizedBox(height: 18),
          Obx(() {
            final wcValue = controller.wc.value;
            return InfoMiniCard(
              title: 'Wc المستخدم من الفقرة الأولى',
              value: wcValue == null ? '--' : wcValue.toStringAsFixed(4),
            );
          }),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: controller.calculateSecondSection,
              icon: const Icon(Icons.functions_rounded),
              label: const Text('حساب الفقرة الثانية'),
              style: ElevatedButton.styleFrom(
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: const Color(0xFF1E88E5),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Obx(() {
            return Column(
              children: [
                ResultTile(
                  title: 'وزن الرمل القياسي في الحفره',
                  value: controller.d.value == null
                      ? '--'
                      : controller.d.value!.toStringAsFixed(4),
                ),
                const SizedBox(height: 10),
                ResultTile(
                  title: 'حجم الحفره',
                  value: controller.f.value == null
                      ? '--'
                      : controller.f.value!.toStringAsFixed(4),
                ),
                const SizedBox(height: 10),
                ResultTile(
                  title: 'كثافة الرمل المحفور',
                  value: controller.h.value == null
                      ? '--'
                      : controller.h.value!.toStringAsFixed(4),
                ),
                const SizedBox(height: 10),
                ResultTile(
                  title: 'الكثافة الجافة للرمل المحفور',
                  value: controller.i.value == null
                      ? '--'
                      : controller.i.value!.toStringAsFixed(4),
                ),
                const SizedBox(height: 10),
                ResultTile(
                  title: 'نسبة الدمك',
                  value: controller.k.value == null
                      ? '--'
                      : controller.k.value!.toStringAsFixed(4),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }
}

class NumberInputField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;

  const NumberInputField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      textAlign: TextAlign.right,
      textDirection: TextDirection.rtl,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        floatingLabelAlignment: FloatingLabelAlignment.start,
      ),
    );
  }
}

class ResultTile extends StatelessWidget {
  final String title;
  final String value;
  final bool dark;

  const ResultTile({
    super.key,
    required this.title,
    required this.value,
    this.dark = false,
  });

  @override
  Widget build(BuildContext context) {
    final backgroundColor =
        dark ? Colors.white.withOpacity(0.08) : const Color(0xFFF8FAFC);
    final titleColor = dark ? Colors.white70 : const Color(0xFF475569);
    final valueColor = dark ? Colors.white : const Color(0xFF0F172A);
    final borderColor = dark ? Colors.white10 : const Color(0xFFE2E8F0);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        textDirection: TextDirection.rtl,
        children: [
          Expanded(
            child: Text(
              title,
              textAlign: TextAlign.right,
              style: TextStyle(
                color: titleColor,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Text(
            value,
            textAlign: TextAlign.left,
            style: TextStyle(
              color: valueColor,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class InfoMiniCard extends StatelessWidget {
  final String title;
  final String value;

  const InfoMiniCard({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF6FF),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFBFDBFE)),
      ),
      child: Row(
        textDirection: TextDirection.rtl,
        children: [
          Expanded(
            child: Text(
              title,
              textAlign: TextAlign.right,
              style: const TextStyle(
                color: Color(0xFF1E3A8A),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Text(
            value,
            textAlign: TextAlign.left,
            style: const TextStyle(
              color: Color(0xFF1E3A8A),
              fontWeight: FontWeight.w800,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }
}