@TestOn('vm || chrome')
library;

import 'package:jinja/jinja.dart';
import 'package:jinja/src/runtime.dart';
import 'package:test/test.dart';

Object? getAttribute(String attribute, Object? object) {
  return switch ((object, attribute)) {
    (List<Object?> list, 'add') => list.add,
    (LoopContext loop, 'index0') => loop.index0,
    _ => throw ArgumentError(),
  };
}

void main() {
  var env = Environment(getAttribute: getAttribute);

  group('Do', () {
    test('do', () {
      var tmpl = env.fromString('''
            {%- set items = [] %}
            {%- for char in "foo" %}
              {%- do items.add(loop.index0 ~ char) %}
            {%- endfor %}{{ items|join(', ') }}''');
      expect(tmpl.render(), equals('0f, 1o, 2o'));
    });
  });
}
