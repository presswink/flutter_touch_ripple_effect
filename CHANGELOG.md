# touch_ripple_effect changelog

## 3.1.1
* Fixed ripple color not clearing after tap animation completes in `TouchRippleEffect` and `TouchFeedback`
* Added smooth fade-out (`Interval(0.6, 1.0)`) and `Curves.easeOutQuad` expansion curves to `TouchRippleEffect`
* Reset animation controllers and conditionally removed the ripple `CustomPaint` overlay when idle (guarded with `mounted` checks)
* Clamped ripple opacity values to `[0.0, 1.0]`
* Added widget test verifying ripple clears after tap completion

## 3.1.0
* Added hover animation support (`hoverColor`, `hoverDuration`, `hoverScale`) for Web and Desktop
* Added full Web and Desktop pointer gesture support with `MouseRegion` and `HitTestBehavior.opaque`
* Improved ripple radius calculation using max corner distance across all device aspect ratios
* Refactored `TouchFeedback` with non-blocking `AnimationController` for smooth rendering
* Added complete multi-platform `example/` project with Web, Mobile, and Desktop support

## 3.0.0
* Converted from plugins to package

## 2.5.3
* `compile sdk set to 35 for android`
* `some bug fixed`


## 2.5.2
* `Deprecated imperative apply of Flutter's Gradle plugins issue fixed`

## 2.5.0
* `shadow property added` ([#23](https://github.com/presswink/flutter_touch_ripple_effect/issues/23))
* `typo issue fixed`
* `longPress property added` ([#18](https://github.com/presswink/flutter_touch_ripple_effect/issues/18))


## 2.4.0
* `build issue fixed` ([#20](https://github.com/Adityapanther/flutter_touch_ripple_effect/issues/20))
* `git action added` ([#20](https://github.com/Adityapanther/flutter_touch_ripple_effect/issues/20))

## 2.3.0
* `synchronous ripple effect feature added` ([#16](https://github.com/Adityapanther/flutter_touch_ripple_effect/issues/16))

## 2.2.5 
*  `No Directionality widget found.` issue fixed ([#12](https://github.com/Adityapanther/flutter_touch_ripple_effect/issues/14))

## 2.2.4
* kotlin and gradle version issue fixed ([#12](https://github.com/Adityapanther/flutter_touch_ripple_effect/issues/12))

## 2.2.3

* migrated to `null-safety` support.
## 2.1.3

* `onTap` method not working issue fixed.

## 2.1.2

* documentation bug fixed fixed

* `onTap` method delayed till ripple effect duration

## 2.1.1

* width and height properties added to TouchRippleEffect widget

* TouchRippleEffect widget onTap ripple effect not working issue fixed

## 2.0.0

* New TouchRippleEffect and TouchFeedback Widget added
* Some minor bug fixed

## 1.0.1

* At the place of overflow added clipBehaviour
* in pubspec.yaml file description added

## 1.0.0

* TODO: Describe initial release.
