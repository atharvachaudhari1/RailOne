import 'dart:convert';
import 'package:flutter/material.dart';
import '../models/station.dart';
import '../services/fare_service.dart';
import '../services/ticket_generator.dart';
import '../services/storage_service.dart';
import '../utils/colors.dart';
import '../utils/constants.dart';
import '../utils/helper.dart';
import '../widgets/station_dropdown.dart';
import '../widgets/passenger_selector.dart';
import '../widgets/class_selector.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  final FareService _fareService = FareService();
  final TicketGenerator _ticketGenerator = TicketGenerator();
  final StorageService _storageService = StorageService();

  List<Station> _stations = [];
  Station? _sourceStation;
  Station? _destinationStation;
  String _journeyType = AppConstants.singleJourney;
  String _travelClass = AppConstants.secondClass;
  int _adults = 1;
  int _children = 0;
  int _seniorCitizens = 0;
  bool _isLoading = true;
  bool _isGenerating = false;

  late AnimationController _animController;
  late Animation<double> _fadeIn;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeIn = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeIn),
    );
    _loadData();
  }

  Future<void> _loadData() async {
    await _fareService.loadFares();
    final jsonString = await DefaultAssetBundle.of(context)
        .loadString('lib/database/stations.json');
    final data = jsonDecode(jsonString) as List<dynamic>;
    _stations = data.map((e) => Station.fromJson(e)).toList();

    setState(() => _isLoading = false);
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  void _generateTicket() async {
    if (_sourceStation == null || _destinationStation == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select source and destination stations'),
          backgroundColor: AppColors.errorRed,
        ),
      );
      return;
    }

    if (_sourceStation!.id == _destinationStation!.id) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Source and destination cannot be the same'),
          backgroundColor: AppColors.errorRed,
        ),
      );
      return;
    }

    final totalPassengers = AppHelper.calculateTotalPassengers(
      _adults,
      _children,
      _seniorCitizens,
    );
    if (totalPassengers == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select at least one passenger'),
          backgroundColor: AppColors.errorRed,
        ),
      );
      return;
    }

    setState(() => _isGenerating = true);

    final fare = _fareService.calculateFare(
      _sourceStation!.name,
      _destinationStation!.name,
      _travelClass,
    );

    if (fare == 0) {
      setState(() => _isGenerating = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'No route found from ${_sourceStation!.name} to ${_destinationStation!.name}',
            ),
            backgroundColor: AppColors.errorRed,
          ),
        );
      }
      return;
    }

    final distance = _fareService.getDistance(
      _sourceStation!.name,
      _destinationStation!.name,
    );

    final ticket = _ticketGenerator.generate(
      sourceStation: _sourceStation!.name,
      destinationStation: _destinationStation!.name,
      journeyType: _journeyType,
      travelClass: _travelClass,
      adults: _adults,
      children: _children,
      seniorCitizens: _seniorCitizens,
      fare: fare * totalPassengers,
      distance: distance,
    );

    final autoSave = await _storageService.getAutoSave();
    if (autoSave) {
      await _storageService.saveTicket(ticket);
    }

    setState(() => _isGenerating = false);

    if (mounted) {
      Navigator.pushNamed(context, '/ticket', arguments: ticket);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeIn,
          child: _isLoading
              ? const Center(child: CircularProgressIndicator())
              : CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: _buildHeader(context),
                    ),
                    SliverToBoxAdapter(
                      child: _buildForm(context),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
      decoration: const BoxDecoration(
        gradient: AppColors.blueGradient,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.train,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    AppConstants.appName,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
              IconButton(
                onPressed: () => Navigator.pushNamed(context, '/settings'),
                icon: const Icon(Icons.settings, color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text(
            'Plan Your Journey',
            style: TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Generate a sample ticket for your route',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.8),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildForm(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Source & Destination
          StationDropdown(
            label: 'From Station',
            stations: _stations,
            selectedStation: _sourceStation,
            onChanged: (value) => setState(() => _sourceStation = value),
          ),
          const SizedBox(height: 16),

          // Swap button
          Center(
            child: GestureDetector(
              onTap: () {
                final temp = _sourceStation;
                setState(() {
                  _sourceStation = _destinationStation;
                  _destinationStation = temp;
                });
              },
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.primaryBlue.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.swap_vert,
                  color: AppColors.primaryBlue,
                  size: 24,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),

          StationDropdown(
            label: 'To Station',
            stations: _stations,
            selectedStation: _destinationStation,
            onChanged: (value) => setState(() => _destinationStation = value),
          ),
          const SizedBox(height: 24),

          // Journey Type
          Text(
            'Journey Type',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.white70
                  : Colors.grey[700],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildJourneyTypeOption(
                  context,
                  AppConstants.singleJourney,
                  Icons.arrow_forward,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildJourneyTypeOption(
                  context,
                  AppConstants.returnJourney,
                  Icons.swap_horiz,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Travel Class
          ClassSelector(
            selectedClass: _travelClass,
            onChanged: (value) => setState(() => _travelClass = value),
          ),
          const SizedBox(height: 24),

          // Passengers
          PassengerSelector(
            adults: _adults,
            children: _children,
            seniorCitizens: _seniorCitizens,
            onAdultsChanged: (value) => setState(() => _adults = value),
            onChildrenChanged: (value) => setState(() => _children = value),
            onSeniorCitizensChanged: (value) =>
                setState(() => _seniorCitizens = value),
          ),
          const SizedBox(height: 24),

          // Fare preview
          if (_sourceStation != null && _destinationStation != null)
            _buildFarePreview(context),

          const SizedBox(height: 24),

          // Generate Button
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: _isGenerating ? null : _generateTicket,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBlue,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 4,
                shadowColor: AppColors.primaryBlue.withValues(alpha: 0.4),
              ),
              child: _isGenerating
                  ? const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.confirmation_number, size: 22),
                        SizedBox(width: 10),
                        Text(
                          'Generate Ticket',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
            ),
          ),

          const SizedBox(height: 16),

          // History button
          SizedBox(
            width: double.infinity,
            height: 48,
            child: OutlinedButton.icon(
              onPressed: () => Navigator.pushNamed(context, '/history'),
              icon: const Icon(Icons.history),
              label: const Text('View History'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primaryBlue,
                side: const BorderSide(color: AppColors.primaryBlue),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildJourneyTypeOption(
    BuildContext context,
    String type,
    IconData icon,
  ) {
    final isSelected = _journeyType == type;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: () => setState(() => _journeyType = type),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primaryBlue.withValues(alpha: 0.1)
              : Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primaryBlue : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected ? AppColors.primaryBlue : Colors.grey,
              size: 20,
            ),
            const SizedBox(width: 8),
            Text(
              type,
              style: TextStyle(
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                color: isSelected
                    ? AppColors.primaryBlue
                    : isDark
                        ? Colors.white70
                        : Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFarePreview(BuildContext context) {
    final fare = _fareService.calculateFare(
      _sourceStation!.name,
      _destinationStation!.name,
      _travelClass,
    );
    final distance = _fareService.getDistance(
      _sourceStation!.name,
      _destinationStation!.name,
    );
    final totalPassengers = AppHelper.calculateTotalPassengers(
      _adults,
      _children,
      _seniorCitizens,
    );
    final totalFare = fare * totalPassengers;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primaryBlue.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primaryBlue.withValues(alpha: 0.2)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildFareInfo('Distance', '$distance km'),
          _buildFareInfo('Per Person', '₹$fare'),
          _buildFareInfo('Passengers', '$totalPassengers'),
          _buildFareInfo('Total', '₹$totalFare', isTotal: true),
        ],
      ),
    );
  }

  Widget _buildFareInfo(String label, String value, {bool isTotal = false}) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: Colors.grey[500],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: isTotal ? 18 : 15,
            fontWeight: FontWeight.bold,
            color: isTotal ? AppColors.primaryBlue : Colors.grey[800],
          ),
        ),
      ],
    );
  }
}
