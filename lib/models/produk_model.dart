class ProdukModel {
  final int? id;
  final String? namaProduk;
  final int? harga;
  final String? deskripsi;
  final String? createdBy;
  final String? createdAt;
  final String? updatedAt;

  ProdukModel({
    this.id,
    this.namaProduk,
    this.harga,
    this.deskripsi,
    this.createdBy,
    this.createdAt,
    this.updatedAt,
  });

  factory ProdukModel.fromJson(Map<String, dynamic> json) {
    return ProdukModel(
      id: json['id'],
      namaProduk: json['name'],
      harga: json['price'] is int ? json['price']
          : double.tryParse(json['price'].toString())?.toInt() ?? 0,
      deskripsi: json['description'],
      createdBy: json['created_by'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': namaProduk,
      'price': harga,
      'description': deskripsi,
    };
  }
}
