import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../constants.dart';

class StartMeetingWidget extends StatefulWidget {
  final String? meetingId;
  final String? meetingPassword;

  const StartMeetingWidget(
      {Key? key, this.meetingId, this.meetingPassword})
      : super(key: key);

  @override
  State<StartMeetingWidget> createState() => _StartMeetingWidgetState();
}

class _StartMeetingWidgetState extends State<StartMeetingWidget> {
  bool _isOpening = false;
  bool _hasAutoOpened = false;

  Uri get _meetingUri => Uri.parse(
        'https://zoom.us/j/${widget.meetingId?.trim() ?? ''}',
      );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_hasAutoOpened) {
        _hasAutoOpened = true;
        _openMeetingLink();
      }
    });
  }

  Future<void> _openMeetingLink() async {
    final meetingId = widget.meetingId?.trim() ?? '';

    if (meetingId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Zoom meeting ID is required.')),
      );
      return;
    }

    setState(() {
      _isOpening = true;
    });

    final isLaunched = await launchUrl(
      _meetingUri,
      mode: LaunchMode.externalApplication,
    );

    if (!mounted) {
      return;
    }

    setState(() {
      _isOpening = false;
    });

    if (!isLaunched) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not open the Zoom meeting link.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kBackgroundColor,
        elevation: 0,
        title: const Text(
          'Open Zoom Meeting',
          style: TextStyle(color: Colors.black),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      backgroundColor: kBackgroundColor,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'This app now opens Zoom using an external meeting link instead of the embedded Zoom SDK.',
              style: TextStyle(
                color: kTextColor,
                fontSize: 15,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 16),
            Card(
              elevation: 0.5,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Meeting ID: ${widget.meetingId?.trim().isEmpty ?? true ? 'Not set' : widget.meetingId!.trim()}',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    SelectableText(
                      'Passcode: ${widget.meetingPassword?.trim().isEmpty ?? true ? 'Not set' : widget.meetingPassword!.trim()}',
                      style: const TextStyle(color: kTextColor),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'If Zoom asks for the passcode, use the value shown above.',
              style: TextStyle(color: kTextColor),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: MaterialButton(
                onPressed: _isOpening ? null : _openMeetingLink,
                color: kGreenColor,
                textColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                  side: const BorderSide(color: kGreenColor),
                ),
                child: _isOpening
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : const Text(
                        'Open Zoom Link',
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
