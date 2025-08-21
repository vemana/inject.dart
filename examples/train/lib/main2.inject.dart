// ignore_for_file: implementation_imports
// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:inject_annotation/inject_annotation.dart' as _i2;

import 'main2.dart' as _i1;

class MainComponent$Component implements _i1.MainComponent {
  factory MainComponent$Component.create({_i1.ChildModule? childModule}) =>
      MainComponent$Component._(childModule ?? _i1.ChildModule());

  MainComponent$Component._(_i1.ChildModule childModule) {
    final foo$Provider = _Foo$Provider();
    final fooBar$Provider = _FooBar$Provider();
    _app$Provider = _App$Provider(
      foo$Provider,
      fooBar$Provider,
    );
    _disposableListener$Provider = _DisposableListener$Provider();
    final firstListener$Provider = _FirstListener$Provider(childModule);
  }

  late final _App$Provider _app$Provider;

  late final _DisposableListener$Provider _disposableListener$Provider;

  @override
  _i1.App get app => _app$Provider.get();

  @override
  _i1.DisposableListener get disposableListener =>
      _disposableListener$Provider.get();
}

class _Foo$Provider implements _i2.Provider<_i1.Foo> {
  const _Foo$Provider();

  @override
  _i1.Foo get() => _i1.Foo();
}

class _FooBar$Provider implements _i2.Provider<_i1.FooBar> {
  _FooBar$Provider();

  _i1.FooBar? _singleton;

  @override
  _i1.FooBar get() => _singleton ??= _i1.FooBar();
}

class _App$Provider implements _i2.Provider<_i1.App> {
  _App$Provider(
    this._foo$Provider,
    this._fooBar$Provider,
  );

  final _Foo$Provider _foo$Provider;

  final _FooBar$Provider _fooBar$Provider;

  _i1.App? _singleton;

  @override
  _i1.App get() => _singleton ??= _i1.App(
        _foo$Provider.get(),
        _fooBar$Provider.get(),
      );
}

class _DisposableListener$Provider
    implements _i2.Provider<_i1.DisposableListener> {
  _DisposableListener$Provider();

  _i1.DisposableListener? _singleton;

  @override
  _i1.DisposableListener get() => _singleton ??= _i1.DisposableListener();
}

class _FirstListener$Provider implements _i2.Provider<_i1.FirstListener> {
  _FirstListener$Provider(this._module);

  final _i1.ChildModule _module;

  _i1.FirstListener? _singleton;

  @override
  _i1.FirstListener get() => _singleton ??= _module.firstListener();
}
