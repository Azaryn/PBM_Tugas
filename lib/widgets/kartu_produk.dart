import 'package:flutter/material.dart';
import 'package:pbm_tugas/models/produk_model.dart';
import 'package:pbm_tugas/utils/color.dart';
import 'package:pbm_tugas/utils/font.dart';

class KartuProduk extends StatelessWidget {
  final ProdukModel produk;

  const KartuProduk({
    super.key,
    required this.produk,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(
          color: Colors.deepOrangeAccent[100]!,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.deepOrangeAccent[100]!,
            offset: const Offset(2, 2),
            blurRadius: 2,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ID
            Text(
              'ID: ${produk.id?.toString() ?? '-'}',
              style: AppFont.poppinsSemiBold(
                fontSize: 14,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 4),

            // Nama
            Text(
              'Nama: ${produk.namaProduk ?? '-'}',
              style: AppFont.poppinsSemiBold(
                fontSize: 14,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 4),

            // Harga
            Text(
              'Harga: ${produk.harga?.toString() ?? '0'}',
              style: AppFont.poppinsSemiBold(
                fontSize: 14,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 4),

            // Deskripsi
            Text(
              'Deskripsi: ${produk.deskripsi ?? '-'}',
              style: AppFont.poppinsSemiBold(
                fontSize: 14,
                color: Colors.black87,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),

            // Created by
            if (produk.createdBy != null) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(
                    Icons.person_outline,
                    size: 14,
                    color: AppColor.FontUtama,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    produk.createdBy!,
                    style: AppFont.poppinsRegular(
                      fontSize: 12,
                      color: AppColor.FontUtama,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
