# Анимация

Раздел 19 курса «Изучаем Flutter». Все уроки — экраны одного приложения [animation_lessons](animation_lessons).

| Урок | Файл | Что показано |
|---|---|---|
| AnimationController и Animation | `pages/controller_page.dart` | `AnimationController`, `vsync`, `Tween`, `addListener` + `setState`, `dispose` |
| Контроль за ходом анимации | `pages/status_page.dart` | `addStatusListener` (туда-обратно), `forward` / `reverse` / `stop` / `repeat`, Slider по `controller.value`, `RotationTransition` |
| Анимация на основе кривых (Curves) | `pages/curves_page.dart` | `CurvedAnimation`, выбор кривой, `AnimatedBuilder` |
| Одновременная анимация | `pages/simultaneous_page.dart` | `AnimatedWidget`, несколько Tween на одном контроллере (прозрачность, размер, поворот, цвет) |
| Поэтапная анимация | `pages/staggered_page.dart` | `Interval` для каждого этапа, `EdgeInsetsTween`, `BorderRadiusTween`, `ColorTween`; неявная анимация `AnimatedContainer` |

```
cd Animation/animation_lessons
flutter pub get
flutter run
```
