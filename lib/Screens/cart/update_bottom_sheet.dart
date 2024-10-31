import 'package:bricksnmix/generated/appColors.dart';
import 'package:flutter/material.dart';

class UpdateBottomSheet extends StatelessWidget {
  final TextEditingController dialogController;
  final Function(int) onUpdate;

  const UpdateBottomSheet({
    super.key,
    required this.dialogController,
    required this.onUpdate,
  });

  @override
  Widget build(BuildContext context) {
    int selectedQuantity = 1;

    return Padding(
      padding: EdgeInsets.only(
        left: 20.0,
        right: 20.0,
        top: 20.0,
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            "Enter Quantity",
            style: TextStyle(
              fontSize: 18.0,
              fontWeight: FontWeight.bold,
              color: Appcolors.black,
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: dialogController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: "Enter quantity",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
                borderSide: const BorderSide(color: Colors.green),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
                borderSide: const BorderSide(color: Colors.green),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
                borderSide: const BorderSide(color: Colors.green, width: 2),
              ),
            ),
            onChanged: (value) {
              selectedQuantity = int.tryParse(value) ?? selectedQuantity;
            },
          ),
          const SizedBox(height: 20),
          Column(
            children: List.generate(10, (index) {
              final value = index + 1;
              return ListTile(
                title: Text(
                  value.toString(),
                  style: TextStyle(
                    color:
                        selectedQuantity == value ? Colors.green : Colors.black,
                  ),
                ),
                selected: selectedQuantity == value,
                selectedTileColor: Colors.green.withOpacity(0.2),
                onTap: () {
                  selectedQuantity = value;
                  dialogController.text = value.toString();
                },
              );
            }),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("Cancel"),
              ),
              TextButton(
                onPressed: () {
                  onUpdate(selectedQuantity);
                  Navigator.pop(context);
                },
                child: const Text(
                  "Update",
                  style: TextStyle(color: Appcolors.black),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
