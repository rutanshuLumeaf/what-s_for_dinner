part of 'verify_otp.dart';

final class VerifyOtpProvider extends BaseProvider {
  final String email;
  VerifyOtpProvider({
    required super.context,
    required this.email,
  });

  Timer? _timer;

  final TextEditingController otpController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  int secondsRemaining = 90;



  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(1.seconds, (timer) {
      if (secondsRemaining == 0) {
        timer.cancel();
      } else {
        secondsRemaining--;
      }
        notifyListeners();
    });
  }

  void resendCode() {
    secondsRemaining = 90;
    notifyListeners();
    _startTimer();
    otpController.clear();
    context.showSuccessMessage(title: "OTP resent");
  }


  void onVerifyOtp() {
    if (formKey.currentState?.validate() ?? false) {
      context.navigator.pushNamed(ResetPasswordScreen.routeName);
    }
  }

  @override
  void dispose() {
    otpController.dispose();
    _timer?.cancel(); //  important
    super.dispose();
  }
}