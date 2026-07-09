import 'package:flutter/material.dart';
import 'booking_page.dart';

class DetailPage extends StatelessWidget {
  final Map<String, dynamic> data;

  const DetailPage({
    super.key,
    required this.data,
  });

  String formatHarga(dynamic harga) {
    if (harga == null) return "Rp0";

    final number = int.tryParse(harga.toString()) ?? 0;

    String result = number.toString();

    result = result.replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (match) => "${match[1]}.",
    );

    return "Rp$result";
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(

        backgroundColor: Colors.pink,

        title: const Text(
          "Detail Outfit",
          style: TextStyle(
            color: Colors.white,
          ),
        ),

        centerTitle: true,

        iconTheme: const IconThemeData(
          color: Colors.white,
        ),

      ),

      body: SingleChildScrollView(

        child: Column(

          children: [

            Image.asset(

              "assets/images/${data['gambar']}",

              width: double.infinity,

              height: 330,

              fit: BoxFit.cover,

            ),

            Padding(

              padding: const EdgeInsets.all(20),

              child: Column(

                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Text(

                    data['nama'],

                    style: const TextStyle(

                      fontSize: 28,

                      fontWeight: FontWeight.bold,

                    ),

                  ),

                  const SizedBox(height: 15),

                  Text(

                    formatHarga(data['harga']),

                    style: const TextStyle(

                      color: Colors.pink,

                      fontWeight: FontWeight.bold,

                      fontSize: 24,

                    ),

                  ),

                  const SizedBox(height: 25),

                  const Text(

                    "Informasi Outfit",

                    style: TextStyle(

                      fontWeight: FontWeight.bold,

                      fontSize: 20,

                    ),

                  ),

                  const SizedBox(height: 15),
                                    Row(
                    children: [

                      const Icon(
                        Icons.category,
                        color: Colors.pink,
                      ),

                      const SizedBox(width: 10),

                      Text(
                        data['kategori'] ?? "-",
                        style: const TextStyle(fontSize: 18),
                      ),

                    ],
                  ),

                  const SizedBox(height: 15),

                  Row(
                    children: [

                      const Icon(
                        Icons.straighten,
                        color: Colors.pink,
                      ),

                      const SizedBox(width: 10),

                      Text(
                        "Ukuran : ${data['ukuran']}",
                        style: const TextStyle(fontSize: 18),
                      ),

                    ],
                  ),

                  const SizedBox(height: 15),

                  Row(
                    children: [

                      const Icon(
                        Icons.palette,
                        color: Colors.pink,
                      ),

                      const SizedBox(width: 10),

                      Text(
                        "Warna : ${data['warna']}",
                        style: const TextStyle(fontSize: 18),
                      ),

                    ],
                  ),

                  const SizedBox(height: 15),

                  Row(
                    children: [

                      const Icon(
                        Icons.check_circle,
                        color: Colors.green,
                      ),

                      const SizedBox(width: 10),

                      Text(
                        data['status'],
                        style: const TextStyle(
                          color: Colors.green,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                    ],
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    "Deskripsi",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    data['deskripsi'],
                    style: const TextStyle(
                      fontSize: 17,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 35),

                  SizedBox(

                    width: double.infinity,

                    height: 55,

                    child: ElevatedButton(

                      style: ElevatedButton.styleFrom(

                        backgroundColor: Colors.pink,

                        shape: RoundedRectangleBorder(

                          borderRadius:
                              BorderRadius.circular(15),

                        ),

                      ),

                      onPressed: () {

                              Navigator.push(

                                context,

                                MaterialPageRoute(

                                  builder: (_) => BookingPage(
                                    data: data,
                                  ),

                                ),

                              );

                            },
                        
                          
                    
                        

                        // Booking nanti di sini

                     

                      child: const Text(

                        "SEWA SEKARANG",

                        style: TextStyle(

                          color: Colors.white,

                          fontSize: 18,

                          fontWeight: FontWeight.bold,

                        ),

                      ),

                    ),

                  ),

                ],

              ),

            ),

          ],

        ),

      ),

    );

  }

}