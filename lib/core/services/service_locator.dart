import 'package:get_it/get_it.dart';
import 'package:movies_app/features/auth/register/data/repos/register_repo_impl.dart';

import 'firebase_service/firebase_services.dart';

final getIt = GetIt.instance;

void serviceLocator() {
  getIt.registerSingleton<FirebaseAuthServices>(FirebaseAuthServices());
  getIt.registerSingleton<RegisterRepoImpl>(
    RegisterRepoImpl(firebaseAuthServices: getIt<FirebaseAuthServices>()),
  );
}
