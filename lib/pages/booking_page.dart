import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class BookingPage extends StatefulWidget {

  final Map<String, dynamic> data;

  const BookingPage({
    super.key,
    required this.data,
  });

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {

  final namaController = TextEditingController();

  final emailController = TextEditingController();

  final teleponController = TextEditingController();

  final tanggalController = TextEditingController();

  final lamaController = TextEditingController();

  bool loading = false;

  Future<void> simpanBooking() async {

    setState(() {
      loading = true;
    });

    await FirebaseFirestore.instance
        .collection("orders")
        .add({

      "nama_penyewa": namaController.text,

      "email": emailController.text,

      "telepon": teleponController.text,

      "tanggal_sewa": tanggalController.text,

      "lama_sewa": lamaController.text,

      "nama_outfit": widget.data["nama"],

      "harga": widget.data["harga"],

      "status": "Menunggu",

      "created_at": Timestamp.now(),

    });

    setState(() {
      loading = false;
    });

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(

      const SnackBar(

        content: Text(
          "Booking berhasil dibuat 🎉",
        ),

      ),

    );

    Navigator.pop(context);

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        backgroundColor: Colors.pink,

        title: const Text(
          "Booking Outfit",
          style: TextStyle(
            color: Colors.white,
          ),
        ),

        iconTheme:
            const IconThemeData(
          color: Colors.white,
        ),

      ),

      body: SingleChildScrollView(

        padding:
            const EdgeInsets.all(20),

        child: Column(

          children: [

            TextField(

              controller: namaController,

              decoration:
                  const InputDecoration(

                labelText: "Nama",

              ),

            ),

            const SizedBox(height: 15),

            TextField(

              controller: emailController,

              decoration:
                  const InputDecoration(

                labelText: "Email",

              ),

            ),

            const SizedBox(height: 15),
                        TextField(

              controller: teleponController,

              keyboardType: TextInputType.phone,

              decoration: const InputDecoration(

                labelText: "Nomor HP",

              ),

            ),

            const SizedBox(height: 15),

            TextField(

              controller: tanggalController,

              decoration: const InputDecoration(

                labelText: "Tanggal Sewa",

                hintText: "Contoh : 15 Juli 2026",

              ),

            ),

            const SizedBox(height: 15),

            TextField(

              controller: lamaController,

              keyboardType: TextInputType.number,

              decoration: const InputDecoration(

                labelText: "Lama Sewa (Hari)",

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
                        BorderRadius.circular(12),

                  ),

                ),

                onPressed: loading
                    ? null
                    : () {

                        if (namaController.text.isEmpty ||
                            emailController.text.isEmpty ||
                            teleponController.text.isEmpty ||
                            tanggalController.text.isEmpty ||
                            lamaController.text.isEmpty) {

                          ScaffoldMessenger.of(context)
                              .showSnackBar(

                            const SnackBar(

                              content: Text(
                                "Semua data harus diisi.",
                              ),

                            ),

                          );

                          return;

                        }

                        simpanBooking();

                      },

                child: loading

                    ? const CircularProgressIndicator(
                        color: Colors.white,
                      )

                    : const Text(

                        "KONFIRMASI BOOKING",

                        style: TextStyle(

                          color: Colors.white,

                          fontWeight: FontWeight.bold,

                          fontSize: 18,

                        ),

                      ),

              ),

            ),

          ],

        ),

      ),

    );

  }

}