import 'package:card_scanner/animation/fade_animation.dart';
import 'package:card_scanner/utils/card_input_formatter.dart';
import 'package:card_scanner/utils/month_year_picker.dart';
import 'package:card_scanner/widgets/credit_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class ResultPage extends StatefulWidget {
  final String cardNumber;
  final String expiryDate;

  const ResultPage({
    super.key,
    required this.cardNumber,
    required this.expiryDate,
  });

  @override
  State<ResultPage> createState() => _ResultPageState();
}

class _ResultPageState extends State<ResultPage> {
  late TextEditingController cardController;
  late TextEditingController expiryController;

  static const int animateDelay = 450;

  @override
  void initState() {
    super.initState();

    cardController = TextEditingController(text: widget.cardNumber);
    expiryController = TextEditingController(text: widget.expiryDate);
  }

  @override
  void dispose() {
    cardController.dispose();
    expiryController.dispose();
    super.dispose();
  }

  void onTapExpiryDate() async {
    final result = await showExpiryPicker(context, expiryController.text);
    if (result != null) {
      expiryController.text = result;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
                onPressed: () => Navigator.pop(context),
              ),

              const SizedBox(height: 5),

              /// CARD PREVIEW
              FadeSlideAnimation(
                child: Hero(
                  tag: 'scanner_${widget.hashCode}',
                  child: Material(
                    type: MaterialType.transparency,
                    child: ValueListenableBuilder(
                      valueListenable: cardController,
                      builder: (_, value, __) {
                        return CreditCardWidget(
                          cardNumber: value.text,
                          expiryDate: expiryController.text,
                        );
                      },
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              /// CARD NUMBER
              FadeSlideAnimation(
                delay: const Duration(milliseconds: animateDelay),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Card Number",
                      style: GoogleFonts.montserrat(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 5),
                    TextField(
                      controller: cardController,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(16),
                        CardNumberInputFormatter(),
                      ],
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        hintText: "XXXX XXXX XXXX XXXX",
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              /// EXPIRY DATE
              FadeSlideAnimation(
                delay: const Duration(milliseconds: animateDelay + 50),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Expiry Date",
                      style: GoogleFonts.montserrat(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 5),
                    TextField(
                      controller: expiryController,
                      readOnly: true,
                      onTap: onTapExpiryDate,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        hintText: "MM/YY",
                        suffixIcon: const Icon(Icons.calendar_month),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 50),

              /// BUTTON
              FadeSlideAnimation(
                delay: const Duration(milliseconds: animateDelay + 100),
                child: ElevatedButton(
                  onPressed: () {
                    final card = cardController.text;
                    final expiry = expiryController.text;

                    debugPrint("Card: $card | Expiry: $expiry");
                  },
                  child: const Text("Submit"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
