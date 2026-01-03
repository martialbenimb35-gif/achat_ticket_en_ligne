import 'package:achat_billet/screens/home/payment_screen.dart';
import 'package:achat_billet/screens/tickets/ticket_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

// 1. Le peintre pour tes pointillés (Design Enseignant)
class DottedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF44388C)
      ..strokeWidth = 2;
    for (double i = 0; i < size.width; i += 7) {
      canvas.drawCircle(Offset(i, 0), 2, paint);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class ReservationScreen extends StatefulWidget {
  const ReservationScreen({super.key});
  @override
  State<ReservationScreen> createState() => _ReservationScreenState();
}

class _ReservationScreenState extends State<ReservationScreen> {
  String _nomPassager = "";
  String? _selectedDepart;
  String? _selectedArrivee;
  double _prix = 0.0;
  String _heure = "10 h 00";
  final TextEditingController _nomController = TextEditingController();

  void _getTrajetInfos() async {
    if (_selectedDepart != null && _selectedArrivee != null) {
      final data = await Supabase.instance.client
          .from('trajets')
          .select()
          .eq('depart', _selectedDepart!)
          .eq('arrivee', _selectedArrivee!)
          .maybeSingle();

      if (data != null) {
        setState(() {
          _prix = (data['prix'] as num).toDouble();
          _heure = data['heure_depart']
              .toString()
              .substring(0, 5)
              .replaceFirst(':', ' h ');
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 220,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFF25E7A), Color(0xFF44388C)],
                  begin: Alignment.topCenter,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(50),
                  bottomRight: Radius.circular(50),
                ),
              ),
              child: Center(
                child: Text(
                  "SAFARI",
                  style: GoogleFonts.monoton(
                    // Utilisation directe de la police Monoton
                    fontSize: 45,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            Transform.translate(
              offset: const Offset(0, -40),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  elevation: 5,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        const Text(
                          "Reservation",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Icon(
                          Icons.directions_bus,
                          color: Color(0xFF44388C),
                          size: 30,
                        ),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildCityDrop(_selectedDepart, "BUNIA", (val) {
                              setState(() => _selectedDepart = val);
                              _getTrajetInfos();
                            }),
                            SizedBox(
                              width: 50,
                              child: CustomPaint(painter: DottedLinePainter()),
                            ),
                            _buildCityDrop(_selectedArrivee, "ARU", (val) {
                              setState(() => _selectedArrivee = val);
                              _getTrajetInfos();
                            }),
                          ],
                        ),

                        const SizedBox(height: 20),
                        Text(
                          "Heure de départ : $_heure",
                          style: const TextStyle(color: Colors.grey),
                        ),
                        Text(
                          "Montant à payer : $_prix \$",
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF44388C),
                          ),
                        ),

                        const SizedBox(height: 15),
                        TextField(
                          decoration: const InputDecoration(
                            labelText: "Nom du passager",
                            prefixIcon: Icon(Icons.person),
                          ),
                          onChanged: (value) {
                            _nomPassager = value;
                          },
                        ),
                        const SizedBox(height: 25),
                        // DANS reservation_screen.dart
                        // DANS reservation_screen.dart
                        ElevatedButton(
                          onPressed: () {
                            // On vérifie que rien n'est vide avant de partir
                            if (_prix > 0 &&
                                _selectedDepart != null &&
                                _selectedArrivee != null) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => PaymentScreen(
                                    montant: _prix,
                                    nomPassager: _nomPassager, // <--- IMPORTANT
                                    depart: _selectedDepart!, // <--- IMPORTANT
                                    arrivee:
                                        _selectedArrivee!, // <--- IMPORTANT
                                  ),
                                ),
                              );
                            }
                          },
                          child: const Text("RESERVER"),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: const Color(0xFF44388C),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed, // Garde les labels visibles
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: "Acceuil",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list_alt_rounded),
            label: "Billets",
          ),
        ],
        onTap: (index) {
          if (index == 0) {
            // On reste ici mais on reset les champs
            setState(() {
              _selectedDepart = null;
              _selectedArrivee = null;
              _prix = 0.0;
            });
          } else if (index == 1) {
            if (index == 1) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TicketListScreen(),
                ),
              );
            }
          }
        },
      ),
    );
  }

  Widget _buildCityDrop(
    String? currentVal,
    String hint,
    Function(String?) onChanged,
  ) {
    return DropdownButton<String>(
      value: currentVal,
      hint: Text(hint),
      items: [
        "BUNIA",
        "ARU",
        "MAHAGI",
        "BENI",
      ].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
      onChanged: onChanged,
    );
  }
}
