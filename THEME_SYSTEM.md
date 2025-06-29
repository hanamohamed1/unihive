# نظام الثيم (Dark/Light Mode) في Unihive

## نظرة عامة
تم تنفيذ نظام ثيم متكامل في تطبيق Unihive يدعم الوضع الفاتح والداكن مع حفظ تفضيلات المستخدم.

## المكونات الرئيسية

### 1. ThemeCubit
- **الموقع**: `lib/features/settings/cubit/theme_cubit.dart`
- **الوظيفة**: التحكم في حالة الثيم وحفظ التفضيلات
- **الخصائص**:
  - `isDarkMode`: حالة الثيم الحالية
  - `isLoading`: حالة تحميل التفضيلات

### 2. AppTheme
- **الموقع**: `lib/core/utils/app_theme.dart`
- **الوظيفة**: تعريف الألوان والثيمات
- **المحتوى**:
  - ألوان للوضع الفاتح
  - ألوان للوضع الداكن
  - ثيمات Material Design

### 3. التكامل في main.dart
- استخدام `ThemeCubit` في `MultiBlocProvider`
- ربط `BlocBuilder` مع `ThemeCubit` لتحديث الثيم
- تطبيق `themeMode` بناءً على حالة `isDarkMode`

## كيفية العمل

### 1. تحميل التفضيلات
```dart
// عند بدء التطبيق
ThemeCubit() : super(const ThemeState()) {
  _loadThemePreference(); // تحميل من SharedPreferences
}
```

### 2. حفظ التفضيلات
```dart
// عند تغيير الثيم
void setThemeMode(bool isDarkMode) async {
  emit(state.copyWith(isDarkMode: isDarkMode));
  await _saveThemePreference(); // حفظ في SharedPreferences
}
```

### 3. تطبيق الثيم
```dart
// في main.dart
themeMode: themeState.isDarkMode ? ThemeMode.dark : ThemeMode.light,
```

## الشاشات المدعومة

### 1. شاشة Splash
- تستجيب للثيم المحدد
- تستخدم صور خلفية مختلفة للوضع الفاتح والداكن
- تتعامل مع حالة التحميل

### 2. شاشة Login
- ألوان النصوص والأزرار تتكيف مع الثيم
- خلفية الشاشة تتغير حسب الوضع
- حقول الإدخال تستخدم ألوان مناسبة

### 3. شاشة الإعدادات
- زر Dark Mode toggle
- يستخدم `ThemeCubit` بدلاً من `SettingsCubit`
- حفظ فوري للتغييرات

## الملفات المطلوبة

### الصور
- `assets/images/without.jpeg` - خلفية الوضع الفاتح
- `assets/images/with.jpeg` - خلفية الوضع الداكن
- `assets/images/logo.jpeg` - شعار التطبيق

### التبعيات
- `shared_preferences: ^2.3.2` - حفظ التفضيلات
- `flutter_bloc: ^9.1.0` - إدارة الحالة

## استكشاف الأخطاء

### مشكلة: شاشة Splash لا تظهر على الموبايل
**الحل**: تأكد من أن الصور موجودة في `assets/images/` وأنها مدرجة في `pubspec.yaml`

### مشكلة: شاشة Login داكنة دائماً
**الحل**: تأكد من أن `ThemeCubit` يتم تحميله بشكل صحيح وأن `SharedPreferences` يعمل

### مشكلة: الثيم لا يحفظ
**الحل**: تأكد من أن `_saveThemePreference()` يتم استدعاؤه عند تغيير الثيم

## كيفية الاستخدام

### تغيير الثيم برمجياً
```dart
// في أي مكان في التطبيق
context.read<ThemeCubit>().setThemeMode(true); // تفعيل الوضع الداكن
context.read<ThemeCubit>().setThemeMode(false); // تفعيل الوضع الفاتح
context.read<ThemeCubit>().toggleTheme(); // تبديل الثيم
```

### الوصول لحالة الثيم
```dart
// في BlocBuilder
BlocBuilder<ThemeCubit, ThemeState>(
  builder: (context, themeState) {
    final isDarkMode = themeState.isDarkMode;
    // استخدام isDarkMode لتحديد الألوان
  },
)
```

## ملاحظات مهمة
1. التطبيق يحفظ تفضيل الثيم تلقائياً
2. عند إعادة تشغيل التطبيق، يتم تطبيق الثيم المحفوظ
3. جميع الشاشات الجديدة يجب أن تدعم نظام الثيم
4. استخدم `AppTheme` للحصول على الألوان المناسبة 