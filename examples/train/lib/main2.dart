import 'package:inject_annotation/inject_annotation.dart';

import 'main2.inject.dart' as g;

void main() {
  final component = MainComponent.create();
  final app = component.app;
  app.doSomething();
  final listener = component.disposableListener;
  listener.disposeAll();
}

/// Meaning of @provisionalListener
/// on @provides method in a Module: every object returned by that method
/// on getter in a Component: that single getter object will receive provision notifications.
///
/// Anti features --- The following are easy to support, but NOT A GOOD IDEA TO SUPPORT
/// on Class: every injected object of that class will receive provision notifications
/// on Constructor: every object injected by that constructor will receive provision notifications

@Component(
  modules: [ChildModule],
)
abstract class MainComponent {
  static const create = g.MainComponent$Component.create;

  @inject
  App get app;

  /// @provisionListener is marked on Component
  @inject
  @provisionListener
  DisposableListener get disposableListener;

  // ANTIFEATURE. DO NOT SUPPORT
  /// @provisionListener is marked on class
  // @inject
  // ThirdListener get thirdListener;

  // ANTIFEATURE. DO NOT SUPPORT
  /// @provisionListener is marked on constructor
  // @inject
  // SecondListener get secondListener;
}

@module
class ChildModule {
  /// @provisionListener is not marked in class, but only in this @provides method
  @provides
  @provisionListener
  @singleton
  FirstListener firstListener() {
    return FirstListener();
  }
}

/// @provisionListener is not marked in class, but only in the @provides method in its Module
class FirstListener implements ProvisionListener {
  @override
  void onProvision(ProvisionInvocation provision) {
    final obj = provision.provision();
    print('In First listener; ${obj.runtimeType} created');
  }
}

/// @provisionListener is marked on constructor
@inject
class SecondListener implements ProvisionListener {
  @provisionListener
  SecondListener(this.foo);

  final Foo foo;

  @override
  void onProvision(ProvisionInvocation provision) {
    final obj = provision.provision();
    print('In Second listener; ${obj.runtimeType} created');
  }
}

/// @provisionListener is marked on class
@inject
@singleton
@provisionListener
class ThirdListener implements ProvisionListener {
  ThirdListener(this.bar, this.secondListener);

  final Bar bar;
  final SecondListener secondListener;

  @override
  void onProvision(ProvisionInvocation provision) {
    final obj = provision.provision();
    print('In Third listener; ${obj.runtimeType} created');
  }
}

/////////////////////////  STANDARD STUFF //////////////////////
@inject
class Foo {}

@inject
class Bar {
  const Bar(this.fooBar);

  final FooBar fooBar;
}

@inject
@singleton
class FooBar implements Disposable {
  @override
  void dispose() {
    print("Disposing FooBar instance");
  }
}

@singleton
@inject
class App implements Disposable {
  final Foo foo;
  final FooBar foobar;

  App(this.foo, this.foobar);

  @override
  void dispose() {
    print("Disposing App instance");
  }

  void doSomething() {
    print("APP: DOING SOMETHING");
  }
}

@singleton
@inject
class DisposableListener implements ProvisionListener {
  final List<Disposable> _disposables = [];

  @override
  void onProvision(ProvisionInvocation provision) {
    final obj = provision.provision();
    if (obj is Disposable) {
      _disposables.add(obj);
    }
  }

  void disposeAll() {
    for (final disposable in _disposables) {
      disposable.dispose();
    }
    _disposables.clear();
  }
}

abstract interface class Disposable {
  void dispose();
}
