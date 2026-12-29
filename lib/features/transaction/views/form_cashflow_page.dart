import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tracking/core/theme/app_theme.dart';
import 'package:tracking/core/utils/formatters.dart';
import 'package:tracking/core/widgets/custom_textform_field_underline.dart';
import 'package:tracking/features/transaction/models/transaction_model.dart';
import 'package:tracking/features/transaction/view_models/reffparam_view_model.dart';
import 'package:tracking/features/transaction/view_models/transaction_view_model.dart';
import 'package:tracking/features/wallet/view_models/wallet_view_model.dart';
import 'package:tracking/features/wallet/widgets/wallet_item.dart';
import 'package:tracking/features/wallet/widgets/wallet_style.dart';

class FormCashflowPage extends StatefulWidget {
  final TransactionDaum? transaction;
  final bool isEdit;
  const FormCashflowPage({super.key, this.isEdit = false, this.transaction});

  @override
  State<FormCashflowPage> createState() => _FormCashflowPageState();
}

class _FormCashflowPageState extends State<FormCashflowPage> {
  String? selectedValue; // Variabel untuk menyimpan nilai yang dipilih
  bool showNotes = false; // Variabel untuk menyimpan nilai yang dipilih
  int selectedCategoryIndex = 0; // Variabel untuk menyimpan nilai yang dipilih

  final GlobalKey<FormState> _formKey = GlobalKey();

  final TextEditingController notesIdController = TextEditingController(
    text: "",
  );
  final TextEditingController typeIdController = TextEditingController(
    text: "",
  );
  final TextEditingController categoryIdController = TextEditingController(
    text: "",
  );
  final TextEditingController walletIdController = TextEditingController(
    text: "",
  );
  final TextEditingController amountController = TextEditingController(
    text: RupiahInputFormatter.format(0),
  );

  int get _amountValue => RupiahInputFormatter.parse(amountController.text);

  @override
  void initState() {
    super.initState();
    context.read<ReffparamViewModel>().fetchReffParam();

    // Sebelumnya memakai `state.props[2]` yang crash (RangeError) jika
    // wallet belum berhasil dimuat.
    final walletState = context.read<WalletViewModel>().state;
    if (walletState is WalletSuccess) {
      walletIdController.text = walletState.walleIdSelected;
    }
  }

  @override
  void dispose() {
    notesIdController.dispose();
    typeIdController.dispose();
    categoryIdController.dispose();
    walletIdController.dispose();
    amountController.dispose();
    super.dispose();
  }

