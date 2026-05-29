import 'package:auto_route/auto_route.dart';
import 'package:social_network/features/auth/data/repositiories/auth_repository.dart';
import 'auto_router_config.gr.dart';

class AuthGuard extends AutoRouteGuard {
  final AuthRepository authRepository;

  AuthGuard(this.authRepository);

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) async {
    final token = await authRepository.getToken();
    
    if (token != null) {
      // Пользователь авторизован, пропускаем дальше
      resolver.next(true);
    } else {
      // Пользователь не авторизован, отправляем на логин
      router.push(const LoginRoute());
    }
  }
}
