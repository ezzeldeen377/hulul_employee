
class ContractModel {
  final String title;
  final String imageUrl;
  final bool? isDamaged;
  final bool? isReturned;

  const ContractModel({required this.title, required this.imageUrl,this.isDamaged=false,this.isReturned=false});

  ContractModel copyWith({
    String? title,
    String? imageUrl,
    bool? isDamaged,
    bool? isReturned,
  }) {
    return ContractModel(
      title: title ?? this.title,
      imageUrl: imageUrl ?? this.imageUrl,
      isDamaged: isDamaged ?? this.isDamaged,
      isReturned: isReturned?? this.isReturned,
    );
  }
}