  void _changeTypeCategory(int index, String sId) {
    if (selectedCategoryIndex == index) return;
    setState(() {
      selectedCategoryIndex = index;
      typeIdController.text = sId;
      // Kategori milik tipe sebelumnya tidak ada di daftar tipe baru.
      // Reset agar DropdownButtonFormField tidak assertion error (crash).
      selectedValue = null;
      categoryIdController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhiteColor,
      appBar: _buildAppBar("cashflow"),
      body: Form(
        key: _formKey,
        child: Stack(
          children: [
            ListView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: EdgeInsets.only(
                bottom: MediaQuery.paddingOf(context).bottom,
              ),
              children: [
                _nominalSection(),
                _cardSection(),
                _submitSection(),
                _authSection(),
              ],
            ),
            if (showNotes) _modalAddNote(),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(String title) {
    return AppBar(
      automaticallyImplyLeading: false,
      elevation: 0,
      backgroundColor: kBaseColors,
      surfaceTintColor: kBaseColors,
      title: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.maybePop(context),
            child: Container(
              padding: const EdgeInsets.all(8),
              child: Icon(Icons.adaptive.arrow_back, color: Colors.black),
            ),
          ),
          Expanded(
            child: Text(
              toTitleCase(title),
              textAlign: TextAlign.center,
              style: blackTextStyle.copyWith(fontSize: 18),
            ),
          ),
          const SizedBox(width: 40, height: 40),
        ],
      ),
    );
  }

  Widget _nominalSection() {
    return Container(
      width: double.infinity,
      height: 144,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(color: kWhiteColor),
      child: Column(
        children: [
          CustomTextformFieldUnderline(
            controller: amountController,
            fontSize: 30,
            fontWeight: bold,
            title: "Nominal",
            isNumberOnly: true,
            hintText: "0",
            inputFormatters: [RupiahInputFormatter()],
            validateFunc: (value) {
              if (value == null || value.isEmpty || _amountValue <= 0) {
                return 'Field nominal cannot be empty';
              }
              return null; // Return null if valid
            },
          ),
        ],
      ),
    );
  }

  Widget _cardSection() {
    return Container(
      margin: EdgeInsets.only(
        bottom: 20,
        left: defaultMargin,
        right: defaultMargin,
      ),
      height: 200,
      child: Stack(
        children: [
          BlocBuilder<WalletViewModel, WalletState>(
            builder: (context, state) {
              if (state is WalletLoading) {
                return const Center(
                  child: CircularProgressIndicator.adaptive(),
                );
              } else if (state is WalletSuccess) {
                return WalletItem(
                  nominal: state.walletSelected.amount,
                  vaNumber: state.walletSelected.vaNumber,
                  number: state.walletSelected.number,
                  exp: state.walletSelected.exp,
                  styleCard: WalletThemeData.typeFromName(
                    state.walletSelected.styleCard,
                  ),
                  currency: (state.walletSelected.currencyId.value ?? '-')
                      .toUpperCase(),
                );
              }
              return const WalletItem();
            },
          ),
          GestureDetector(
            onTap: () {},
            child: Align(
              alignment: Alignment.bottomRight,
              child: Container(
                height: 45,
                width: 130,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: kBlackColor,
                ),
                child: Text(
                  "Swipe",
                  style: whiteTextStyle.copyWith(fontSize: 14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _submitSection() {
    return Container(
      width: MediaQuery.of(context).size.width,
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(color: kWhiteColor),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                showNotes = true;
              });
            },
            child: Container(
              width: double.infinity,
              height: 60,
              margin: const EdgeInsets.symmetric(horizontal: 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.create, color: kGreyColor, size: 22),
                  const SizedBox(width: 5),
                  Text(
                    "Tambah Keterangan",
                    style: blackTextStyle.copyWith(
                      fontSize: 14,
                      fontWeight: semibold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            height: 1,
            margin: const EdgeInsets.only(top: 10, bottom: 20),
            width: MediaQuery.of(context).size.width,
            color: kGreyColor,
          ),
          BlocBuilder<ReffparamViewModel, ReffparamState>(
            builder: (context, state) {
              if (state is ReffparamSuccess && state.data.data.isNotEmpty) {
                // Jika typeIdController.text kosong, set ke nilai pertama
                if (typeIdController.text.isEmpty) {
                  typeIdController.text = state.data.data.first.sId;
                }

                final typeIndex = selectedCategoryIndex.clamp(
                  0,
                  state.data.data.length - 1,
                );
                final childrens = state.data.data[typeIndex].children;
                return SizedBox(
                  child: Column(
                    children: [
                      // NOTES: LOOPING CATEGORY
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: state.data.data.asMap().entries.map((
                          everyItem,
                        ) {
                          return GestureDetector(
                            onTap: () => _changeTypeCategory(
                              everyItem.key,
                              everyItem.value.sId,
                            ),
                            child: Container(
                              height: 70,
                              width: MediaQuery.of(context).size.width / 2.5,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(
                                  width: selectedCategoryIndex == everyItem.key
                                      ? 2
                                      : 1.3,
                                  color: selectedCategoryIndex == everyItem.key
                                      ? kPrimaryV2Color
                                      : kGreyColor,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  toTitleCase(everyItem.value.value),
                                  style: blackTextStyle.copyWith(
                                    fontSize: 16,
                                    fontWeight:
                                        selectedCategoryIndex == everyItem.key
                                        ? semibold
                                        : medium,
                                    color:
                                        selectedCategoryIndex == everyItem.key
                                        ? kPrimaryV2Color
                                        : kBlackColor,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      // NOTES: DATA CHILDREN
                      Container(
                        height: 103,
                        width: double.infinity,
                        margin: const EdgeInsets.only(top: 15),
                        padding: const EdgeInsets.symmetric(
                          vertical: 7,
                          horizontal: 10,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Category",
                              style: blackTextStyle.copyWith(
                                fontSize: 12,
                                color: kGreyColor,
                                fontWeight: medium,
                              ),
                            ),
                            DropdownButtonFormField<String>(
                              // Key berganti tiap tipe dipilih agar state
                              // internal dropdown ikut ter-reset.
                              key: ValueKey('category-$typeIndex'),
                              dropdownColor: kWhiteColor,
                              initialValue: selectedValue,
                              validator: (value) {
                                if (value == null) {
                                  return 'Please select a category';
                                }
                                return null;
                              },
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                filled: true,
                                fillColor: kWhiteColor,
                                contentPadding: const EdgeInsets.symmetric(
                                  vertical: 10,
                                  horizontal: 10,
                                ),
                              ),
                              isExpanded: true,
                              icon: const Icon(Icons.keyboard_arrow_down),
                              hint: const Text("--Choose category--"),
                              items: childrens.map((categoryItem) {
                                return DropdownMenuItem<String>(
                                  value: categoryItem.sId,
                                  child: Text(categoryItem.value),
                                );
                              }).toList(),
                              onChanged: (value) {
                                setState(() {
                                  selectedValue = value;
                                  categoryIdController.text = value ?? '';
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }
              return SizedBox(
                width: MediaQuery.sizeOf(context).width,
                height: 70,
                child: Column(
                  children: [
                    Container(
                      height: 70,
                      width: MediaQuery.of(context).size.width / 2.5,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(width: 2, color: kPrimaryV2Color),
                      ),
                      child: Center(
                        child: Text(
                          "Income",
                          style: blackTextStyle.copyWith(
                            fontSize: 16,
                            fontWeight: medium,
                          ),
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
    );
  }

  Widget _authSection() {
    return BlocConsumer<TransactionViewModel, TransactionState>(
      listener: (context, state) {
        if (state is TransactionActionSuccess) {
          Navigator.pushNamedAndRemoveUntil(
            context,
            '/success-page',
            (route) => false,
          );
        } else if (state is TransactionFailed) {
          // Tampilkan error jika perlu
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.error)));
        }
      },
      builder: (context, state) {
        bool isLoading = state is TransactionLoading;
        return GestureDetector(
          onTap: isLoading
              ? null
              : () {
                  FocusScope.of(context).unfocus();
                  if (_formKey.currentState?.validate() ?? false) {
                    final body = {
                      "total_amount": _amountValue.toString(),
                      "type_id": typeIdController.text,
                      "wallet_id": walletIdController.text,
                      "category_id": categoryIdController.text,
                      "note": notesIdController.text,
                    };

                    if (typeIdController.text.isNotEmpty && !widget.isEdit) {
                      context.read<TransactionViewModel>().createTransaction(body);
                    } else if (typeIdController.text.isNotEmpty &&
                        widget.isEdit &&
                        widget.transaction != null) {
                      context.read<TransactionViewModel>().updateTransaction(
                        widget.transaction!.sId,
                        body,
                      );
                    }
                  }
                },
          child: Container(
            height: 55,
            margin: EdgeInsets.only(
              bottom: 30,
              left: defaultMargin,
              right: defaultMargin,
            ),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              color: isLoading
                  ? kPrimaryV2Color.withValues(alpha: 0.5)
                  : kPrimaryV2Color,
            ),
            child: isLoading
                ? const CircularProgressIndicator.adaptive(
                    valueColor: AlwaysStoppedAnimation(Colors.white),
                  )
                : Text(
                    "Submit",
                    style: blackTextStyle.copyWith(
                      color: kWhiteColor,
                      fontWeight: bold,
                      fontSize: 16,
                      letterSpacing: 1,
                    ),
                  ),
          ),
        );
      },
    );
  }

  Widget _modalAddNote() {
    return SizedBox.expand(
      child: NotificationListener(
        onNotification: (notification) {
          if (notification is ScrollEndNotification) {
            setState(() {
              showNotes = false;
            });
          }
          return true;
        },
        child: DraggableScrollableSheet(
          initialChildSize: 0.4,
          minChildSize: 0,
          maxChildSize: 0.4,
          shouldCloseOnMinExtent: false,
          builder: (context, scrollController) {
            return Container(
              width: MediaQuery.of(context).size.width,
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              decoration: BoxDecoration(color: kWhiteColor),
              child: SingleChildScrollView(
                controller: scrollController,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Tambah Keterangan",
                          style: blackTextStyle.copyWith(
                            fontSize: 16,
                            fontWeight: semibold,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              showNotes = false;
                            });
                          },
                          child: Icon(Icons.close, size: 27, color: kGreyColor),
                        ),
                      ],
                    ),
                    Container(
                      width: MediaQuery.of(context).size.width,
                      margin: const EdgeInsets.symmetric(vertical: 15),
                      padding: const EdgeInsets.symmetric(
                        vertical: 2,
                        horizontal: 15,
                      ),
                      decoration: BoxDecoration(
                        color: kSecondaryV2Color,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: TextFormField(
                        maxLines: 2,
                        controller: notesIdController,
                        keyboardType: TextInputType.text,
                        decoration: InputDecoration(
                          hintText: "Keterangan",
                          border: InputBorder.none,
                          fillColor: kGreyColor,
                        ),
                      ),
                    ),
                    Container(
                      width: 75,
                      height: 35,
                      margin: EdgeInsets.zero,
                      child: TextButton(
                        onPressed: () {
                          setState(() {
                            showNotes = false;
                          });
                        },
                        style: TextButton.styleFrom(
                          backgroundColor: kPrimaryV2Color,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        child: Text(
                          'Save',
                          style: whiteTextStyle.copyWith(
                            fontSize: 12,
                            fontWeight: medium,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
