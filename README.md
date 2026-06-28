# Flutter Pagination — Infinite Scroll with Cubit

A Flutter project demonstrating infinite scroll pagination using `flutter_bloc`, `infinite_scroll_pagination`, and `dio`.

---

## Features

- Infinite scroll with automatic page loading
- Pull to refresh
- Error handling per page with retry support
- Cubit-based state management

---

## Project Structure

```
lib/
├── models/
│      └── user_model.dart
├── repositories/
│      └── user_repository.dart
├── cubit/
│      └── users_cubit.dart
├── states/
│      └── users_state.dart
├── screens/
│   └── widgets/
│       └── user_card.dart
│   └── users_screen.dart
└── main.dart 
```

---

## Dependencies

```yaml
dependencies:
  flutter_bloc: ^8.1.6
  bloc: ^8.1.4
  dio: ^5.4.3
  infinite_scroll_pagination: ^4.0.0
```

---

## How It Works

The `PagingController` drives the pagination. When the user scrolls to the bottom, it fires a page request that triggers `fetchUsers(page)` in the cubit. The cubit calls the repository, then emits a new state. The `BlocListener` in the screen picks up the state and feeds the result back to the `PagingController`.

```
User scrolls to bottom
        ↓
PagingController requests next page
        ↓
UsersCubit.fetchUsers(page)
        ↓
UserRepository → Dio → API
        ↓
emit UsersSuccess / UsersFailure
        ↓
BlocListener updates PagingController
        ↓
List updates on screen
```

---

## States

| State | When |
|-------|------|
| `UsersInitial` | App starts or after refresh |
| `UsersLoading` | First page loading |
| `UsersLoadingMore` | Loading a new page while list is visible |
| `UsersSuccess` | Page loaded successfully |
| `UsersFailure` | Request failed |

---