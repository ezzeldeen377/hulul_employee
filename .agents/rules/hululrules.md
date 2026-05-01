---
trigger: always_on
glob: lib/**/*.dart
description: Project architecture and development rules for Hulul Employee.
---

# 🚀 Hulul Employee Architectural Rules

## 1. Feature-Based Structure (Strict)
Every feature MUST reside in its own folder under `lib/features/`.
Inside each feature, you MUST have only two primary layers:
- `data/`: `datasources/`, `models/`, `repositories/`
- `presentation/`: `cubit/`, `screens/`, `widgets/`

## 2. Data Layer Guidelines
- **Models**: Use plain class constructors with `fromJson` and `toJson`. **DO NOT** use Freezed or json_serializable.
- **DataSources**: Use `RemoteDataSource` to call `NetworkServices`. Wrap logic in `executeTryCatchData`.
- **Repositories**: Standardize on returning `Future<Either<AppException, T>>`. Call `dataSource` directly and wrap in `executeTryCatchRepo`. All mapping (JSON → Model) happens in Repository or Models, not DataSources.

## 3. Presentation Layer Guidelines
- **Cubit**: Each screen (or logical group) gets ONE Cubit. 
  - **Standard State**: Use a `status` enum named `ViewStatus` (initial, loading, success, empty, failure) for all screens.
  - **Responsibilities**: Cubits trigger repositories and emit states. No data manipulation or UI logic.
- **Screens**: MUST be `StatelessWidget`.
  - **Logic**: Only use `BlocBuilder/BlocListener` to decide which widget to render.
  - **NO helper methods**: `_buildBody()` or `_buildList()` are forbidden. Create separate widget classes in `presentation/widgets/`.
- **Widgets**:
  - Global reusable widgets go in `lib/core/widgets/`.
  - Feature-specific widgets go in `lib/features/<feature>/presentation/widgets/`.

## 4. Coding Standards & Improvements
- **Localization**: Use `.arb` files in `lib/core/l10n/`. NEVER hardcode strings.
- **Networking**: Use the `NetworkServices` singleton for all HTTP calls.
- **Dependency Injection**: Use `@injectable` and `@singleton`. Always run `flutter pub run build_runner build` after structural changes.
- **Performance**: Use `const` constructors wherever possible. Keep the widget tree shallow.
- **Error Handling**: Use `AppException` types defined in `lib/core/error_handler/exceptions.dart`. Errors must be handled in UI via status-based rendering.

## 5. Prohibited Libraries/Patterns
- ❌ No Riverpod, Provider, or GetX.
- ❌ No Freezed or Hooks.
- ❌ No logic inside `build` methods.
- ❌ No `StatefulWidget` in `screens/` (use logic-less widgets or Cubit for state).
