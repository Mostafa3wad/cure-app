import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/features/payment/presentation/cubit/payment_cubit.dart';
import 'package:cure_app/features/payment/presentation/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../widgets/payment_card.dart';
import 'add_new_card_page.dart';

class VisaVersionPage extends StatefulWidget {
  const VisaVersionPage({super.key});

  @override
  State<VisaVersionPage> createState() => _VisaVersionPageState();
}

class _VisaVersionPageState extends State<VisaVersionPage> {
  int selectedIndex = -1;

  @override
  void initState() {
    context.read<PaymentCubit>().getAllCards();
    super.initState();
  }

  Future<void> _navigateToAddCard() async {
    final cubit = context.read<PaymentCubit>();
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BlocProvider.value(
          value: cubit,
          child: const AddNewCardPage(),
        ),
      ),
    );

    // If a card was successfully added, refresh the cards list
    if (result == true) {
      cubit.getAllCards();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Payment Method', style: AppTextStyles.georgiaH3),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 40),
        child: Column(
          children: [
            BlocBuilder<PaymentCubit, PaymentState>(
              builder: (context, state) {
                if (state is CardsLoading) {
                  return const Expanded(
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                if (state is GetCardSuccess) {
                  if (state.cards.isEmpty) {
                    return const Expanded(child: Text(''));
                  }
                  return Expanded(
                    child: ListView.builder(
                      itemCount: state.cards.length,
                      itemBuilder: (context, index) {
                        final card = state.cards[index];
                        return PaymentCard(
                          card: card,
                          maskedNumber: '••• ${card.last3}',
                          isSelected: selectedIndex == index,
                          onSelect: (value) {
                            setState(() {
                              selectedIndex = index;
                            });
                          },
                        );
                      },
                    ),
                  );
                }
                if (state is PaymentError) {
                  return Expanded(child: Center(child: Text(state.message)));
                }
                if (state is DeleteCardSuccess) {
                  return Expanded(
                    child: ListView.builder(
                      itemCount: state.cards.length,
                      itemBuilder: (context, index) {
                        final card = state.cards[index];
                        return PaymentCard(
                          card: card,
                          maskedNumber: '••• ${card.last3}',
                          isSelected: selectedIndex == index,
                          onSelect: (value) {
                            setState(() {
                              selectedIndex = index;
                            });
                          },
                        );
                      },
                    ),
                  );
                }
                if (state is DeleteCardLoading) {
                  return Expanded(
                    child: ListView.builder(
                      itemCount: state.cards.length,
                      itemBuilder: (context, index) {
                        final card = state.cards[index];
                        return PaymentCard(
                          card: card,
                          maskedNumber: '••• ${card.last3}',
                          isSelected: selectedIndex == index,
                          onSelect: (value) {
                            setState(() {
                              selectedIndex = index;
                            });
                          },
                        );
                      },
                    ),
                  );
                }
                return Container();
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 50, left: 16, right: 16),
        child: CustomButton(
          title: "+ Add Card",
          height: 48,
          width: 380,
          textcolor: Colors.white,
          icon: const Icon(Icons.add, color: Colors.white),
          onPressed: _navigateToAddCard,
        ),
      ),
    );
  }
}
