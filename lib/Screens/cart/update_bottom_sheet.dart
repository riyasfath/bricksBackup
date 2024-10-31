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
    var screenSize = MediaQuery.of(context).size;
    var width = screenSize.width;
    var height = screenSize.height;
    int selectedQuantity = 1;

    return Padding(
      padding: EdgeInsets.only(
        left: 18.0,
        right: 18.0,
        top: 18.0,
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
          SizedBox(
            height: height * 0.02,
          ),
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
          SizedBox(
            height: height * 0.01,
          ),
          Column(
            children: List.generate(5, (index) {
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Appcolors.pureWhite,
                    side: const BorderSide(color: Appcolors.black),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  child: const Text(
                    "Cancel",
                    style: TextStyle(
                      color: Appcolors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: width * 0.02,
              ),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    onUpdate(selectedQuantity);
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Appcolors.forestGreen,
                    side: const BorderSide(color: Appcolors.forestGreen),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  child: const Text(
                    "Update",
                    style: TextStyle(
                      color: Appcolors.pureWhite,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: height * 0.01,
          ),
        ],
      ),
    );
  }
}
