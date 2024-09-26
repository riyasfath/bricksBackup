// const int totalStock = 50; // Total available stock
// int itemCount = 3; // This is the current count; you might need to update this based on user actions

// // Check if the item count exceeds available stock
// String stockMessage;
// if (itemCount > totalStock) {
//   stockMessage = "Only $totalStock stock available"; // Message for exceeding quantity
// } else {
//   stockMessage = "$itemCount"; // Display current item count
// }

// // Inside your widget where you display the item count
// Container(
//   margin: const EdgeInsets.symmetric(horizontal: 3),
//   padding: const EdgeInsets.symmetric(
//     horizontal: 3,
//     vertical: 2,
//   ),
//   decoration: BoxDecoration(
//     borderRadius: BorderRadius.circular(3),
//     color: Appcolors.pureWhite,
//   ),
//   child: const Stack(
//     children: [
//       Align(
//         alignment: FractionalOffset.center,
//         child: Text(
//           stockMessage, // Use the stock message instead of the fixed '3'
//           style: TextStyle(
//             color: Appcolors.black,
//             fontSize: 16,
//           ),
//         ),
//       ),
//     ],
//   ),
// ),
