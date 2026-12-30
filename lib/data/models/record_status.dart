/// Valores del campo `status`. Nada se borra: eliminar es pasar a [inactive].
abstract final class RecordStatus {
  static const active = 'active';
  static const inactive = 'inactive';

  static String of({required bool isActive}) => isActive ? active : inactive;
}
