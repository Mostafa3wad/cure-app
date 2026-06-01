import 'package:cure_app/core/theme/app_colours.dart';
import 'package:cure_app/core/theme/app_text_styles.dart';
import 'package:cure_app/core/constants/app_assets.dart';
import 'package:cure_app/core/utils/app_dialogs.dart';
import 'package:cure_app/core/utils/validators.dart';
import 'package:cure_app/features/payment/domain/entities/add_card_entity.dart';
import 'package:cure_app/features/payment/presentation/cubit/payment_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../widgets/custom_button.dart';
import 'package:u_credit_card/u_credit_card.dart';

class AddNewCardPage extends StatefulWidget {
  const AddNewCardPage({super.key});

  @override
  State<AddNewCardPage> createState() => _AddNewCardPageState();
}

class _AddNewCardPageState extends State<AddNewCardPage> {
  final TextEditingController cardHolderNameController =
      TextEditingController();
  final TextEditingController cardNumberController = TextEditingController();
  final TextEditingController expiryMonthController = TextEditingController();
  final TextEditingController expiryYearController = TextEditingController();
  final TextEditingController cvvController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    cardHolderNameController.dispose();
    cardNumberController.dispose();
    expiryMonthController.dispose();
    expiryYearController.dispose();
    cvvController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add New Card', style: AppTextStyles.georgiaH3),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Column(
                  children: [
                    CreditCardUi(
                      cardHolderFullName: cardHolderNameController.text.isEmpty
                          ? 'Mostafa'
                          : cardHolderNameController.text,
                      cardNumber: cardNumberController.text.isEmpty
                          ? '0000 0000 0000 0000'
                          : cardNumberController.text,
                      validThru:
                          (expiryMonthController.text.isNotEmpty &&
                              expiryYearController.text.isNotEmpty)
                          ? '${expiryMonthController.text}/${expiryYearController.text}'
                          : '00/00',
                      topLeftColor: Colors.blue,
                      bottomRightColor: Colors.blueAccent,
                      cardProviderLogo: cardNumberController.text.isEmpty
                          ? Image.asset(AppAssets.visa, width: 40)
                          : cardNumberController.text[0] == '4'
                          ? Image.asset(AppAssets.visa, width: 40)
                          : Image.asset(AppAssets.mastercard, width: 40),
                    ),
                    SizedBox(height: 25.h),
                    Form(
                      key: formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Cardholder Name",
                            style: AppTextStyles.montserratSmallCaption
                                .copyWith(color: AppColours.grey),
                          ),
                          SizedBox(height: 8.h),
                          CustomTextField(
                            hintText: "Cardholder Name",
                            controller: cardHolderNameController,
                            keyboardType: TextInputType.name,
                            radius: 9.r,
                            validator: (value) =>
                                Validators.validateCardHolder(value),
                            onChanged: (_) => setState(() {}),
                            textInputAction: TextInputAction.next,
                          ),
                          SizedBox(height: 16.h),

                          Text(
                            "Card Number",
                            style: AppTextStyles.montserratSmallCaption
                                .copyWith(color: AppColours.grey),
                          ),
                          SizedBox(height: 8.h),
                          CustomTextField(
                            hintText: "4242 4242 4242 4242",
                            controller: cardNumberController,
                            radius: 9.r,
                            keyboardType: TextInputType.number,
                            textInputAction: TextInputAction.next,
                            validator: (value) =>
                                Validators.validateCardNumber(value),
                            maxLength: 16,
                            onChanged: (_) => setState(() {}),
                          ),
                          SizedBox(height: 16.h),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              // 🔸 Expiry Date
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Expiry Date",
                                    style: AppTextStyles.montserratSmallCaption
                                        .copyWith(color: AppColours.grey),
                                  ),
                                  SizedBox(height: 8.h),
                                  Row(
                                    children: [
                                      SizedBox(
                                        width: 66.w,
                                        child: CustomTextField(
                                          hintText: "MM",
                                          controller: expiryMonthController,
                                          textInputAction: TextInputAction.next,
                                          keyboardType: TextInputType.number,
                                          validator: (value) =>
                                              Validators.validateMonth(value),
                                          maxLength: 2,
                                          onChanged: (_) => setState(() {}),
                                        ),
                                      ),
                                      SizedBox(width: 10.w),
                                      SizedBox(
                                        width: 66.w,
                                        child: CustomTextField(
                                          hintText: "YY",
                                          textInputAction: TextInputAction.next,
                                          controller: expiryYearController,
                                          keyboardType: TextInputType.number,
                                          validator: (value) =>
                                              Validators.validateYear(value),
                                          maxLength: 2,
                                          onChanged: (_) => setState(() {}),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),

                              // 🔸 CVV
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "CVV Code",
                                    style: AppTextStyles.montserratSmallCaption
                                        .copyWith(color: AppColours.grey),
                                  ),
                                  SizedBox(height: 8.h),
                                  SizedBox(
                                    width: 100.w,
                                    child: CustomTextField(
                                      hintText: "CVV",
                                      controller: cvvController,
                                      textInputAction: TextInputAction.done,
                                      validator: (value) =>
                                          Validators.validateCVV(value),
                                      radius: 9.r,
                                      keyboardType: TextInputType.number,
                                      isObscureText: true,
                                      maxLength: 3,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 30.h),
                  ],
                ),

                BlocListener<PaymentCubit, PaymentState>(
                  listener: (context, state) {
                    if (state is AddCardSuccess) {
                      // Close loading dialog if it's open
                      Navigator.pop(context);
                      // Pop with true to indicate success
                      Navigator.pop(context, true);
                    } else if (state is PaymentError) {
                      // Close loading dialog if it's open
                      Navigator.pop(context);
                      AppDialogs.showErrorDialog(
                        context,
                        message: state.message,
                      );
                    } else if (state is AddCardLoading) {
                      AppDialogs.showLoadingDialog(context);
                    }
                  },
                  child: Container(),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.only(bottom: 50, left: 16, right: 16),
        child: CustomButton(
          title: 'Save',
          onPressed: () {
            if (!formKey.currentState!.validate()) return;
            context.read<PaymentCubit>().addCard(
              AddCardEntity(
                providerToken: '0',
                methodName: cardNumberController.text[0] == '4'
                    ? 'visa'
                    : 'mastercard',
                last3: cardNumberController.text.substring(12, 15),
                brand: cardNumberController.text[0] == '4'
                    ? 'visa'
                    : 'mastercard',
                expMonth: int.parse(expiryMonthController.text),
                expYear: int.parse('20${expiryYearController.text}'),
              ),
            );
          },
        ),
      ),
    );
  }
}
