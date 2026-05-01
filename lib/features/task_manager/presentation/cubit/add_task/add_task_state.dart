import 'package:hulul_employee/core/constants/enums.dart';
import 'package:hulul_employee/features/task_manager/data/models/client_model.dart';
import 'package:hulul_employee/features/task_manager/data/models/technician_model.dart';
import 'package:image_picker/image_picker.dart';

class AddTaskState {
  final ViewStatus status;
  final String? errorMessage;
  final int? createdTaskId;

  // Form Data
  final List<ClientModel> clients;
  final ClientModel? selectedClient;
  final ViewStatus clientsStatus;

  final List<TechnicianModel> technicians;
  final List<TechnicianModel> selectedTechnicians;
  final ViewStatus techniciansStatus;

  final List<XFile> attachmentFiles;
  final String? selectedTypeId;

  const AddTaskState({
    this.status = ViewStatus.initial,
    this.errorMessage,
    this.createdTaskId,
    this.clients = const [],
    this.selectedClient,
    this.clientsStatus = ViewStatus.initial,
    this.technicians = const [],
    this.selectedTechnicians = const [],
    this.techniciansStatus = ViewStatus.initial,
    this.attachmentFiles = const [],
    this.selectedTypeId,
  });

  AddTaskState copyWith({
    ViewStatus? status,
    String? errorMessage,
    int? createdTaskId,
    List<ClientModel>? clients,
    ClientModel? selectedClient,
    ViewStatus? clientsStatus,
    List<TechnicianModel>? technicians,
    List<TechnicianModel>? selectedTechnicians,
    ViewStatus? techniciansStatus,
    List<XFile>? attachmentFiles,
    String? selectedTypeId,
  }) {
    return AddTaskState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      createdTaskId: createdTaskId ?? this.createdTaskId,
      clients: clients ?? this.clients,
      selectedClient: selectedClient ?? this.selectedClient,
      clientsStatus: clientsStatus ?? this.clientsStatus,
      technicians: technicians ?? this.technicians,
      selectedTechnicians: selectedTechnicians ?? this.selectedTechnicians,
      techniciansStatus: techniciansStatus ?? this.techniciansStatus,
      attachmentFiles: attachmentFiles ?? this.attachmentFiles,
      selectedTypeId: selectedTypeId ?? this.selectedTypeId,
    );
  }
}
