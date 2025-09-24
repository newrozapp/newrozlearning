import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_tts/flutter_tts.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

class Onboarding3DScreen extends StatefulWidget {
  const Onboarding3DScreen({super.key, this.onFinished});

  final VoidCallback? onFinished;

  @override
  State<Onboarding3DScreen> createState() => _Onboarding3DScreenState();
}

class _Onboarding3DScreenState extends State<Onboarding3DScreen> {
  final FlutterTts _tts = FlutterTts();
  bool _speaking = false;
  final PageController _pageController = PageController();
  int _index = 0;
  bool _assetsChecked = false;
  bool _hasGuideAsset = false;
  bool _hasMascotAsset = false;

  static final List<_StepData> _steps = [
    const _StepData(
      title: 'Destpêka têketinê',
      body:
          'Bi xêr hatî sepanê Newroz Learning.\nJi bo destpêkirina rêya te ya fêrkirina Kurdî:\n\n- Heke hesabek te heye, ji kerema xwe têkeve.\n- Heke nû yî, dikarî bi hêsanî hesabek çêkî û bi me re beşdar bibî.',
    ),
    const _StepData(
      title: 'Menuya sereke',
      body:
          'Ev rûpela sereke ya te ye. Ji vir dikarî hemû beşên sepanê bigihîjî:\n\n- Alfabey: fêr bibe tîpan bi gavên hêsan.\n- Peyv: peyvên nû bi wêne û dengê wan fêr bibe.\n- Rêziman: şiroveyên kurt û nimûneyên karî.\n- Hevpeyvîn: rewsên rojane bi dengê rast xebitîne.\n- Çîroka fêrî: çîrokên kurt ji bo pêşveçûna xwendinê.',
    ),
    const _StepData(
      title: 'Rûpela alfabey',
      body:
          'Dest bi bingehînê bike. Li vir tîpên kurdî bi deng û xwendina wan dizanî û dikarî xwe bi hev re ceribî.',
    ),
    const _StepData(
      title: 'Rûpela peyvan',
      body:
          'Peyvên nû bi rêz û rêvebirî fêr bibe. Her peyv bi wêne û deng re tê destnîşankirin da te bibore.',
    ),
    const _StepData(
      title: 'Rûpela rêzan',
      body:
          'Li vir rêzimên bingehîn yên kurdî bi şiroveya hêsan û nimûneyên karî dîtin. Ceribiyan jî hene da tu bawer bî.',
    ),
    const _StepData(
      title: 'Rûpela hevpeyvîn',
      body:
          'Rewşa rojane bi hevpeyvînên rastî xebitîne. Hêvokê bihîze û biceribîne ku bi xwe re dubareyê bikî.',
    ),
    const _StepData(
      title: 'Rûpela çîrokên fêrî',
      body:
          'Bi xwendina çîrokên kurt û xweş zimanê xwe pêşve bibe. Her çîrok bi werger û deng re tê pêşkeşkirin da fêr bûn hêrs bike.',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _initTts();
    _checkAssets();
  }

  Future<void> _initTts() async {
    try {
      await _tts.setLanguage('ku');
    } catch (_) {
      await _tts.setLanguage('en-US');
    }
    await _tts.setPitch(1.0);
    await _tts.setSpeechRate(0.45);
    await _tts.awaitSpeakCompletion(true);
  }

  Future<void> _checkAssets() async {
    final results = await Future.wait([
      _assetExists('assets/3d/guide.glb'),
      _assetExists('assets/3d/mascot.png'),
    ]);
    if (!mounted) return;
    setState(() {
      _hasGuideAsset = results[0];
      _hasMascotAsset = results[1];
      _assetsChecked = true;
    });
  }

  Future<bool> _assetExists(String path) async {
    try {
      await rootBundle.load(path);
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> _speakCurrent() async {
    final text = [_steps[_index].title, _steps[_index].body].join('. ');
    setState(() => _speaking = true);
    try {
      await _tts.stop();
      await _tts.speak(text);
    } finally {
      if (mounted) setState(() => _speaking = false);
    }
  }

  Future<void> _stop() async {
    await _tts.stop();
    if (mounted) setState(() => _speaking = false);
  }

  void _go(int i) {
    _pageController.animateToPage(
      i,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _tts.stop();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final last = _index == _steps.length - 1;
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Rêbereka bi xêr hatinê',
                    style: theme.textTheme.titleLarge,
                  ),
                  TextButton(
                    onPressed: widget.onFinished,
                    child: const Text('Derbas bibe'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            // 3D Character + Mascot image
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    AspectRatio(
                      aspectRatio: 16 / 9,
                      child: Container(
                        color: theme.colorScheme.surface.withOpacity(0.2),
                        child: _hasGuideAsset
                            ? const ModelViewer(
                                src: 'assets/3d/guide.glb',
                                alt: '3D guide character',
                                autoRotate: true,
                                cameraControls: true,
                                disableZoom: false,
                                ar: false,
                                shadowIntensity: 1.0,
                                exposure: 1.0,
                              )
                            : _GuidePlaceholder(assetsChecked: _assetsChecked),
                      ),
                    ),
                    // Mascot image overlay (provided by user)
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surface.withOpacity(0.9),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(6.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _MascotBadge(
                                hasAsset: _hasMascotAsset,
                                assetsChecked: _assetsChecked,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Rêberê Newroz',
                                style: theme.textTheme.labelLarge,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            // Pager for content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    Expanded(
                      child: PageView.builder(
                        controller: _pageController,
                        onPageChanged: (i) => setState(() => _index = i),
                        itemCount: _steps.length,
                        itemBuilder: (context, i) {
                          final s = _steps[i];
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                s.title,
                                style: theme.textTheme.titleMedium,
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 8),
                              Expanded(
                                child: SingleChildScrollView(
                                  child: Text(
                                    s.body,
                                    style: theme.textTheme.bodyLarge,
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Controls
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        _steps.length,
                        (i) => Container(
                          width: 8,
                          height: 8,
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: i == _index
                                ? theme.colorScheme.primary
                                : theme.colorScheme.primary.withOpacity(0.3),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        OutlinedButton.icon(
                          onPressed: _index == 0 ? null : () => _go(_index - 1),
                          icon: const Icon(Icons.chevron_right_rounded),
                          label: const Text('Vegere'),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton.icon(
                          onPressed: _speaking ? null : _speakCurrent,
                          icon: const Icon(Icons.volume_up_rounded),
                          label: const Text('Biguhe'),
                        ),
                        const SizedBox(width: 8),
                        OutlinedButton.icon(
                          onPressed: _speaking ? _stop : null,
                          icon: const Icon(Icons.stop_rounded),
                          label: const Text('Bisekine'),
                        ),
                        const SizedBox(width: 8),
                        FilledButton.icon(
                          onPressed: last
                              ? widget.onFinished
                              : () => _go(_index + 1),
                          icon: Icon(
                            last
                                ? Icons.check_rounded
                                : Icons.chevron_left_rounded,
                          ),
                          label: Text(last ? 'Qediya' : 'Pêşve'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GuidePlaceholder extends StatelessWidget {
  const _GuidePlaceholder({required this.assetsChecked});

  final bool assetsChecked;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (!assetsChecked) {
      return const Center(
        child: SizedBox(
          width: 32,
          height: 32,
          child: CircularProgressIndicator(strokeWidth: 3),
        ),
      );
    }
    return Center(
      child: Icon(
        Icons.smart_toy_outlined,
        size: 72,
        color: theme.colorScheme.onSurface.withOpacity(0.35),
      ),
    );
  }
}

class _MascotBadge extends StatelessWidget {
  const _MascotBadge({required this.hasAsset, required this.assetsChecked});

  final bool hasAsset;
  final bool assetsChecked;

  @override
  Widget build(BuildContext context) {
    if (hasAsset) {
      return Image.asset(
        'assets/3d/mascot.png',
        width: 64,
        height: 64,
        fit: BoxFit.cover,
      );
    }

    if (!assetsChecked) {
      return const SizedBox(
        width: 64,
        height: 64,
        child: Center(
          child: SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      );
    }

    return SizedBox(
      width: 64,
      height: 64,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          Icons.school_outlined,
          size: 36,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}

class _StepData {
  final String title;
  final String body;
  const _StepData({required this.title, required this.body});
}
