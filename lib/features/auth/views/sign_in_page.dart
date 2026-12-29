import 'package:material_ui/material_ui.dart';
import 'package:tracking/core/theme/app_theme.dart';
import 'package:tracking/core/widgets/custom_textform_field_border.dart';
import 'package:tracking/features/auth/view_models/auth_view_model.dart';
import 'package:tracking/features/main/view_models/page_view_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBaseColors,
      body: Form(
        key: _formKey,
        child: ListView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: EdgeInsets.symmetric(horizontal: defaultMargin),
          children: [
            _headerSection(),
            _formSection(),
            _buttonSubmit(),
            _tachButton(),
          ],
        ),
      ),
    );
  }

  Widget _headerSection() {
    return Container(
      margin: const EdgeInsets.only(top: 75, bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Login an Account',
            style: blackTextStyle.copyWith(fontSize: 26, fontWeight: bold),
          ),
          const SizedBox(height: 10),
          Text(
            'Explore financials products and rewards',
            style: greyTextStyle.copyWith(
              fontSize: 14,
              color: kGreyColor.withValues(alpha: .9),
            ),
          ),
        ],
      ),
    );
  }

  Widget _formSection() {
    return Container(
      margin: const EdgeInsets.only(bottom: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomTextformFieldBorder(
            controller: emailController,
            title: 'email',
            isNumberOnly: false,
            hintText: 'Ex: johndoe@gmail.com',
            keyboardType: TextInputType.emailAddress,
            validateFunc: (value) {
              if (value == null || value.trim().isEmpty) {
                return "email must not be empty";
              }
              return null;
            },
          ),
          CustomTextformFieldBorder(
            controller: passwordController,
            title: 'password',
            isNumberOnly: false,
            hintText: 'Enter your password',
            secureType: true,
            validateFunc: (value) {
              if (value == null || value.isEmpty) {
                return "password must not be empty.";
              }
              return null;
            },
          ),
        ],
      ),
    );
  }

  Widget _buttonSubmit() {
    return BlocConsumer<AuthViewModel, AuthState>(
      listener: (context, state) {
        if (state is AuthLoginSuccess) {
          context.read<PageViewModel>().setPage(0);
          Navigator.pushNamedAndRemoveUntil(context, '/main', (route) => false);
        } else if (state is AuthFailed) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.error)));
        }
      },
      builder: (context, state) {
        if (state is AuthLoading) {
          return const SizedBox(
            height: 110,
            child: Center(child: CircularProgressIndicator.adaptive()),
          );
        }
        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            if (_formKey.currentState?.validate() ?? false) {
              context.read<AuthViewModel>().signIn({
                "email": emailController.text.trim(),
                "password": passwordController.text,
              });
            }
          },
          child: Container(
            alignment: Alignment.center,
            margin: const EdgeInsets.only(bottom: 50),
            padding: EdgeInsets.symmetric(
              horizontal: defaultMargin,
              vertical: 20,
            ),
            decoration: BoxDecoration(
              color: kPrimaryV2Color,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Text(
              "Sign In",
              style: whiteTextStyle.copyWith(
                fontSize: 14,
                fontWeight: bold,
                letterSpacing: 1,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _tachButton() {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamedAndRemoveUntil(
          context,
          '/sign-up',
          (route) => false,
        );
      },
      child: Container(
        alignment: Alignment.center,
        margin: const EdgeInsets.only(bottom: 30),
        child: Text.rich(
          TextSpan(
            text: "Have not account? ",
            children: [
              TextSpan(
                text: "Sign Up",
                style: blackTextStyle.copyWith(
                  fontSize: 14,
                  fontWeight: bold,
                  color: kPrimaryV2Color,
                ),
              ),
            ],
          ),
          style: blackTextStyle.copyWith(fontSize: 14),
        ),
      ),
    );
  }
}
