// Domain entity for time-based overlay (text/image).
import 'package:flutter/material.dart';

enum OverlayType { text, image }

class Overlay {
  final OverlayType type;
  final String content; // Text or image path
  final Duration start;
  final Duration end;
  bool isEnabled;
  Offset position; // For drag (normalized 0-1)
  double scale;
  double rotation; // Radians

  Overlay({
    required this.type,
    required this.content,
    required this.start,
    required this.end,
    this.isEnabled = true,
    this.position = const Offset(0.5, 0.5), // Center
    this.scale = 1.0,
    this.rotation = 0.0,
  });

  Overlay copyWith({
    Duration? start, Duration? end, bool? isEnabled,
    Offset? position, double? scale, double? rotation,
  }) {
    return Overlay(
      type: type,
      content: content,
      start: start ?? this.start,
      end: end ?? this.end,
      isEnabled: isEnabled ?? this.isEnabled,
      position: position ?? this.position,
      scale: scale ?? this.scale,
      rotation: rotation ?? this.rotation,
    );
  }
}