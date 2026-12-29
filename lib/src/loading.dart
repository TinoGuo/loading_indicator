library loading;

import 'package:flutter/widgets.dart';

import 'control/loading_indicator_controller.dart';
import 'decorate/decorate.dart';
import 'indicators/audio_equalizer.dart';
import 'indicators/ball_beat.dart';
import 'indicators/ball_clip_rotate.dart';
import 'indicators/ball_clip_rotate_multiple.dart';
import 'indicators/ball_clip_rotate_pulse.dart';
import 'indicators/ball_grid_beat.dart';
import 'indicators/ball_grid_pulse.dart';
import 'indicators/ball_pulse.dart';
import 'indicators/ball_pulse_rise.dart';
import 'indicators/ball_pulse_sync.dart';
import 'indicators/ball_rotate.dart';
import 'indicators/ball_rotate_chase.dart';
import 'indicators/ball_scale.dart';
import 'indicators/ball_scale_multiple.dart';
import 'indicators/ball_scale_ripple.dart';
import 'indicators/ball_scale_ripple_multiple.dart';
import 'indicators/ball_spin_fade_loader.dart';
import 'indicators/ball_triangle_path.dart';
import 'indicators/ball_triangle_path_colored.dart';
import 'indicators/ball_zig_zag.dart';
import 'indicators/ball_zig_zag_deflect.dart';
import 'indicators/circle_stroke_spin.dart';
import 'indicators/cube_transition.dart';
import 'indicators/line_scale.dart';
import 'indicators/line_scale_party.dart';
import 'indicators/line_scale_pulse_out.dart';
import 'indicators/line_scale_pulse_out_rapid.dart';
import 'indicators/line_spin_fade_loader.dart';
import 'indicators/orbit.dart';
import 'indicators/pacman.dart';
import 'indicators/semi_circle_spin.dart';
import 'indicators/square_spin.dart';
import 'indicators/triangle_skew_spin.dart';

///34 different types animation enums.
enum Indicator {
  ballPulse,
  ballGridPulse,
  ballClipRotate,
  squareSpin,
  ballClipRotatePulse,
  ballClipRotateMultiple,
  ballPulseRise,
  ballRotate,
  cubeTransition,
  ballZigZag,
  ballZigZagDeflect,
  ballTrianglePath,
  ballTrianglePathColored,
  ballTrianglePathColoredFilled,
  ballScale,
  lineScale,
  lineScaleParty,
  ballScaleMultiple,
  ballPulseSync,
  ballBeat,
  lineScalePulseOut,
  lineScalePulseOutRapid,
  ballScaleRipple,
  ballScaleRippleMultiple,
  ballSpinFadeLoader,
  lineSpinFadeLoader,
  triangleSkewSpin,
  pacman,
  ballGridBeat,
  semiCircleSpin,
  ballRotateChase,
  orbit,
  audioEqualizer,
  circleStrokeSpin,
}

/// Entrance of the loading.
class LoadingIndicator extends StatelessWidget {
  /// Indicate which type.
  final Indicator indicatorType;

  /// The color you draw on the shape.
  final List<Color>? colors;
  final Color? backgroundColor;

  /// The width of stroked shapes and line indicators.
  ///
  /// Line indicators keep their size-derived bar width when this is null.
  final double? strokeWidth;

  /// Applicable to which has cut edge of the shape
  final Color? pathBackgroundColor;

  /// Controls the playback of this indicator.
  ///
  /// When null, the indicator plays continuously.
  final LoadingIndicatorController? controller;

  const LoadingIndicator({
    Key? key,
    required this.indicatorType,
    this.colors,
    this.backgroundColor,
    this.strokeWidth,
    this.pathBackgroundColor,
    this.controller,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    List<Color> safeColors = colors == null || colors!.isEmpty
        ? [IconTheme.of(context).color ?? const Color(0xFF000000)]
        : colors!;
    return IndicatorControlScope(
      controller: controller,
      child: DecorateContext(
        decorateData: DecorateData(
          indicator: indicatorType,
          colors: safeColors,
          strokeWidth: strokeWidth,
          pathBackgroundColor: pathBackgroundColor,
        ),
        child: AspectRatio(
          aspectRatio: 1,
          child: Container(
            color: backgroundColor,
            child: _buildIndicator(),
          ),
        ),
      ),
    );
  }

  /// return the animation indicator.
  Widget _buildIndicator() {
    switch (indicatorType) {
      case Indicator.ballPulse:
        return const BallPulse();
      case Indicator.ballGridPulse:
        return const BallGridPulse();
      case Indicator.ballClipRotate:
        return const BallClipRotate();
      case Indicator.squareSpin:
        return const SquareSpin();
      case Indicator.ballClipRotatePulse:
        return const BallClipRotatePulse();
      case Indicator.ballClipRotateMultiple:
        return const BallClipRotateMultiple();
      case Indicator.ballPulseRise:
        return const BallPulseRise();
      case Indicator.ballRotate:
        return const BallRotate();
      case Indicator.cubeTransition:
        return const CubeTransition();
      case Indicator.ballZigZag:
        return const BallZigZag();
      case Indicator.ballZigZagDeflect:
        return const BallZigZagDeflect();
      case Indicator.ballTrianglePath:
        return const BallTrianglePath();
      case Indicator.ballTrianglePathColored:
        return const BallTrianglePathColored();
      case Indicator.ballTrianglePathColoredFilled:
        return const BallTrianglePathColored(isFilled: true);
      case Indicator.ballScale:
        return const BallScale();
      case Indicator.lineScale:
        return const LineScale();
      case Indicator.lineScaleParty:
        return const LineScaleParty();
      case Indicator.ballScaleMultiple:
        return const BallScaleMultiple();
      case Indicator.ballPulseSync:
        return const BallPulseSync();
      case Indicator.ballBeat:
        return const BallBeat();
      case Indicator.lineScalePulseOut:
        return const LineScalePulseOut();
      case Indicator.lineScalePulseOutRapid:
        return const LineScalePulseOutRapid();
      case Indicator.ballScaleRipple:
        return const BallScaleRipple();
      case Indicator.ballScaleRippleMultiple:
        return const BallScaleRippleMultiple();
      case Indicator.ballSpinFadeLoader:
        return const BallSpinFadeLoader();
      case Indicator.lineSpinFadeLoader:
        return const LineSpinFadeLoader();
      case Indicator.triangleSkewSpin:
        return const TriangleSkewSpin();
      case Indicator.pacman:
        return const Pacman();
      case Indicator.ballGridBeat:
        return const BallGridBeat();
      case Indicator.semiCircleSpin:
        return const SemiCircleSpin();
      case Indicator.ballRotateChase:
        return const BallRotateChase();
      case Indicator.orbit:
        return const Orbit();
      case Indicator.audioEqualizer:
        return const AudioEqualizer();
      case Indicator.circleStrokeSpin:
        return const CircleStrokeSpin();
      default:
        throw Exception("no related indicator type:$indicatorType found");
    }
  }
}
