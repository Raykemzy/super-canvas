// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ui_component_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UiComponentModel _$UiComponentModelFromJson(Map<String, dynamic> json) =>
    UiComponentModel(
      type: json['type'] as String,
      props: json['props'] as Map<String, dynamic>?,
      style: json['style'] as Map<String, dynamic>?,
      actions: json['actions'] as Map<String, dynamic>?,
      children: (json['children'] as List<dynamic>?)
          ?.map((e) => UiComponentModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$UiComponentModelToJson(UiComponentModel instance) =>
    <String, dynamic>{
      'type': instance.type,
      'props': instance.props,
      'style': instance.style,
      'actions': instance.actions,
      'children': instance.children,
    };

UiPayloadModel _$UiPayloadModelFromJson(Map<String, dynamic> json) =>
    UiPayloadModel(
      canvas: json['canvas'] as Map<String, dynamic>?,
      background: json['background'] as Map<String, dynamic>?,
      components: (json['components'] as List<dynamic>?)
          ?.map((e) => UiComponentModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$UiPayloadModelToJson(UiPayloadModel instance) =>
    <String, dynamic>{
      'canvas': instance.canvas,
      'background': instance.background,
      'components': instance.components,
    };
