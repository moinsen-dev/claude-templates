import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'inventory_model.g.dart';

enum ItemType {
  weapon,
  armor,
  consumable,
  material,
  key,
}

@JsonSerializable()
class InventoryItemModel extends Equatable {
  const InventoryItemModel({
    required this.id,
    required this.playerId,
    required this.itemType,
    required this.itemId,
    this.quantity = 1,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String playerId;
  final ItemType itemType;
  final String itemId;
  final int quantity;
  final DateTime createdAt;
  final DateTime updatedAt;

  @override
  List<Object?> get props => [
        id,
        playerId,
        itemType,
        itemId,
        quantity,
        createdAt,
        updatedAt,
      ];

  InventoryItemModel copyWith({
    String? id,
    String? playerId,
    ItemType? itemType,
    String? itemId,
    int? quantity,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return InventoryItemModel(
      id: id ?? this.id,
      playerId: playerId ?? this.playerId,
      itemType: itemType ?? this.itemType,
      itemId: itemId ?? this.itemId,
      quantity: quantity ?? this.quantity,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  factory InventoryItemModel.fromJson(Map<String, dynamic> json) =>
      _$InventoryItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$InventoryItemModelToJson(this);

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'player_id': playerId,
      'item_type': itemType.name,
      'item_id': itemId,
      'quantity': quantity,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  factory InventoryItemModel.fromMap(Map<String, dynamic> map) {
    return InventoryItemModel(
      id: map['id'] as String,
      playerId: map['player_id'] as String,
      itemType: ItemType.values.byName(map['item_type'] as String),
      itemId: map['item_id'] as String,
      quantity: map['quantity'] as int,
      createdAt: DateTime.parse(map['created_at'] as String),
      updatedAt: DateTime.parse(map['updated_at'] as String),
    );
  }

  // Helper methods for inventory management
  InventoryItemModel addQuantity(int amount) {
    return copyWith(
      quantity: quantity + amount,
      updatedAt: DateTime.now(),
    );
  }

  InventoryItemModel removeQuantity(int amount) {
    final newQuantity = quantity - amount;
    if (newQuantity < 0) throw Exception('Insufficient quantity');
    
    return copyWith(
      quantity: newQuantity,
      updatedAt: DateTime.now(),
    );
  }

  bool get isEmpty => quantity <= 0;
  bool get isStackable => itemType == ItemType.consumable || itemType == ItemType.material;
}