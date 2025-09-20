import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:google_fonts/google_fonts.dart';

class PetSection extends StatelessWidget {
  const PetSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 25),

          // ====== TOP BAR ======
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade400),
              borderRadius: BorderRadius.circular(30),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  // ignore: deprecated_member_use
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 2,
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              children: [
                // 🔽 Ubah jadi tombol toggle menu
                GestureDetector(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                      ),
                      builder: (context) {
                        return Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ListTile(
                              leading: const Icon(Icons.person_outline),
                              title: const Text("Profile"),
                              onTap: () {},
                            ),
                            ListTile(
                              leading: const Icon(Icons.shopping_bag_outlined),
                              title: const Text("My Orders"),
                              onTap: () {},
                            ),
                            ListTile(
                              leading: const Icon(Icons.settings_outlined),
                              title: const Text("Settings"),
                              onTap: () {},
                            ),
                            ListTile(
                              leading: const Icon(
                                Icons.logout,
                                color: Colors.red,
                              ),
                              title: const Text(
                                "Logout",
                                style: TextStyle(color: Colors.red),
                              ),
                              onTap: () {},
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: const Icon(
                    Icons.menu,
                    size: 26,
                    color: Colors.black87,
                  ),
                ),
                const Spacer(),
                Text(
                  "NATUVO",
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w700,
                    fontSize: 20,
                    letterSpacing: 1.2,
                    color: Colors.black87,
                  ),
                ),
                const Spacer(),
                Row(
                  children: const [
                    Icon(Icons.search, size: 26, color: Colors.black87),
                    SizedBox(width: 12),
                    Icon(
                      Icons.shopping_cart_outlined,
                      size: 26,
                      color: Colors.black87,
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 35),

          // ====== CATEGORY TEXT ======
          Text(
            "Pet Shop",
            style: GoogleFonts.poppins(
              color: Colors.green.shade700,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 10),

          // ====== TITLE ======
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              "A pet store provides everything you need",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
              ),
            ),
          ),

          const SizedBox(height: 12),

          // ====== DESCRIPTION ======
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Text(
              "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
              "Ut et massa mi. Aliquam in hendrerit urna. Pellentesque sit amet.",
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.black54,
                height: 1.5,
              ),
            ),
          ),

          const SizedBox(height: 22),

          // ====== BUTTON ======
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 3,
            ),
            onPressed: () {},
            child: Text(
              "Shop Now",
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          const SizedBox(height: 35),

          // ====== PET IMAGES (Burung hadap-hadapan, Dog di tengah bawah) ======
          SizedBox(
            width: double.infinity,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Burung kiri & kanan
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset("assets/images/bird1.png", height: 90),
                    const SizedBox(width: 40),
                    Image.asset("assets/images/bird2.png", height: 90),
                  ],
                ),

                const SizedBox(height: 20),

                // Dog di tengah bawah
                Image.asset("assets/images/dog.png", height: 170),
              ],
            ),
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
