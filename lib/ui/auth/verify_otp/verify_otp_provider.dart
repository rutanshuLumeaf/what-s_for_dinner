part of 'verify_otp.dart';

final class VerifyOtpProvider extends BaseProvider {
  VerifyOtpProvider({
    required super.context,
    required this.email,
  });


  @override
  void initState() {
    _startTimer();
    super.initState();
  }
  final String email;

  final TextEditingController _otpController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  int secondsRemaining = 90;

  bool canResend() {
    return secondsRemaining == 0;
  }

  Timer? _timer;


  void _startTimer() {
    secondsRemaining = 90;
    notifyListeners();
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
    _startTimer();
    _otpController.clear();
    context.showSuccessMessage(title: "OTP resent");

  }


  void _validateForm() {
    if (_formKey.currentState!.validate()) {
      context.showSuccessMessage(title: "OTP verified");
      context.navigator.pushNamed(ResetPasswordScreen.routeName);
    }
  }

  @override
  void dispose() {
    _otpController.dispose();
    _timer?.cancel(); //  important
    super.dispose();
  }
}