import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AccountScreenState extends Equatable {
  const AccountScreenState({
    this.selectedSection = 'account',
    this.notificationsEnabled = true,
    this.isDarkModeEnabled = false,
    this.languageCode = 'en',
  });

  final String selectedSection;
  final bool notificationsEnabled;
  final bool isDarkModeEnabled;
  final String languageCode;

  AccountScreenState copyWith({
    String? selectedSection,
    bool? notificationsEnabled,
    bool? isDarkModeEnabled,
    String? languageCode,
  }) {
    return AccountScreenState(
      selectedSection: selectedSection ?? this.selectedSection,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      isDarkModeEnabled: isDarkModeEnabled ?? this.isDarkModeEnabled,
      languageCode: languageCode ?? this.languageCode,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        selectedSection,
        notificationsEnabled,
        isDarkModeEnabled,
        languageCode,
      ];
}

class AccountScreenCubit extends Cubit<AccountScreenState> {
  AccountScreenCubit() : super(const AccountScreenState());

  void selectSection(String section) {
    emit(state.copyWith(selectedSection: section));
  }

  void toggleNotifications() {
    emit(
      state.copyWith(
        notificationsEnabled: !state.notificationsEnabled,
      ),
    );
  }

  void toggleDarkMode() {
    emit(
      state.copyWith(
        isDarkModeEnabled: !state.isDarkModeEnabled,
      ),
    );
  }

  void changeLanguage(String languageCode) {
    emit(state.copyWith(languageCode: languageCode));
  }
}
