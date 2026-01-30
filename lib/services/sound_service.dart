import 'package:audioplayers/audioplayers.dart';

class SoundService {
  static final SoundService _instance = SoundService._internal();
  factory SoundService() => _instance;
  SoundService._internal();

  final AudioPlayer _player = AudioPlayer();
  bool _isSoundOn = true;

  bool get isSoundOn => _isSoundOn;

  void toggleSound() {
    _isSoundOn = !_isSoundOn;
  }

  Future<void> playSound(String sound) async {
    if (_isSoundOn) {
      await _player.play(AssetSource('sounds/$sound'));
    }
  }
}
