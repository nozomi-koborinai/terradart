/// Provider-neutral type system used by the IR.
///
/// `SetType` is preserved here but Stage 1 emit downgrades it to `List<T>`
/// because schemantic's `listSchema(...)` does not model `uniqueItems`.
/// Set semantics are surfaced via doc comments on the abstract field.
sealed class TypeDef {
  const TypeDef();
}

final class StringType extends TypeDef {
  const StringType();
}

final class NumberType extends TypeDef {
  const NumberType();
}

final class IntType extends TypeDef {
  const IntType();
}

final class BoolType extends TypeDef {
  const BoolType();
}

final class DynamicType extends TypeDef {
  const DynamicType();
}

final class ListType extends TypeDef {
  const ListType(this.element);

  final TypeDef element;
}

final class SetType extends TypeDef {
  const SetType(this.element);

  final TypeDef element;
}

final class MapType extends TypeDef {
  const MapType(this.value);

  final TypeDef value;
}

final class ObjectType extends TypeDef {
  const ObjectType(this.attrs);

  final Map<String, TypeDef> attrs;
}

final class TupleType extends TypeDef {
  const TupleType(this.elements);

  final List<TypeDef> elements;
}
