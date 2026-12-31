import 'package:flutter/material.dart';

void main() => runApp(const VialBenchApp());

class BenchResult {
  final double mgPerMl;
  final double ugPerUl;
  final int fullAliquots;
  final double remainderUl;
  final double massPerTubeUg;
  final double? molarityUm;
  const BenchResult({
    required this.mgPerMl,
    required this.ugPerUl,
    required this.fullAliquots,
    required this.remainderUl,
    required this.massPerTubeUg,
    required this.molarityUm,
  });
}

BenchResult computeBench(double massMg, double solventMl, double aliquotUl, double mwDa) {
  final totalUl = solventMl * 1000.0;
  final mgPerMl = massMg / solventMl;
  final fullAliquots = (totalUl / aliquotUl).floor();
  final rem = totalUl - fullAliquots * aliquotUl;
  final massPerTube = mgPerMl * aliquotUl;
  final mol = mwDa > 0 ? (mgPerMl / mwDa) * 1e6 : null;
  return BenchResult(
    mgPerMl: mgPerMl,
    ugPerUl: mgPerMl,
    fullAliquots: fullAliquots,
    remainderUl: rem,
    massPerTubeUg: massPerTube,
    molarityUm: mol,
  );
}

class VialBenchApp extends StatelessWidget {
  const VialBenchApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vial Dilution & Stock Bench',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0E7490), brightness: Brightness.dark),
        useMaterial3: true,
      ),
      home: const BenchHomePage(),
    );
  }
}

class BenchHomePage extends StatefulWidget {
  const BenchHomePage({super.key});
  @override
  State<BenchHomePage> createState() => _BenchHomePageState();
}

class _BenchHomePageState extends State<BenchHomePage> {
  final _massCtrl = TextEditingController(text: '10');
  final _volCtrl = TextEditingController(text: '2');
  final _aliqCtrl = TextEditingController(text: '250');
  final _mwCtrl = TextEditingController(text: '1419.5');
  int _tab = 0;

  @override
  void dispose() {
    _massCtrl.dispose();
    _volCtrl.dispose();
    _aliqCtrl.dispose();
    _mwCtrl.dispose();
    super.dispose();
  }

  Widget _buildCalc() {
    final mass = double.tryParse(_massCtrl.text) ?? 0;
    final vol = double.tryParse(_volCtrl.text) ?? 0;
    final aliq = double.tryParse(_aliqCtrl.text) ?? 0;
    final mw = double.tryParse(_mwCtrl.text) ?? 0;
    final valid = mass > 0 && vol > 0 && aliq > 0;
    final res = valid ? computeBench(mass, vol, aliq, mw) : null;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        TextField(controller: _massCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Lyophilized Mass (mg)', border: OutlineInputBorder()), onChanged: (_) => setState(() {})),
        const SizedBox(height: 12),
        TextField(controller: _volCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Solvent Volume (mL)', border: OutlineInputBorder()), onChanged: (_) => setState(() {})),
        const SizedBox(height: 12),
        TextField(controller: _aliqCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Aliquot Tube Size (µL)', border: OutlineInputBorder()), onChanged: (_) => setState(() {})),
        const SizedBox(height: 12),
        TextField(controller: _mwCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Molecular Weight (Da, optional)', border: OutlineInputBorder()), onChanged: (_) => setState(() {})),
        const SizedBox(height: 16),
        if (res != null)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Stock Concentration: ${res.mgPerMl.toStringAsFixed(4)} mg/mL (${res.ugPerUl.toStringAsFixed(4)} µg/µL)', style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text('Full Aliquot Tubes: ${res.fullAliquots}'),
                  Text('Mass per Tube: ${res.massPerTubeUg.toStringAsFixed(2)} µg'),
                  Text('Remainder Volume: ${res.remainderUl.toStringAsFixed(2)} µL'),
                  Text('Molarity: ${res.molarityUm != null ? "${res.molarityUm!.toStringAsFixed(2)} µM" : "N/A"}'),
                ],
              ),
            ),
          )
        else
          const Text('Enter positive values for mass, solvent volume, and aliquot size.'),
        const SizedBox(height: 16),
        const Text('For laboratory research use only. Not medical advice.', style: TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }

  Widget _buildAbout() {
    return const Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Vial Dilution & Stock Bench', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Text('Offline laboratory utility for computing stock solution concentration, molarity, and equal micro-tube aliquots.'),
          SizedBox(height: 14),
          Text('Reference Catalog: https://www.usapeptidedepot.com/'),
          SizedBox(height: 14),
          Text('For laboratory research use only. Not medical advice.', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Vial Dilution & Stock Bench')),
      body: _tab == 0 ? _buildCalc() : _buildAbout(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.science), label: 'Bench Calc'),
          NavigationDestination(icon: Icon(Icons.info_outline), label: 'About'),
        ],
      ),
    );
  }
}
