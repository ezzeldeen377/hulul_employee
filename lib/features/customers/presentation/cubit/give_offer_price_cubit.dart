import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul_employee/core/helper/safe_emit_mixin.dart';
import 'give_offer_price_state.dart';

class GiveOfferPriceCubit extends Cubit<GiveOfferPriceState>
    with SafeEmitMixin<GiveOfferPriceState> {
  GiveOfferPriceCubit() : super(GiveOfferPriceState.initial());

  // Material Items Methods
  void addItem() {
    final item = MaterialItem();
    final items = List<MaterialItem>.from(state.items)..add(item);

    item.priceController.addListener(() {
      _updateItemTotal(item);
      _calculateTotals();
    });

    emit(state.copyWith(items: items));
  }

  void _updateItemTotal(MaterialItem item) {
    final price = double.tryParse(item.priceController.text) ?? 0;
    item.totalController.text = (price * item.quantity).toStringAsFixed(2);
  }

  void _calculateTotals() {
    double totalCost = 0;
    int selectedCount = 0;

    for (var item in state.items) {
      if (item.isSelected) {
        final price = double.tryParse(item.priceController.text) ?? 0;
        totalCost += price * item.quantity;
        selectedCount += item.quantity;
      }
    }

    emit(state.copyWith(
      totalCost: totalCost,
      selectedCount: selectedCount,
    ));
  }

  void updateItemSelection(MaterialItem item, bool? isSelected) {
    item.isSelected = isSelected ?? false;
    _calculateTotals();
  }

  void incrementItemQuantity(MaterialItem item) {
    item.quantity++;
    _updateItemTotal(item);
    _calculateTotals();
  }

  void decrementItemQuantity(MaterialItem item) {
    if (item.quantity > 0) {
      item.quantity--;
      _updateItemTotal(item);
      _calculateTotals();
    }
  }

  void deleteItem(MaterialItem item) {
    final items = List<MaterialItem>.from(state.items)..remove(item);
    emit(state.copyWith(items: items));
    _calculateTotals();
  }

  // Temporary Workers Methods
  void updateTempWorkerSelection(bool isSelected) {
    final tempWorkerData = TempWorkerData(
      workerCount: state.tempWorkerData.workerCount,
      workHours: state.tempWorkerData.workHours,
      hourlyRate: state.tempWorkerData.hourlyRate,
      isSelected: isSelected,
    );
    emit(state.copyWith(tempWorkerData: tempWorkerData));
    _calculateLaborTransportCost();
  }

  void updateTempWorkerCount(int count) {
    final tempWorkerData = TempWorkerData(
      workerCount: count,
      workHours: state.tempWorkerData.workHours,
      hourlyRate: state.tempWorkerData.hourlyRate,
      isSelected: state.tempWorkerData.isSelected,
    );
    emit(state.copyWith(tempWorkerData: tempWorkerData));
    _calculateLaborTransportCost();
  }

  void updateTempWorkerHours(int hours) {
    final tempWorkerData = TempWorkerData(
      workerCount: state.tempWorkerData.workerCount,
      workHours: hours,
      hourlyRate: state.tempWorkerData.hourlyRate,
      isSelected: state.tempWorkerData.isSelected,
    );
    emit(state.copyWith(tempWorkerData: tempWorkerData));
    _calculateLaborTransportCost();
  }

  void updateTempWorkerHourlyRate(double rate) {
    final tempWorkerData = TempWorkerData(
      workerCount: state.tempWorkerData.workerCount,
      workHours: state.tempWorkerData.workHours,
      hourlyRate: rate,
      isSelected: state.tempWorkerData.isSelected,
    );
    emit(state.copyWith(tempWorkerData: tempWorkerData));
    _calculateLaborTransportCost();
  }

  // Fixed Workers Methods
  void updateFixedWorkerSelection(bool isSelected) {
    final fixedWorkerData = FixedWorkerData(
      workerCount: state.fixedWorkerData.workerCount,
      monthlySalary: state.fixedWorkerData.monthlySalary,
      isSelected: isSelected,
    );
    emit(state.copyWith(fixedWorkerData: fixedWorkerData));
    _calculateLaborTransportCost();
  }

  void updateFixedWorkerCount(int count) {
    final fixedWorkerData = FixedWorkerData(
      workerCount: count,
      monthlySalary: state.fixedWorkerData.monthlySalary,
      isSelected: state.fixedWorkerData.isSelected,
    );
    emit(state.copyWith(fixedWorkerData: fixedWorkerData));
    _calculateLaborTransportCost();
  }

  void updateFixedWorkerSalary(double salary) {
    final fixedWorkerData = FixedWorkerData(
      workerCount: state.fixedWorkerData.workerCount,
      monthlySalary: salary,
      isSelected: state.fixedWorkerData.isSelected,
    );
    emit(state.copyWith(fixedWorkerData: fixedWorkerData));
    _calculateLaborTransportCost();
  }

  // Transportation Methods
  void updateTransportationSelection(bool isSelected) {
    final transportationData = TransportationData(
      shiftsCount: state.transportationData.shiftsCount,
      shiftCost: state.transportationData.shiftCost,
      isSelected: isSelected,
    );
    emit(state.copyWith(transportationData: transportationData));
    _calculateLaborTransportCost();
  }

  void updateTransportationShiftsCount(int count) {
    final transportationData = TransportationData(
      shiftsCount: count,
      shiftCost: state.transportationData.shiftCost,
      isSelected: state.transportationData.isSelected,
    );
    emit(state.copyWith(transportationData: transportationData));
    _calculateLaborTransportCost();
  }

  void updateTransportationShiftCost(double cost) {
    final transportationData = TransportationData(
      shiftsCount: state.transportationData.shiftsCount,
      shiftCost: cost,
      isSelected: state.transportationData.isSelected,
    );
    emit(state.copyWith(transportationData: transportationData));
    _calculateLaborTransportCost();
  }

  // Supervision Methods
  void updateSupervisionSelection(bool isSelected) {
    final supervisionData = SupervisionData(
      yearlyCost: state.supervisionData.yearlyCost,
      isSelected: isSelected,
    );
    emit(state.copyWith(supervisionData: supervisionData));
    _calculateLaborTransportCost();
  }

  void updateSupervisionShiftsCount(int count) {
    final supervisionData = SupervisionData(
      yearlyCost: count,
      isSelected: state.supervisionData.isSelected,
    );
    emit(state.copyWith(supervisionData: supervisionData));
    _calculateLaborTransportCost();
  }

  void _calculateLaborTransportCost() {
    double totalCost = 0;
    
    // Calculate temporary workers cost
    if (state.tempWorkerData.isSelected) {
      totalCost += state.tempWorkerData.workerCount * 
                  state.tempWorkerData.workHours * 
                  state.tempWorkerData.hourlyRate * 30; // Monthly cost
    }
    
    // Calculate fixed workers cost
    if (state.fixedWorkerData.isSelected) {
      totalCost += state.fixedWorkerData.workerCount * 
                  state.fixedWorkerData.monthlySalary;
    }
    
    // Calculate transportation cost
    if (state.transportationData.isSelected) {
      totalCost += state.transportationData.shiftsCount * 
                  state.transportationData.shiftCost;
    }
    
    // We don't add supervision cost as it's just for tracking
    
    emit(state.copyWith(totalLaborTransportCost: totalCost));
  }
}