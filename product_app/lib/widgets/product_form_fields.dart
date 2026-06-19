import 'package:flutter/material.dart';

class ProductFormFields extends StatelessWidget {
  const ProductFormFields({
    super.key,
    required this.titleController,
    required this.priceController,
    required this.descriptionController,
    required this.thumbnailController,
    required this.stockController,
    required this.ratingController,
    required this.categoryController,
  });

  final TextEditingController titleController;
  final TextEditingController priceController;
  final TextEditingController descriptionController;
  final TextEditingController thumbnailController;
  final TextEditingController stockController;
  final TextEditingController ratingController;
  final TextEditingController categoryController;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextFormField(
          controller: titleController,
          decoration: const InputDecoration(labelText: 'Título'),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Informe o título do produto';
            }
            return null;
          },
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: priceController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(labelText: 'Preço'),
          validator: (value) {
            final parsed = double.tryParse((value ?? '').replaceAll(',', '.'));
            if (parsed == null || parsed < 0) {
              return 'Informe um preço válido';
            }
            return null;
          },
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: descriptionController,
          minLines: 3,
          maxLines: 5,
          decoration: const InputDecoration(labelText: 'Descrição'),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Informe a descrição';
            }
            return null;
          },
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: thumbnailController,
          decoration:
              const InputDecoration(labelText: 'URL da imagem (opcional)'),
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: stockController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Estoque'),
          validator: (value) {
            final parsed = int.tryParse(value ?? '');
            if (parsed == null || parsed < 0) {
              return 'Informe um valor de estoque válido';
            }
            return null;
          },
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: ratingController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(labelText: 'Avaliação'),
          validator: (value) {
            final parsed = double.tryParse((value ?? '').replaceAll(',', '.'));
            if (parsed == null || parsed < 0 || parsed > 5) {
              return 'Informe uma avaliação válida (0-5)';
            }
            return null;
          },
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: categoryController,
          decoration: const InputDecoration(labelText: 'Categoria'),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Informe a categoria';
            }
            return null;
          },
        ),
      ],
    );
  }
}
