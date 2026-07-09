import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'detail_page.dart';
import 'history_page.dart';

class HomePageV2 extends StatelessWidget {
  const HomePageV2({super.key});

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
      backgroundColor: const Color(0xfff7f7f7),

      appBar: AppBar(
        backgroundColor: Colors.pink,
        centerTitle: true,
        elevation: 0,

        title: const Text(
          "Outfily Store",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [

          IconButton(

  onPressed: () {

    Navigator.push(

      context,

      MaterialPageRoute(

        builder: (_) => const HistoryPage(),

      ),

    );

  },

  icon: const Icon(

    Icons.person,

    color: Colors.white,

  ),

),
        ],

      ),

      body: StreamBuilder<QuerySnapshot>(

        stream: FirebaseFirestore.instance
            .collection("outfits")
            .snapshots(),

        builder: (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {

            return const Center(
              child: CircularProgressIndicator(),
            );

          }

          if (snapshot.hasError) {

            return Center(
              child: Text(snapshot.error.toString()),
            );

          }

          if (!snapshot.hasData ||
              snapshot.data!.docs.isEmpty) {

            return const Center(
              child: Text("Belum ada outfit"),
            );

          }

          final outfits = snapshot.data!.docs;

          return LayoutBuilder(

            builder: (context, constraints) {

              int crossAxisCount = 1;

              if (constraints.maxWidth > 900) {

                crossAxisCount = 3;

              } else if (constraints.maxWidth > 600) {

                crossAxisCount = 2;

              }

              return SingleChildScrollView(

                child: Padding(

                  padding: const EdgeInsets.all(20),

                  child: Column(

                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [

                      Container(

                        height: 170,

                        width: double.infinity,

                        decoration: BoxDecoration(

                          color: Colors.pink.shade100,

                          borderRadius:
                              BorderRadius.circular(20),

                        ),

                        child: const Center(

                          child: Text(

                            "✨ Temukan Outfit\nTerbaikmu ✨",

                            textAlign: TextAlign.center,

                            style: TextStyle(

                              fontSize: 28,

                              fontWeight: FontWeight.bold,

                            ),

                          ),

                        ),

                      ),

                      const SizedBox(height: 30),

                      const Text(

                        "Outfit Populer",

                        style: TextStyle(

                          fontSize: 24,

                          fontWeight: FontWeight.bold,

                        ),

                      ),

                      const SizedBox(height: 20),

                      GridView.builder(

                        shrinkWrap: true,

                        physics:
                            const NeverScrollableScrollPhysics(),

                        itemCount: outfits.length,

                        gridDelegate:

                            SliverGridDelegateWithFixedCrossAxisCount(

                          crossAxisCount: crossAxisCount,

                          crossAxisSpacing: 20,

                          mainAxisSpacing: 20,

                          childAspectRatio: 0.67,

                        ),

                        itemBuilder: (context, index) {

                          final data =
                              outfits[index].data()
                                  as Map<String, dynamic>;
                                                            return Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.08),
                                  blurRadius: 8,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),

                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,

                              children: [

                                Expanded(
                                  flex: 6,

                                  child: ClipRRect(
                                    borderRadius:
                                        const BorderRadius.only(
                                      topLeft: Radius.circular(20),
                                      topRight: Radius.circular(20),
                                    ),

                                    child: Image.asset(
                                      "assets/images/${data['gambar']}",
                                      width: double.infinity,
                                      fit: BoxFit.cover,

                                      errorBuilder:
                                          (context, error, stackTrace) {
                                        return Container(
                                          color: Colors.grey.shade300,
                                          child: const Center(
                                            child: Icon(
                                              Icons.broken_image,
                                              size: 45,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ),

                                Expanded(
                                  flex: 5,

                                  child: Padding(
                                    padding: const EdgeInsets.all(12),

                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,

                                      children: [

                                        Text(
                                          data['nama'] ?? "-",
                                          maxLines: 2,
                                          overflow:
                                              TextOverflow.ellipsis,

                                          style: const TextStyle(
                                            fontWeight:
                                                FontWeight.bold,
                                            fontSize: 16,
                                          ),
                                        ),

                                        const SizedBox(height: 6),

                                        Text(
                                          formatHarga(data['harga']),
                                          style: const TextStyle(
                                            color: Colors.pink,
                                            fontWeight:
                                                FontWeight.bold,
                                            fontSize: 16,
                                          ),
                                        ),

                                        const SizedBox(height: 8),

                                        Container(
                                          padding:
                                              const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 5,
                                          ),

                                          decoration: BoxDecoration(
                                            color:
                                                Colors.green.shade100,
                                            borderRadius:
                                                BorderRadius.circular(20),
                                          ),

                                          child: Text(
                                            data['status'] ?? "-",
                                            style: const TextStyle(
                                              color: Colors.green,
                                              fontWeight:
                                                  FontWeight.bold,
                                            ),
                                          ),
                                        ),

                                        const Spacer(),

                                        SizedBox(
                                          width: double.infinity,

                                          child: ElevatedButton(

                                            style:
                                                ElevatedButton.styleFrom(
                                              backgroundColor:
                                                  Colors.pink,
                                              shape:
                                                  RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        12),
                                              ),
                                            ),

                                            onPressed: () {

                                              Navigator.push(

                                                context,

                                                MaterialPageRoute(

                                                  builder: (_) => DetailPage(
                                                    data: data,
                                                  ),

                                                ),

                                              );

                                            },

                                             

                                            

                                            child: const Text(
                                              "Lihat Detail",
                                              style: TextStyle(
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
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