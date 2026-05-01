import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hulul_employee/core/constants/enums.dart';
import 'package:hulul_employee/core/helper/safe_emit_mixin.dart';
import 'package:hulul_employee/features/task_manager/data/models/client_model.dart';
import 'package:hulul_employee/features/task_manager/data/models/technician_model.dart';
import 'package:hulul_employee/features/task_manager/data/repositories/task_manager_repository.dart';
import 'package:hulul_employee/features/task_manager/presentation/cubit/add_task/add_task_state.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';
import 'package:hulul_employee/core/constants/app_strings.dart';
import 'package:http/http.dart' as http;

@injectable
class AddTaskCubit extends Cubit<AddTaskState>
    with SafeEmitMixin<AddTaskState> {
  final TaskManagerRepository repository;

  // Controllers
  final TextEditingController titleArController = TextEditingController();
  final TextEditingController titleEnController = TextEditingController();
  final TextEditingController detailsController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController startDateController = TextEditingController();
  final TextEditingController startTimeController = TextEditingController();
  final TextEditingController endTimeController = TextEditingController();
  final TextEditingController latitudeController = TextEditingController();
  final TextEditingController longitudeController = TextEditingController();

  AddTaskCubit(this.repository) : super(const AddTaskState());

  void init(String token) {
    loadClients(token, '');
    loadTechnicians(token);
  }

  Future<void> loadClients(String token, String search) async {
    emit(state.copyWith(clientsStatus: ViewStatus.loading));
    final result = await repository.searchClients(token: token, search: search);
    result.fold(
      (l) => emit(state.copyWith(clientsStatus: ViewStatus.failure)),
      (r) =>
          emit(state.copyWith(clients: r, clientsStatus: ViewStatus.success)),
    );
  }

  void selectClient(ClientModel client) {
    addressController.text = client.address ?? '';
    emit(state.copyWith(selectedClient: client, status: ViewStatus.initial));
  }

  Future<void> loadTechnicians(String token) async {
    emit(state.copyWith(techniciansStatus: ViewStatus.loading));
    final result = await repository.getTechnicians(token: token);
    result.fold(
      (l) => emit(state.copyWith(techniciansStatus: ViewStatus.failure)),
      (r) => emit(
        state.copyWith(technicians: r, techniciansStatus: ViewStatus.success),
      ),
    );
  }

  void selectTechnician(TechnicianModel technician) {
    if (state.selectedTechnicians.any((e) => e.id == technician.id)) return;

    final updated = List<TechnicianModel>.from(state.selectedTechnicians)
      ..add(technician);
    emit(state.copyWith(selectedTechnicians: updated, status: ViewStatus.initial));
  }

  void removeTechnician(int id) {
    final updated = state.selectedTechnicians.where((e) => e.id != id).toList();
    emit(state.copyWith(selectedTechnicians: updated, status: ViewStatus.initial));
  }

  void addAttachments(List<XFile> files) {
    final updated = List<XFile>.from(state.attachmentFiles)..addAll(files);
    emit(state.copyWith(attachmentFiles: updated, status: ViewStatus.initial));
  }

  void removeAttachment(int index) {
    final updated = List<XFile>.from(state.attachmentFiles)..removeAt(index);
    emit(state.copyWith(attachmentFiles: updated, status: ViewStatus.initial));
  }

  void setTypeId(String? id) {
    emit(state.copyWith(selectedTypeId: id, status: ViewStatus.initial));
  }

  Future<void> createTask(String token) async {
    emit(state.copyWith(status: ViewStatus.loading));
    final validationError = _validate();
    if (validationError != null) {
      emit(
        state.copyWith(
          status: ViewStatus.failure,
          errorMessage: validationError,
        ),
      );
      return;
    }

    final Map<String, String> fields = {
      'client_id': state.selectedClient!.id.toString(),
      'type_id': state.selectedTypeId ?? '1',
      'title_ar': titleArController.text,
      'title_en': titleEnController.text,
      'start_date': startDateController.text,
      'start_time': startTimeController.text,
      'end_time': endTimeController.text,
      'task_building_address': addressController.text,
      'task_building_latitude': latitudeController.text.isEmpty ? "24.7136" : latitudeController.text,
      'task_building_longitude': longitudeController.text.isEmpty ? "46.6753" : longitudeController.text,
      'building_id': '', // Optional
      'details': detailsController.text,
    };

    // Add employees as array fields: employee_ids[]
    for (int i = 0; i < state.selectedTechnicians.length; i++) {
      fields['employee_ids[$i]'] = state.selectedTechnicians[i].id.toString();
    }

    final List<http.MultipartFile> files = [];
    for (var file in state.attachmentFiles) {
      files.add(await http.MultipartFile.fromPath('attachments[]', file.path));
    }

    final result = await repository.createTask(
      token: token,
      fields: fields,
      files: files,
    );

    result.fold(
      (l) => emit(
        state.copyWith(status: ViewStatus.failure, errorMessage: l.message),
      ),
      (r) =>
          emit(state.copyWith(status: ViewStatus.success, createdTaskId: r.id)),
    );
  }

  String? _validate() {
    if (state.selectedClient == null) return AppStrings.instance.errorSelectClient;
    if (titleArController.text.isEmpty) return AppStrings.instance.errorArTitle;
    if (titleEnController.text.isEmpty) return AppStrings.instance.errorEnTitle;
    if (startDateController.text.isEmpty) return AppStrings.instance.errorStartDate;
    if (startTimeController.text.isEmpty) return AppStrings.instance.errorStartTime;
    if (endTimeController.text.isEmpty) return AppStrings.instance.errorEndTime;
    if (state.selectedTechnicians.isEmpty)
      return AppStrings.instance.errorSelectEmployee;
    if (detailsController.text.isEmpty) return AppStrings.instance.errorDetails;
    return null;
  }

  @override
  Future<void> close() {
    titleArController.dispose();
    titleEnController.dispose();
    detailsController.dispose();
    addressController.dispose();
    startDateController.dispose();
    startTimeController.dispose();
    endTimeController.dispose();
    latitudeController.dispose();
    longitudeController.dispose();
    return super.close();
  }
}
