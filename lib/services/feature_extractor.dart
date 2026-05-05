import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'package:fftea/fftea.dart';

class FeatureExtractor {
  static const int sampleRate = 16000;
  static const int numMfcc = 13;
  static const int frameLength = 512;
  static const int hopLength = 256;

  List<double> _readWavSamples(String filePath) {
    final bytes = File(filePath).readAsBytesSync();
    final samples = <double>[];
    for (int i = 44; i + 1 < bytes.length; i += 2) {
      final sample = bytes[i] | (bytes[i + 1] << 8);
      final signed = sample >= 32768 ? sample - 65536 : sample;
      samples.add(signed / 32768.0);
    }
    return samples;
  }

  List<double> _hammingWindow(List<double> frame) {
    final n = frame.length;
    return List.generate(n, (i) {
      return frame[i] * (0.54 - 0.46 * cos(2 * pi * i / (n - 1)));
    });
  }

  List<double> _powerSpectrum(List<double> frame) {
    final windowed = _hammingWindow(frame);

    // Convert to Float64List for fftea
    final input = Float64List(frameLength);
    for (int i = 0; i < frameLength; i++) {
      input[i] = windowed[i];
    }

    final fft = FFT(frameLength);
    final complexOut = fft.realFft(input);

    final numBins = frameLength ~/ 2 + 1;
    return List.generate(numBins, (i) {
      final re = complexOut[i].x;
      final im = complexOut[i].y;
      return (re * re + im * im) / frameLength;
    });
  }

  List<List<double>> _melFilterbank(int numFilters, int fftSize) {
    const fMin = 0.0;
    const fMax = sampleRate / 2.0;

    double toMel(double f) => 2595 * log(1 + f / 700) / ln10;
    double fromMel(double m) => 700 * (pow(10, m / 2595) - 1);

    final melMin = toMel(fMin);
    final melMax = toMel(fMax);
    final melPoints = List.generate(
      numFilters + 2,
          (i) => fromMel(melMin + i * (melMax - melMin) / (numFilters + 1)),
    );
    final binPoints = melPoints
        .map((f) => (f * (fftSize + 1) / sampleRate).floor())
        .toList();

    return List.generate(numFilters, (m) {
      return List.generate(fftSize ~/ 2 + 1, (k) {
        if (k < binPoints[m]) return 0.0;
        if (k <= binPoints[m + 1]) {
          return (k - binPoints[m]) /
              (binPoints[m + 1] - binPoints[m]);
        }
        if (k <= binPoints[m + 2]) {
          return (binPoints[m + 2] - k) /
              (binPoints[m + 2] - binPoints[m + 1]);
        }
        return 0.0;
      });
    });
  }

  List<List<double>> extractMFCC(String filePath) {
    final samples = _readWavSamples(filePath);
    final filterbank = _melFilterbank(26, frameLength);
    final mfccFrames = <List<double>>[];

    for (int start = 0;
    start + frameLength <= samples.length;
    start += hopLength) {
      final frame = samples.sublist(start, start + frameLength);
      final spectrum = _powerSpectrum(frame);

      final melEnergies = filterbank.map((filter) {
        double energy = 0;
        for (int i = 0; i < filter.length; i++) {
          energy += filter[i] * spectrum[i];
        }
        return log(energy + 1e-10);
      }).toList();

      final mfcc = List.generate(numMfcc, (k) {
        double sum = 0;
        for (int n = 0; n < melEnergies.length; n++) {
          sum += melEnergies[n] *
              cos(pi * k * (n + 0.5) / melEnergies.length);
        }
        return sum;
      });

      mfccFrames.add(mfcc);
    }

    return mfccFrames;
  }
}