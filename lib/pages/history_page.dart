import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_page.dart';


class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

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
  appBar: AppBar(
    title: const Text(
      "Riwayat Booking",
      style: TextStyle(color: Colors.white),
    ),
    backgroundColor: Colors.pink,
    iconTheme: const IconThemeData(
      color: Colors.white,
    ),

    actions: [
      IconButton(
        icon: const Icon(Icons.logout),
        onPressed: () async {
          final prefs = await SharedPreferences.getInstance();
          await prefs.remove("email");

          if (!context.mounted) return;

          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (_) => const LoginPage(),
            ),
            (route) => false,
          );
        },
      ),
    ],
  ),

  body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("orders")
            .orderBy(
              "created_at",
              descending: true,
            )
            .snapshots(),
                    builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {

            return const Center(

              child: CircularProgressIndicator(),

            );

          }

          if (!snapshot.hasData ||

              snapshot.data!.docs.isEmpty) {

            return const Center(

              child: Text(

                "Belum ada riwayat booking",

                style: TextStyle(

                  fontSize: 18,

                ),

              ),

            );

          }

          final orders = snapshot.data!.docs;

          return ListView.builder(

            padding: const EdgeInsets.all(16),

            itemCount: orders.length,

            itemBuilder: (context, index) {

              final data =

                  orders[index].data()

                      as Map<String, dynamic>;

              return Card(

                margin:

                    const EdgeInsets.only(

                  bottom: 15,

                ),

                elevation: 3,

                shape:

                    RoundedRectangleBorder(

                  borderRadius:

                      BorderRadius.circular(15),

                ),

                child: ListTile(

                  leading: CircleAvatar(

                    backgroundColor:

                        Colors.pink.shade100,

                    child: const Icon(

                      Icons.shopping_bag,

                      color: Colors.pink,

                    ),

                  ),

                  title: Text(

                    data["nama_outfit"] ??

                        "-",

                    style:

                        const TextStyle(

                      fontWeight:

                          FontWeight.bold,

                    ),

                  ),

                  subtitle: Column(

                    crossAxisAlignment:

                        CrossAxisAlignment.start,

                    children: [

                      const SizedBox(

                        height: 8,

                      ),

                      Text(

                        "Penyewa : ${data["nama_penyewa"]}",

                      ),

                      Text(

                        "Tanggal : ${data["tanggal_sewa"]}",

                      ),

                      Text(

                        "Lama : ${data["lama_sewa"]} Hari",

                      ),

                      Text(

                        "Harga : ${formatHarga(data["harga"])}",

                      ),

                      const SizedBox(

                        height: 8,

                      ),

                      Container(

                        padding:

                            const EdgeInsets.symmetric(

                          horizontal: 12,

                          vertical: 6,

                        ),

                        decoration:

                            BoxDecoration(

                          color: Colors.green

                              .shade100,

                          borderRadius:

                              BorderRadius.circular(

                            20,

                          ),

                        ),

                        child: Text(

                          data["status"],

                          style:

                              const TextStyle(

                            color: Colors.green,

                            fontWeight:

                                FontWeight.bold,

                          ),

                        ),

                      ),

                    ],

                  ),

                ),

              );

            },

          );

        },

      ),

    );

  }

}