import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../widgets/custom_gradient_bg.dart';
import '../../widgets/ticket_card.dart';
import 'package:google_fonts/google_fonts.dart';

class TicketListScreen extends StatefulWidget {
  const TicketListScreen({super.key});

  @override
  State<TicketListScreen> createState() => _TicketListScreenState();
}

class _TicketListScreenState extends State<TicketListScreen> {
  final _supabase = Supabase.instance.client;

  @override
  Widget build(BuildContext context) {
    final userId = _supabase.auth.currentUser?.id;

    return CustomGradientBg(
      child: Column(
        children: [
          const SizedBox(height: 60),
          Text(
            "SAFARI",
            style: GoogleFonts.monoton(fontSize: 45, color: Colors.white),
          ),
          Expanded(
            child: FutureBuilder(
              future: _supabase
                  .from('tickets')
                  .select('*, trajet(*)')
                  .eq('profil_id', userId!),
              builder: (context, AsyncSnapshot snapshot) {
                if (!snapshot.hasData)
                  return const Center(
                    child: CircularProgressIndicator(color: Colors.white),
                  );

                final tickets = snapshot.data as List;

                if (tickets.isEmpty)
                  return const Center(
                    child: Text(
                      "Aucun ticket acheté",
                      style: TextStyle(color: Colors.white),
                    ),
                  );

                return PageView.builder(
                  controller: PageController(viewportFraction: 0.85),
                  itemCount: tickets.length,
                  itemBuilder: (context, index) {
                    return TicketCard(ticketData: tickets[index]);
                  },
                );
              },
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(bottom: 40),
            child: Text(
              "Il faut swiper la carte pour voir un autre ticket !",
              style: TextStyle(color: Colors.white70),
            ),
          ),
        ],
      ),
    );
  }
}
