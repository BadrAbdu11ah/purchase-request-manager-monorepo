import 'package:flutter/material.dart';
import 'package:purchase_request_manager/model/order/order_detail_model.dart';
import 'package:purchase_request_manager/model/order/order_model.dart';

class OrderDetailsForm extends StatelessWidget {
  final OrderModel orderDetails;
  const OrderDetailsForm({super.key, required this.orderDetails});

  @override
  Widget build(BuildContext context) {
    final detailsList = orderDetails.details;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildOrderHeaderCard(orderDetails),
            const Divider(height: 30, thickness: 1.2),
            const Text(
              "الأصناف المطلوبة:",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 10),
            _buildOrderDetailsList(detailsList),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderHeaderCard(OrderModel order) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "رقم الطلب: #${order.id == 0 ? 'غير متوفر' : order.id}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildOrderInfoRow("المسؤول:", order.user?.name ?? 'غير معروف'),
            const SizedBox(height: 8),
            _buildOrderInfoRow(
              "التاريخ:",
              order.createdAt.isNotEmpty && order.createdAt.length >= 10
                  ? order.createdAt.substring(0, 10)
                  : 'غير متوفر',
            ),
            const SizedBox(height: 8),
            _buildOrderInfoRow(
              "الحالة:",
              order.status.isEmpty ? 'قيد المعالجة' : order.status,
            ),
            const SizedBox(height: 8),
            _buildOrderInfoRow(
              "السعر الإجمالي المقدر:",
              "${order.totalEstimatedPrice} SAR (${((order.totalEstimatedPrice) / 3.75).toStringAsFixed(2)} \$)",
            ),
            if (order.notes.isNotEmpty) ...[
              const SizedBox(height: 8),
              _buildOrderInfoRow("ملاحظات:", order.notes),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildOrderInfoRow(String label, String value) {
    return Row(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: Colors.black87,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(fontSize: 14, color: Colors.black54),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildOrderDetailsList(List<OrderDetailModel> detailsList) {
    if (detailsList.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Text(
            "لا توجد أصناف في هذا الطلب",
            style: TextStyle(color: Colors.grey),
          ),
        ),
      );
    }
    return Column(
      children: List.generate(detailsList.length, (index) {
        final detail = detailsList[index];
        return _buildDetailItem(detail, index);
      }),
    );
  }

  Widget _buildDetailItem(OrderDetailModel detail, int index) {
    final productName = detail.product?.name ?? 'منتج غير معروف';
    final quantity = detail.quantity.toInt();
    final price = detail.product?.price ?? 0;
    final productId = detail.productId;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    "${index + 1}. $productName",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              "رقم المنتج: $productId",
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "الكمية: $quantity وحدة",
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  "السعر: $price SAR (${(price / 3.75).toStringAsFixed(2)} \$)",
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
