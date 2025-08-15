import 'package:json_annotation/json_annotation.dart';

part 'ui_component_model.g.dart';

@JsonSerializable()
class UiComponentModel {
  final String type;
  final Map<String, dynamic>? props;
  final Map<String, dynamic>? style;
  final Map<String, dynamic>? actions;
  final List<UiComponentModel>? children;

  UiComponentModel({required this.type, this.props, this.style, this.actions, this.children});

  factory UiComponentModel.fromJson(Map<String, dynamic> json) =>
      _$UiComponentModelFromJson(json);

  Map<String, dynamic> toJson() => _$UiComponentModelToJson(this);

  @override
  String toString() {
    return 'UiComponentModel(type: $type, props: $props, style: $style, children: $children)';
  }
}

@JsonSerializable()
class UiPayloadModel {
  final Map<String, dynamic>? canvas;
  final Map<String, dynamic>? background;
  final List<UiComponentModel>? components;

  UiPayloadModel({this.canvas, this.background, this.components});

  factory UiPayloadModel.fromJson(Map<String, dynamic> json) =>
      _$UiPayloadModelFromJson(json);

  Map<String, dynamic> toJson() => _$UiPayloadModelToJson(this);

  factory UiPayloadModel.empty() {
    return UiPayloadModel(
      canvas: {'style': {'className': 'bg-white'}},
      background: {'className': 'bg-white'},
      components: null,
    );
  }

  @override
  String toString() {
    return 'UiPayloadModel(canvas: $canvas, background: $background, components: $components)';
  }
}
