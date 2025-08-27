import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:syncfusion_flutter_gauges/gauges.dart';
import 'package:soil_sage/API/api_service.dart';
import 'package:soil_sage/Utils/navigation_drawer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> plantData = []; // This should come from api
  List<String> growthStages = []; // This should come from api
  List<String> plantList = []; // This should come from api
  String selectedPlant = 'tomato'; // This should come from api
  String selectedStage = 'Flowering';

  @override
  void initState() {
    super.initState();
    // Call the API to fetch initial data if needed
    fetchFruitList();
    fetchGrowthStage();
  }

  fetchFruitList() async {
    try {
      final response = await ApiService.callGetApi(
        'fruits',
      );
      // Handle the response data
      print('API Response: ${response.body}');
    } catch (e) {
      print('Error calling API: $e');
    }
  }

  fetchGrowthStage() async {
    try {
      final response = await ApiService.callGetApi(
        'fruits/$selectedPlant/stages', //https://soilsageserver.onrender.com/api/fruits/Papaya/stages
      );
      // Handle the response data
      print('API Response: ${response.body}');
    } catch (e) {
      print('Error calling API: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Stack(
          children: [
            Icon(Icons.agriculture, color: Colors.green),
            SizedBox(width: 8),
            Text('Soil Sage'),
          ],
        ),
      ),
      drawer: const AppDrawer(),
      body: Container(
        color: Colors.green[50], // Light green background
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 24),
              _buildPlantSelection(),
              const SizedBox(height: 24),
              _buildMetricsGrid(),
              const SizedBox(height: 24),
              // _buildOverallStatus(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Plant Health Dashboard',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: Colors.green[700],
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          'Monitor your plant\'s environmental conditions in real-time',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.green[600],
              ),
        ),
      ],
    );
  }

  Widget _buildPlantSelection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.green.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.local_florist,
                    color: Colors.green, size: 24),
              ),
              const SizedBox(width: 12),
              const Text(
                'Plant Selection',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 4),
          const Text(
            'Choose plant type and growth stage',
            style: TextStyle(color: Colors.black),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.eco, color: Colors.green, size: 20),
                        SizedBox(width: 8),
                        Text('Plant Type',
                            style: TextStyle(fontWeight: FontWeight.w500)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      initialValue: selectedPlant,
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(color: Colors.green.withOpacity(0.3)),
                        ),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                      icon: const Icon(Icons.keyboard_arrow_down, color: Colors.green),
                      items: plantList.isNotEmpty
                          ? plantList.map((plant) {
                              return DropdownMenuItem<String>(
                                value: plant,
                                child: Text(
                                  plant,
                                  style: const TextStyle(color: Colors.black87),
                                ),
                              );
                            }).toList()
                          : [
                              DropdownMenuItem<String>(
                                value: selectedPlant,
                                child: Text(
                                  selectedPlant,
                                  style: const TextStyle(color: Colors.black87),
                                ),
                              ),
                            ],
                      onChanged: (value) {
                        if (value != null) {
                          setState(() {
                            selectedPlant = value;
                            fetchGrowthStage();
                          });
                        }
                      },
                    ),
                    
                  ],
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: Colors.green,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text('Growth Stage',
                            style: TextStyle(fontWeight: FontWeight.w500)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        // color: const Color(0xFF404040),
                        borderRadius: BorderRadius.circular(8),
                        border:
                            Border.all(color: Colors.green.withOpacity(0.3)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            selectedStage,
                            style: const TextStyle(color: Colors.black87),
                          ),
                          const Icon(Icons.keyboard_arrow_down,
                              color: Colors.green),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.green.withOpacity(0.5),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Icon(Icons.info_outline,
                    color: Colors.green.shade900, size: 20),
                const SizedBox(width: 8),
                Text(
                  // Text(
                  // 'Currently Monitoring: $selectedPlant • $selectedStage Stage',
                  'Currently Monitoring: $selectedPlant ',
                  style: TextStyle(
                    color: Colors.green.shade900,
                    fontWeight: FontWeight.w500,
                  ),
                  overflow: TextOverflow.ellipsis,
                  softWrap: true,
                ),
                // style: TextStyle(
                //     color: Colors.green, fontWeight: FontWeight.w500),
                // ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricsGrid() {
    return GridView.count(
      crossAxisCount: 1,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 1.1,
      children: [
        _buildMetricCard(
          title: "Humidity",
          subtitle: "Plant Monitor",
          value: "73.2",
          requirement: "50 - 60 %",
          status: "Critical",
          statusColor: Colors.red,
          icon: Icons.water_drop,
          min: 0,
          max: 100,
          currentValue: 73.2,
        ),
        _buildMetricCard(
          title: "Temperature",
          subtitle: "Plant Monitor",
          value: "28.9",
          requirement: "20 - 26 °C",
          status: "Warning",
          statusColor: Colors.orange,
          icon: Icons.thermostat,
          min: 0,
          max: 50,
          currentValue: 28.9,
        ),
      ],
    );
  }

  Color _getNeedleColor(double value, double min, double max) {
    double range = max - min;
    // Define more granular color ranges
    if (value < min + 0.2 * range) {
      return Colors.green;
    } else if (value < min + 0.4 * range) {
      return Colors.lightGreen;
    } else if (value < min + 0.6 * range) {
      return Colors.yellow;
    } else if (value < min + 0.8 * range) {
      return Colors.orange;
    } else {
      return Colors.red;
    }
  }

  Widget _buildMetricCard({
    required String title,
    required String subtitle,
    required String value,
    required String requirement,
    required String status,
    required Color statusColor,
    required IconData icon,
    required double min,
    required double max,
    required double currentValue,
  }) {
    return Container(
      height: 350, // Increased height
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.green.withOpacity(0.5)),
        color: Colors.white,
        // color: const Color(0xFF2D2D2D),

        borderRadius: BorderRadius.circular(16),
        // boxShadow: [
        //   BoxShadow(
        //     color: Colors.black12,
        //     blurRadius: 8,
        //     offset: Offset(0, 4),
        //   ),
        // ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.green, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: const TextStyle(color: Colors.black, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Center(
            child: SizedBox(
              height: 180,
              child: SfRadialGauge(
                axes: <RadialAxis>[
                  RadialAxis(
                    minimum: min,
                    maximum: max,
                    showLabels: true,
                    showTicks: true,
                    axisLineStyle: const AxisLineStyle(
                      thickness: 0.15,
                      thicknessUnit: GaugeSizeUnit.factor,
                      gradient: SweepGradient(
                        colors: [Colors.green, Colors.orange, Colors.red],
                        stops: [0.3, 0.7, 1],
                      ),
                    ),
                    pointers: <GaugePointer>[
                      NeedlePointer(
                        value: currentValue,
                        needleColor: _getNeedleColor(currentValue, min, max),
                        knobStyle: KnobStyle(
                            color: _getNeedleColor(currentValue, min, max)),
                        needleLength: 0.8,
                        needleStartWidth: 1,
                        needleEndWidth: 3,
                      ),
                    ],
                    annotations: <GaugeAnnotation>[
                      GaugeAnnotation(
                        widget: Text(
                          value,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: _getNeedleColor(currentValue, min, max),
                          ),
                        ),
                        angle: 90,
                        positionFactor: 0.8,
                      )
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
                // color: Colors.grey.shade400.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border:
                    Border.all(color: Colors.green.shade400.withOpacity(0.5))),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Required for $title",
                  style: const TextStyle(fontSize: 12, color: Colors.black87),
                ),
                const SizedBox(height: 4),
                Text(
                  requirement,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.warning, color: Colors.orange, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      status,
                      style: TextStyle(
                        color: statusColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOverallStatus() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        // color: const Color(0xFF2D2D2D),`
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.green),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Overall Plant Health Status',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              // Status Circle
              const SizedBox(
                width: 80,
                height: 80,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CircularProgressIndicator(
                      value: 0.6, // Example value for overall health
                      strokeWidth: 6,
                      backgroundColor: Colors.white,
                      valueColor:
                          AlwaysStoppedAnimation<Color>(Colors.green),
                    ),
                    Text(
                      '60%',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Text(
                        'Optimal Conditions',
                        style: TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Plant: Tomato',
                      style: TextStyle(color: Colors.black),
                    ),
                    const Text(
                      'Stage: Flowering',
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Last updated: 12:27:23',
                    style: TextStyle(color: Colors.white60, fontSize: 12),
                  ),
                  Text(
                    'Auto-refresh every 5 seconds',
                    style: TextStyle(color: Colors.white60, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Divider(color: Colors.white.withOpacity(0.1)),
          const SizedBox(height: 16),
          const Text(
            'Recommendations',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 8),
          _buildRecommendation(
            Icons.warning_amber,
            Colors.orange,
            'Temperature is slightly high',
            'Consider increasing ventilation or adding shade',
          ),
          const SizedBox(height: 8),
          _buildRecommendation(
            Icons.warning_amber,
            Colors.orange,
            'UV Index above optimal range',
            'Provide partial shade during peak hours',
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendation(
      IconData icon, Color color, String title, String description) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  description,
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
