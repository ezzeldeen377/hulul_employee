import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class MaterialItem {
  final TextEditingController nameController;
  final TextEditingController priceController;
  final TextEditingController totalController;
  int quantity;
  bool isSelected;

  MaterialItem()
    : nameController = TextEditingController(),
      priceController = TextEditingController(),
      totalController = TextEditingController(),
      quantity = 0,
      isSelected = false;
}

class TempWorkerData {
  int workerCount;
  int workHours;
  double hourlyRate;
  bool isSelected;

  TempWorkerData({
    this.workerCount = 0,
    this.workHours = 0,
    this.hourlyRate = 0,
    this.isSelected = false,
  });
}

class FixedWorkerData {
  int workerCount;
  double monthlySalary;
  bool isSelected;

  FixedWorkerData({
    this.workerCount = 0,
    this.monthlySalary = 0,
    this.isSelected = false,
  });
}

class TransportationData {
  int shiftsCount;
  double shiftCost;
  bool isSelected;

  TransportationData({
    this.shiftsCount = 0,
    this.shiftCost = 0,
    this.isSelected = false,
  });
}

class SupervisionData {
  int yearlyCost;
  bool isSelected;

  SupervisionData({
    this.yearlyCost = 0,
    this.isSelected = false,
  });
}

class BillsData {
  final TextEditingController waterBillController;
  final TextEditingController electricityBillController;
  final TextEditingController sparePartsBillController;
  double get totalBills => 
    (double.tryParse(waterBillController.text) ?? 0) +
    (double.tryParse(electricityBillController.text) ?? 0) +
    (double.tryParse(sparePartsBillController.text) ?? 0);

  BillsData()
    : waterBillController = TextEditingController(),
      electricityBillController = TextEditingController(),
      sparePartsBillController = TextEditingController();
}

class GiveOfferPriceState extends Equatable {
  final List<MaterialItem> items;
  final double totalCost;
  final int selectedCount;
  final TempWorkerData tempWorkerData;
  final FixedWorkerData fixedWorkerData;
  final TransportationData transportationData;
  final SupervisionData supervisionData;
  final double totalLaborTransportCost;
  final BillsData billsData; // Add this

  const GiveOfferPriceState({
    required this.items,
    required this.totalCost,
    required this.selectedCount,
    required this.tempWorkerData,
    required this.fixedWorkerData,
    required this.transportationData,
    required this.supervisionData,
    required this.totalLaborTransportCost,
    required this.billsData, // Add this
  });

  factory GiveOfferPriceState.initial() {
    return GiveOfferPriceState(
      items: [],
      totalCost: 0,
      selectedCount: 0,
      tempWorkerData: TempWorkerData(),
      fixedWorkerData: FixedWorkerData(),
      transportationData: TransportationData(),
      supervisionData: SupervisionData(),
      totalLaborTransportCost: 0,
      billsData: BillsData(), // Add this
    );
  }

  GiveOfferPriceState copyWith({
    List<MaterialItem>? items,
    double? totalCost,
    int? selectedCount,
    TempWorkerData? tempWorkerData,
    FixedWorkerData? fixedWorkerData,
    TransportationData? transportationData,
    SupervisionData? supervisionData,
    double? totalLaborTransportCost,
    BillsData? billsData, // Add this
  }) {
    return GiveOfferPriceState(
      items: items ?? this.items,
      totalCost: totalCost ?? this.totalCost,
      selectedCount: selectedCount ?? this.selectedCount,
      tempWorkerData: tempWorkerData ?? this.tempWorkerData,
      fixedWorkerData: fixedWorkerData ?? this.fixedWorkerData,
      transportationData: transportationData ?? this.transportationData,
      supervisionData: supervisionData ?? this.supervisionData,
      totalLaborTransportCost: totalLaborTransportCost ?? this.totalLaborTransportCost,
      billsData: billsData ?? this.billsData, // Add this
    );
  }

  @override
  List<Object?> get props => [
    items, 
    totalCost, 
    selectedCount, 
    tempWorkerData, 
    fixedWorkerData, 
    transportationData, 
    supervisionData,
    totalLaborTransportCost,
    billsData, // Add this
  ];
}