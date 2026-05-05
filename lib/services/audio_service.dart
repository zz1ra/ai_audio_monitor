import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';

class AudioService {
  final AudioRecorder _recorder = AudioRecorder();

  // Request mic permission
  Future<bool> requestPermission() async {
    final status = await Permission.microphone.request();
    return status == PermissionStatus.granted;
  }

  // Record 3 seconds of audio, return file path
  Future<String?> recordClip({int durationSeconds = 3}) async {
    final hasPermission = await requestPermission();
    if (!hasPermission) return null;

    final dir = await getTemporaryDirectory();
    final filePath = '${dir.path}/audio_clip.wav';

    // Start recording in WAV format, 16kHz mono (matches training config)
    await _recorder.start(
      RecordConfig(
        encoder: AudioEncoder.wav,
        sampleRate: 16000,
        numChannels: 1,
      ),
      path: filePath,
    );

    // Wait for duration then stop
    await Future.delayed(Duration(seconds: durationSeconds));
    await _recorder.stop();

    return filePath;
  }

  Future<void> dispose() async {
    await _recorder.dispose();
  }
}