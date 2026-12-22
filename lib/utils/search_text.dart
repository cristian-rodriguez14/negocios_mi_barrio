const _plainLetters = {
  'á': 'a',
  'é': 'e',
  'í': 'i',
  'ó': 'o',
  'ú': 'u',
  'ü': 'u',
  'ñ': 'n',
};

/// Pasa [text] a minúsculas y sin tildes, para comparar búsquedas.
String normalizeForSearch(String text) => text
    .trim()
    .toLowerCase()
    .replaceAllMapped(RegExp('[áéíóúüñ]'), (match) => _plainLetters[match[0]]!);
