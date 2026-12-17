// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get activityClasses => 'صفوفه — اضغط صفاً لعرض سجل الحضور وتنزيله';

  @override
  String get activityClassesEmpty => 'لا صفوف مُسندة إليه.';

  @override
  String get deleteAccount => 'حذف الحساب';

  @override
  String get deleteAccountBody =>
      'يُحذف حساب الدخول (البريد وكلمة المرور) ورسائلك الخاصة وربط هذا الهاتف بالإشعارات، ثم تخرج من التطبيق.\n\nتبقى سجلات الحضور التي سجّلتها واسمك في قائمة تدريسيي القسم لأنها سجلات رسمية للقسم؛ لحذف اسمك منها راسل إدارة القسم.\n\nيمكنك تفعيل الحساب من جديد بالبريد نفسه ما دام القسم يضيفك.';

  @override
  String get deleteAccountPassword => 'اكتب كلمة المرور للتأكيد';

  @override
  String get deleteAccountConfirm => 'حذف نهائياً';

  @override
  String get deleteAccountDone => 'حُذف الحساب.';

  @override
  String deleteAccountPending(int count) {
    return 'لا يمكن حذف الحساب: توجد $count سجلات غير مرفوعة. اتصل بالإنترنت وانتظر الرفع أولاً.';
  }

  @override
  String get menuDaily => 'المتابعة اليومية';

  @override
  String get menuStudents => 'الطلبة والغياب';

  @override
  String get menuData => 'البيانات والحسابات';

  @override
  String get menuCommunication => 'التواصل';

  @override
  String get menuSystem => 'الإعدادات والنظام';

  @override
  String get menuWarnings => 'النسب والإنذارات';

  @override
  String get menuDataFix => 'تصحيح البيانات';

  @override
  String get menuYear => 'إعدادات السنة';

  @override
  String get navCourses => 'موادي';

  @override
  String get backAgainToExit => 'اضغط رجوع مرة أخرى للخروج';

  @override
  String get appTitle => 'نظام الحضور والغياب';

  @override
  String get universityName => 'جامعة البصرة';

  @override
  String get collegeName => 'كلية التربية للعلوم الصرفة';

  @override
  String get departmentName => 'قسم علوم الحاسوب';

  @override
  String get ok => 'حسناً';

  @override
  String get cancel => 'إلغاء';

  @override
  String get save => 'حفظ';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get close => 'إغلاق';

  @override
  String get confirm => 'تأكيد';

  @override
  String get delete => 'حذف';

  @override
  String get loading => 'جارٍ التحميل…';

  @override
  String errorGeneric(String error) {
    return 'حدث خطأ غير متوقع: $error';
  }

  @override
  String get permissionDenied => 'لا تملك صلاحية هذا الإجراء.';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get languageSwitch => 'English';

  @override
  String get toggleTheme => 'تبديل الوضع الليلي';

  @override
  String get loginTitle => 'تسجيل الدخول';

  @override
  String get activateTitle => 'تفعيل حساب جديد';

  @override
  String get emailLabel => 'البريد الجامعي';

  @override
  String get passwordLabel => 'كلمة المرور';

  @override
  String get confirmPasswordLabel => 'تأكيد كلمة المرور';

  @override
  String get showPassword => 'إظهار كلمة المرور';

  @override
  String get signIn => 'دخول';

  @override
  String get activate => 'تفعيل الحساب';

  @override
  String get forgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get haveNoAccount => 'أول مرة؟ فعّل حسابك';

  @override
  String get haveAccount => 'لديك حساب مفعَّل؟ سجّل الدخول';

  @override
  String get activateHint =>
      'يفعّل التدريسي حسابه بالبريد الذي أضافته إدارة القسم، ثم يؤكّده من الرسالة المرسلة إلى بريده.';

  @override
  String get resetPasswordTitle => 'استعادة كلمة المرور';

  @override
  String get resetPasswordBody =>
      'أدخل بريدك وسنرسل إليك رابطاً لتعيين كلمة مرور جديدة. الرابط يصل فقط لبريد فُعِّل من قبل؛ إن كان حسابك جديداً أو غيّرت الإدارة بريدك فاضغط «إلغاء» ثم «أول مرة؟ فعّل حسابك».';

  @override
  String get sendLink => 'إرسال الرابط';

  @override
  String get passwordResetSent =>
      'إن كان البريد مفعَّلاً فستصلك رسالة خلال دقائق (تفقّد مجلد Spam أيضاً). لم تصل؟ فعّل حسابك من «أول مرة؟ فعّل حسابك».';

  @override
  String get validationRequired => 'هذا الحقل مطلوب';

  @override
  String get validationEmail => 'صيغة البريد غير صحيحة';

  @override
  String get validationPasswordLength => 'كلمة المرور 8 أحرف على الأقل';

  @override
  String get validationPasswordMatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get authInvalidCredentials =>
      'البريد أو كلمة المرور غير صحيحة، أو لم يُفعَّل هذا البريد بعد (فعّله من «أول مرة؟ فعّل حسابك»).';

  @override
  String get authInvalidEmail => 'صيغة البريد غير صحيحة.';

  @override
  String get authEmailInUse =>
      'هذا البريد مفعَّل مسبقاً. سجّل الدخول أو استعد كلمة المرور.';

  @override
  String get authWeakPassword => 'كلمة المرور ضعيفة؛ اختر كلمة أطول.';

  @override
  String get authUserDisabled => 'هذا الحساب معطَّل. راجع إدارة القسم.';

  @override
  String get authTooManyRequests => 'محاولات كثيرة. حاول بعد قليل.';

  @override
  String get authNetwork =>
      'لا يوجد اتصال بالإنترنت. تسجيل الدخول أول مرة يتطلب اتصالاً.';

  @override
  String authUnknown(String code) {
    return 'تعذّر إكمال العملية ($code).';
  }

  @override
  String get verifyTitle => 'تأكيد البريد';

  @override
  String verifyBody(String email) {
    return 'أرسلنا رابط تأكيد إلى $email. افتح الرسالة واضغط الرابط، ثم عد إلى هنا.\nلم تصل خلال دقيقتين؟ ابحث في مجلد الرسائل غير المرغوب فيها (Spam) عن رسالة من noreply.';
  }

  @override
  String get verifyDone => 'أكّدت بريدي';

  @override
  String get verifyResend => 'إعادة إرسال الرابط';

  @override
  String get verifySent => 'أُرسل رابط جديد.';

  @override
  String get verifyNotYet =>
      'لم يُؤكَّد البريد بعد. تحقق من مجلد الرسائل غير المرغوب فيها.';

  @override
  String get notProvisionedTitle => 'الحساب غير مضاف';

  @override
  String notProvisionedBody(String email) {
    return 'البريد $email غير مسجَّل في النظام بعد. أرسل طلب انضمام أدناه، أو اطلب من إدارة القسم إضافتك.';
  }

  @override
  String get suspendedTitle => 'الحساب موقوف';

  @override
  String get suspendedBody => 'أُوقف هذا الحساب من إدارة القسم.';

  @override
  String get profileErrorTitle => 'تعذّر تحميل الحساب';

  @override
  String get profileErrorBody => 'تحقق من الاتصال ثم أعد المحاولة.';

  @override
  String get configErrorTitle => 'إعداد Firebase غير مكتمل';

  @override
  String get configErrorBody =>
      'شغّل الأمر flutterfire configure لتوليد lib/firebase_options.dart ثم أعد بناء التطبيق.';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navImport => 'الاستيراد';

  @override
  String get navAssignments => 'الربط';

  @override
  String get navProfile => 'الملف الشخصي';

  @override
  String get roleSuperAdmin => 'مدير عام';

  @override
  String get roleDeputyAdmin => 'مدير ثانٍ';

  @override
  String get roleStageManager => 'مسؤول مرحلة';

  @override
  String get roleTeacher => 'تدريسي';

  @override
  String get level1 => 'المرحلة الأولى';

  @override
  String get level2 => 'المرحلة الثانية';

  @override
  String get level3 => 'المرحلة الثالثة';

  @override
  String get level4 => 'المرحلة الرابعة';

  @override
  String get shiftMorning => 'صباحي';

  @override
  String get shiftEvening => 'مسائي';

  @override
  String stageLabel(String level, String shift) {
    return '$level — $shift';
  }

  @override
  String get statusContinuing => 'مستمر';

  @override
  String get statusPostponed => 'مؤجل';

  @override
  String get statusFailedByAbsence => 'راسب بالغياب';

  @override
  String get statusWithdrawn => 'منسحب';

  @override
  String get statusTransferredIn => 'منقول إلى القسم';

  @override
  String get theoryLabel => 'نظري';

  @override
  String get practicalLabel => 'عملي';

  @override
  String groupLabel(String name) {
    return 'مجموعة $name';
  }

  @override
  String sectionLabel(String name) {
    return 'شعبة $name';
  }

  @override
  String get allSections => 'كل الشعب';

  @override
  String homeWelcome(String name) {
    return 'أهلاً، $name';
  }

  @override
  String get homeRoles => 'صلاحياتك';

  @override
  String get homeStageScopes => 'المراحل المسندة إليك';

  @override
  String get homeMyCourses => 'موادي';

  @override
  String get homeNoCourses => 'لم تُسند إليك مواد بعد.';

  @override
  String get homeSetupTitle => 'تهيئة البيانات الأساسية';

  @override
  String get homeSetupBody =>
      'لم تُنشأ المراحل الثمان أو السنة الدراسية النشطة بعد.';

  @override
  String get homeSetupAction => 'تهيئة الآن';

  @override
  String get homeSetupDone => 'تمت التهيئة.';

  @override
  String homeActiveYear(String year, String semester) {
    return 'السنة الدراسية $year — الفصل $semester';
  }

  @override
  String get homeQuickActions => 'إجراءات سريعة';

  @override
  String get homeImportAction => 'استيراد الطلبة والتدريسيين والمواد';

  @override
  String get homeAssignAction => 'ربط التدريسيين بالمواد والمجاميع';

  @override
  String pendingUploads(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سجل بانتظار الرفع',
      many: '$count سجلاً بانتظار الرفع',
      few: '$count سجلات بانتظار الرفع',
      two: 'سجلّان بانتظار الرفع',
      one: 'سجل واحد بانتظار الرفع',
      zero: 'لا توجد سجلات بانتظار الرفع',
    );
    return '$_temp0';
  }

  @override
  String get profileTitle => 'الملف الشخصي';

  @override
  String get profileTheme => 'المظهر';

  @override
  String get themeSystem => 'حسب النظام';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'ليلي';

  @override
  String get profileLanguage => 'اللغة';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'English';

  @override
  String get profilePhone => 'الهاتف';

  @override
  String get profilePhoneSaved => 'حُفظ رقم الهاتف.';

  @override
  String get profileChangePassword => 'تغيير كلمة المرور';

  @override
  String get profileResetLinkSent => 'أُرسل رابط تغيير كلمة المرور إلى بريدك.';

  @override
  String get signOutConfirm => 'هل تريد تسجيل الخروج؟';

  @override
  String signOutPending(int count) {
    return 'لا يمكن تسجيل الخروج: توجد $count سجلات غير مرفوعة. اتصل بالإنترنت وانتظر الرفع أولاً.';
  }

  @override
  String get importTitle => 'استيراد البيانات';

  @override
  String get importStudents => 'الطلبة';

  @override
  String get importTeachers => 'التدريسيون';

  @override
  String get importCourses => 'المواد';

  @override
  String get importStep1 => '١. نزّل القالب واملأه';

  @override
  String get importStep2 => '٢. اختر الملف (xlsx أو csv)';

  @override
  String get importDownloadTemplate => 'تنزيل القالب';

  @override
  String get importTemplateSaved => 'حُفظ القالب.';

  @override
  String get importPickFile => 'اختيار ملف';

  @override
  String importFileName(String name) {
    return 'الملف: $name';
  }

  @override
  String get importUpdateExistingStudents =>
      'تحديث الموجود حسب الرقم الجامعي بدل تجاوزه';

  @override
  String get importUpdateExistingTeachers =>
      'تحديث الموجود حسب البريد بدل تجاوزه';

  @override
  String get importUpdateExistingCourses =>
      'تحديث الموجود حسب رمز المادة والمرحلة بدل تجاوزه';

  @override
  String get importDefaultStage => 'المرحلة الافتراضية (إن لم يحددها الملف)';

  @override
  String get importDefaultStageNone => 'من الملف';

  @override
  String get importDefaultSemester => 'الفصل الافتراضي (إن لم يحدده الملف)';

  @override
  String get importPreviewTitle => 'معاينة قبل الحفظ';

  @override
  String importSummaryCreate(int count) {
    return 'جديد: $count';
  }

  @override
  String importSummaryUpdate(int count) {
    return 'تحديث: $count';
  }

  @override
  String importSummarySkip(int count) {
    return 'متجاوَز: $count';
  }

  @override
  String importSummaryInvalid(int count) {
    return 'أخطاء: $count';
  }

  @override
  String importSummaryWarnings(int count) {
    return 'تحذيرات: $count';
  }

  @override
  String get importFilterAll => 'كل الصفوف';

  @override
  String get importFilterProblems => 'المشكلات فقط';

  @override
  String importRow(String row) {
    return 'الصف $row';
  }

  @override
  String importSave(int count) {
    return 'حفظ ($count)';
  }

  @override
  String get importSaving => 'جارٍ الحفظ…';

  @override
  String get importConfirmTitle => 'تأكيد الحفظ';

  @override
  String importConfirmBody(String created, String updated) {
    return 'سيُضاف $created ويُحدَّث $updated. الصفوف التي فيها أخطاء أو المتجاوَزة لن تُحفظ.';
  }

  @override
  String importDone(String created, String updated) {
    return 'تم الحفظ: أُضيف $created وحُدِّث $updated.';
  }

  @override
  String importFailures(int count, String rows) {
    return 'تعذّر حفظ $count صفوف: $rows';
  }

  @override
  String get importNoRowsMatch => 'لا توجد صفوف تطابق التصفية.';

  @override
  String get importNotAllowed => 'لا تملك صلاحية الاستيراد.';

  @override
  String get importReading => 'جارٍ قراءة الملف…';

  @override
  String get actionCreate => 'جديد';

  @override
  String get actionUpdate => 'تحديث';

  @override
  String get actionSkip => 'تجاوز';

  @override
  String get actionInvalid => 'خطأ';

  @override
  String issueMissingColumn(String column) {
    return 'العمود «$column» غير موجود في الملف.';
  }

  @override
  String get issueNoDataRows => 'الملف لا يحتوي صفوف بيانات.';

  @override
  String issueEmptyField(String field) {
    return 'الحقل «$field» فارغ.';
  }

  @override
  String issueInvalidLevel(String value) {
    return 'المرحلة «$value» غير معروفة (الأولى–الرابعة).';
  }

  @override
  String issueInvalidShift(String value) {
    return 'الدراسة «$value» غير معروفة (صباحي/مسائي).';
  }

  @override
  String issueInvalidStatus(String value) {
    return 'الحالة «$value» غير معروفة.';
  }

  @override
  String issueInvalidYesNo(String value) {
    return 'القيمة «$value» يجب أن تكون نعم أو لا.';
  }

  @override
  String issueInvalidSemester(String value) {
    return 'الفصل «$value» يجب أن يكون 1 أو 2.';
  }

  @override
  String issueInvalidUnits(String value) {
    return 'الوحدات «$value» يجب أن تكون عدداً صحيحاً موجباً.';
  }

  @override
  String issueInvalidEmail(String value) {
    return 'البريد «$value» غير صالح.';
  }

  @override
  String issueStageNotAllowed(String stage) {
    return 'لا تملك صلاحية على $stage.';
  }

  @override
  String issueDuplicateIdInFile(String row) {
    return 'الرقم الجامعي مكرر (ورد في الصف $row).';
  }

  @override
  String issueDuplicateEmailInFile(String row) {
    return 'البريد مكرر (ورد في الصف $row).';
  }

  @override
  String issueDuplicateCodeInFile(String value, String row) {
    return 'المادة $value مكررة (وردت في الصف $row).';
  }

  @override
  String get issueProtectedAdmin => 'الحساب لمدير؛ لا يعدّله إلا المدير العام.';

  @override
  String issueDuplicateNameInFile(String row) {
    return 'الاسم مكرر (ورد في الصف $row) — تأكد أنهما شخصان مختلفان.';
  }

  @override
  String issueNameMatchesOther(String value) {
    return 'يوجد طالب بالاسم نفسه برقم جامعي آخر ($value).';
  }

  @override
  String get issueNameNotFourPart => 'الاسم ليس رباعياً.';

  @override
  String get issueExistsWillSkip =>
      'موجود مسبقاً — سيُتجاوز (فعّل «تحديث الموجود» لتحديثه).';

  @override
  String get issueExistsWillUpdate => 'موجود مسبقاً — سيُحدَّث.';

  @override
  String issueMovesStage(String from, String to) {
    return 'سينتقل الطالب من $from إلى $to.';
  }

  @override
  String get fieldFullName => 'الاسم الرباعي';

  @override
  String get fieldUniversityId => 'الرقم الجامعي';

  @override
  String get fieldLevel => 'المرحلة';

  @override
  String get fieldShift => 'الدراسة';

  @override
  String get fieldSection => 'الشعبة';

  @override
  String get fieldStatus => 'الحالة';

  @override
  String get fieldCarryOver => 'محمّل';

  @override
  String get fieldName => 'الاسم';

  @override
  String get fieldTitle => 'اللقب العلمي';

  @override
  String get fieldEmail => 'البريد';

  @override
  String get fieldPhone => 'الهاتف';

  @override
  String get fieldCode => 'رمز المادة';

  @override
  String get fieldCourseName => 'اسم المادة';

  @override
  String get fieldSemester => 'الفصل';

  @override
  String get fieldUnits => 'الوحدات';

  @override
  String get fieldHasPractical => 'فيها عملي';

  @override
  String get fileUnsupported => 'صيغة الملف غير مدعومة. استعمل xlsx أو csv.';

  @override
  String get fileLegacyXls =>
      'صيغة xls القديمة غير مدعومة. احفظ الملف من Excel بصيغة «مصنف Excel (.xlsx)».';

  @override
  String get fileNotUtf8 =>
      'ترميز ملف CSV غير مدعوم. احفظه من Excel بصيغة «CSV UTF-8».';

  @override
  String get fileCorrupt => 'تعذّرت قراءة الملف؛ قد يكون تالفاً.';

  @override
  String get fileEmpty => 'الملف فارغ.';

  @override
  String get assignmentsTitle => 'ربط التدريسيين بالمواد';

  @override
  String get assignmentsPickStage => 'المرحلة';

  @override
  String get assignmentsNoStages => 'لا توجد مراحل ضمن صلاحيتك.';

  @override
  String get assignmentsNoCourses =>
      'لا توجد مواد لهذه المرحلة. استورد المواد أولاً.';

  @override
  String assignmentsCourseInfo(String code, String units, String semester) {
    return '$code · $units وحدات · الفصل $semester';
  }

  @override
  String get assignmentsTheory => 'النظري';

  @override
  String get assignmentsPractical => 'العملي';

  @override
  String get assignmentsNoTheoryTeacher => 'لم يُسند النظري بعد.';

  @override
  String get assignmentsNoGroups => 'لا توجد مجاميع عملي بعد.';

  @override
  String assignmentsGroupStudents(String name, int count) {
    return '$name · عدد الطلبة: $count';
  }

  @override
  String get assignmentsAssignTheory => 'إسناد النظري';

  @override
  String assignmentsAssignGroup(String name) {
    return 'إسناد $name';
  }

  @override
  String get assignmentsTeacher => 'التدريسي';

  @override
  String get assignmentsSection => 'الشعبة';

  @override
  String get assignmentsSaved => 'تم الإسناد.';

  @override
  String get assignmentsRemoveTitle => 'إلغاء الإسناد';

  @override
  String assignmentsRemoveBody(String teacher, String target) {
    return 'إلغاء إسناد $teacher من $target؟';
  }

  @override
  String get assignmentsRemoved => 'أُلغي الإسناد.';

  @override
  String get assignmentsCreateGroups => 'إنشاء / إعادة توزيع المجاميع';

  @override
  String get assignmentsGroupCount => 'عدد المجاميع';

  @override
  String assignmentsDistributeBody(int count, String stage) {
    return 'سيوزَّع $count طالباً مستمراً من $stage على المجاميع بالتساوي أبجدياً. المجاميع الزائدة تُحذف مع إسناداتها.';
  }

  @override
  String get assignmentsDistribute => 'توزيع';

  @override
  String assignmentsDistributed(int count) {
    return 'وُزِّع الطلبة على $count مجاميع.';
  }

  @override
  String get assignmentsNoTeachers =>
      'لا يوجد تدريسيون. استورد التدريسيين أولاً.';

  @override
  String get assignmentsNoStudents =>
      'لا يوجد طلبة مستمرون في هذه المرحلة لتوزيعهم.';

  @override
  String get assignmentsAlreadyAssigned => 'هذا الإسناد موجود مسبقاً.';

  @override
  String get assignmentsSearchTeacher => 'ابحث باسم التدريسي أو بريده';

  @override
  String updateAvailable(String version) {
    return 'إصدار جديد ($version) متاح';
  }

  @override
  String get updateDownload => 'تنزيل';

  @override
  String get updateLater => 'لاحقاً';

  @override
  String get updateRequiredTitle => 'يجب تحديث التطبيق';

  @override
  String updateRequiredBody(String installed) {
    return 'الإصدار المثبّت ($installed) لم يعد مدعوماً. ثبّت الإصدار الجديد فوقه مباشرة، وستبقى بياناتك المحلية كما هي.';
  }

  @override
  String get updateNoLink => 'رابط التنزيل غير مضبوط بعد؛ راجع إدارة القسم.';

  @override
  String updateOpenFailed(String url) {
    return 'تعذّر فتح الرابط: $url';
  }

  @override
  String get navAccounts => 'الحسابات';

  @override
  String get accountsTitle => 'الحسابات والصلاحيات';

  @override
  String get accountsAdd => 'إضافة حساب';

  @override
  String get accountsAddHint =>
      'بعد الإضافة يفعّل صاحب البريد حسابه من «أول مرة؟ فعّل حسابك».';

  @override
  String get accountsSearch => 'بحث بالاسم أو البريد';

  @override
  String get accountsEmpty => 'لا توجد حسابات مطابقة.';

  @override
  String get accountsSuspended => 'موقوف';

  @override
  String get accountsLocked => 'حساب مدير؛ يعدّله المدير العام فقط.';

  @override
  String accountsRequestsTitle(int count) {
    return 'طلبات الانضمام ($count)';
  }

  @override
  String accountsRequestedOn(String date) {
    return 'طُلب في $date';
  }

  @override
  String get accountsApprove => 'قبول';

  @override
  String get accountsReject => 'رفض';

  @override
  String get accountsRejectTitle => 'رفض الطلب';

  @override
  String accountsRejectBody(String email) {
    return 'رفض طلب $email؟ يستطيع صاحبه إرسال طلب جديد.';
  }

  @override
  String accountsApproved(String name) {
    return 'أُضيف $name، ويدخل الآن تلقائياً.';
  }

  @override
  String get accountsRejected => 'رُفض الطلب.';

  @override
  String accountsCreated(String email) {
    return 'أُضيف $email. أخبر صاحبه أن يفعّل حسابه من التطبيق.';
  }

  @override
  String get accountsSaved => 'حُفظ الحساب.';

  @override
  String get accountsExists => 'يوجد حساب بهذا البريد؛ عدّله من القائمة.';

  @override
  String get accountEditNew => 'حساب جديد';

  @override
  String get accountEditApprove => 'قبول طلب الانضمام';

  @override
  String get accountEditTitle => 'تعديل الحساب';

  @override
  String get accountRoles => 'الصلاحيات';

  @override
  String get accountStageScopes => 'المراحل التي يديرها';

  @override
  String get accountActive => 'الحساب فعّال';

  @override
  String get accountActiveHint => 'الحساب الموقوف لا يصل إلى أي بيانات.';

  @override
  String get accountSelfLocked =>
      'لا يمكنك تغيير صلاحياتك أو إيقاف حسابك بنفسك.';

  @override
  String get accountIssueRole => 'اختر صلاحية واحدة على الأقل.';

  @override
  String get accountIssueStage => 'اختر مرحلة واحدة على الأقل لمسؤول المرحلة.';

  @override
  String homeAccessRequests(int count) {
    return 'طلبات انضمام بانتظار موافقتك: $count';
  }

  @override
  String get joinTitle => 'طلب الانضمام';

  @override
  String get joinBody =>
      'أرسل طلباً إلى إدارة القسم، وستدخل تلقائياً بعد الموافقة.';

  @override
  String get joinName => 'اسمك الكامل';

  @override
  String get joinNote => 'ملاحظة للإدارة (اختياري)';

  @override
  String get joinNoteHint => 'مثل اللقب العلمي أو المرحلة التي تدرّسها';

  @override
  String get joinSubmit => 'إرسال طلب الانضمام';

  @override
  String get joinSent => 'أُرسل طلبك.';

  @override
  String joinPending(String date) {
    return 'طلبك مُرسَل منذ $date وبانتظار موافقة الإدارة. ستدخل تلقائياً بعد الموافقة.';
  }

  @override
  String get joinCancel => 'إلغاء الطلب';

  @override
  String get joinCancelled => 'أُلغي الطلب.';

  @override
  String get attPresent => 'حاضر';

  @override
  String get attAbsent => 'غائب';

  @override
  String get attLate => 'متأخر';

  @override
  String get attExcused => 'مُجاز';

  @override
  String get recordAction => 'تسجيل الحضور';

  @override
  String get homeOpenRegister => 'عرض السجل';

  @override
  String get registerAction => 'سجل الحضور';

  @override
  String get homeRecordOnPhone =>
      'يُسجَّل الحضور من تطبيق الهاتف (يعمل دون اتصال).';

  @override
  String get homeDownloading => 'جارٍ تنزيل موادك وطلبتك…';

  @override
  String get recordDate => 'التاريخ';

  @override
  String recordLectureN(int n) {
    return 'المحاضرة $n';
  }

  @override
  String get recordNewLecture => 'محاضرة جديدة';

  @override
  String get recordSearch => 'بحث بالاسم أو الرقم الجامعي';

  @override
  String get recordTapHint =>
      'اضغط على الطالب للتبديل بين حاضر وغائب، واضغط مطوّلاً لاختيار «متأخر» أو «مُجاز» أو كتابة ملاحظة.';

  @override
  String get recordNote => 'ملاحظة';

  @override
  String get recordSave => 'حفظ الحضور';

  @override
  String get recordSaved =>
      'حُفظ على الهاتف، ويُرفع تلقائياً عند توفّر الاتصال.';

  @override
  String get recordNothingChanged => 'لا تغييرات منذ آخر حفظ.';

  @override
  String groupInSection(String name, String section) {
    return 'مجموعة $name · شعبة $section';
  }

  @override
  String get studentsGroupsChoose => 'اختر المجموعة';

  @override
  String studentsGroupsPickInSection(String section) {
    return 'اختر مجموعته في شعبة $section';
  }

  @override
  String get assignmentsBySection => 'داخل كل شعبة';

  @override
  String get assignmentsBySectionHelp =>
      'لكل شعبة مجاميعها، أبجدياً داخل الشعبة: مثلاً A وB وC للشعبة أ، وD وE وF للشعبة ب.';

  @override
  String get assignmentsGroupCountPerSection => 'عدد المجاميع لكل شعبة';

  @override
  String assignmentsDistributeAllCourses(int count) {
    return 'التوزيع نفسه للمواد العملية الأخرى في المرحلة ($count)';
  }

  @override
  String assignmentsDistributedBySection(int count, int courses) {
    return 'وُزِّع الطلبة على $count مجاميع في كل شعبة، في $courses مادة.';
  }

  @override
  String get recordDelete => 'حذف هذه المحاضرة';

  @override
  String get recordDeleteTitle => 'حذف هذه المحاضرة؟';

  @override
  String recordDeleteBody(int lecture, String date) {
    return 'تُحذف المحاضرة $lecture يوم $date مع حضورها من هذا الهاتف ومن الخادم، ولا يُحتسب غيابها. استعمله لمحاضرة سُجّلت بالخطأ. لا يمكن التراجع، ويحتاج اتصالاً بالإنترنت.';
  }

  @override
  String get recordDeleteConfirm => 'حذف';

  @override
  String get recordDeleted => 'حُذفت المحاضرة.';

  @override
  String get recordDeleteOffline =>
      'حذف المحاضرة يحتاج اتصالاً بالإنترنت. حاول عند توفّره.';

  @override
  String get recordDeleteBusy => 'المزامنة جارية. حاول بعد لحظات.';

  @override
  String get recordDeleteLocked =>
      'انتهت مهلة هذه المحاضرة، فلا يحذفها إلا مسؤول المرحلة أو الإدارة.';

  @override
  String get recordConfirmTitle => 'مراجعة قبل الحفظ';

  @override
  String recordConfirmAbsent(int count) {
    return 'الغائبون ($count)';
  }

  @override
  String get recordConfirmNoAbsent => 'لا يوجد غائب في هذه المحاضرة.';

  @override
  String get recordConfirmSave => 'تأكيد الحفظ';

  @override
  String get recordConfirmBack => 'رجوع للتعديل';

  @override
  String get recordLocked =>
      'انتهت مهلة التعديل لهذه المحاضرة؛ أي تعديل الآن يكون عبر مسؤول المرحلة.';

  @override
  String get recordLockedOverride =>
      'المحاضرة مقفلة للتدريسي، ويمكنك تعديلها بصفتك مسؤولاً.';

  @override
  String recordLocksAt(String date, String time) {
    return 'يُقفل التعديل $date $time';
  }

  @override
  String get recordFuture => 'لا يمكن تسجيل حضور يوم لم يأتِ بعد.';

  @override
  String get recordNoStudents =>
      'لا يوجد طلبة لهذه المادة على الهاتف. اضغط «مزامنة الآن» بعد أن تضيفهم الإدارة.';

  @override
  String get recordNeedSync =>
      'لم تُنزَّل بيانات السنة الدراسية بعد. اتصل بالإنترنت واضغط «مزامنة الآن».';

  @override
  String get recordClassMissing => 'هذه المادة ليست ضمن موادك على هذا الهاتف.';

  @override
  String get recordDiscardTitle => 'تجاهل التغييرات؟';

  @override
  String get recordDiscardBody => 'لم تُحفَظ تغييراتك على هذه المحاضرة.';

  @override
  String get recordDiscard => 'تجاهل';

  @override
  String get registerTitle => 'سجل الحضور';

  @override
  String get registerEmpty => 'لا توجد محاضرات مسجّلة بعد.';

  @override
  String get registerStudent => 'الطالب';

  @override
  String get registerAbsences => 'الغياب';

  @override
  String get registerRefresh => 'تحديث من الخادم';

  @override
  String registerPulled(int count) {
    return 'حُدِّث السجل ($count محاضرة جديدة أو معدّلة).';
  }

  @override
  String get registerOffline => 'تعذّر الاتصال بالخادم؛ يُعرض ما على الهاتف.';

  @override
  String get registerOpenLecture => 'فتح المحاضرة';

  @override
  String get syncNow => 'مزامنة الآن';

  @override
  String get syncAllUploaded => 'كل السجلات مرفوعة';

  @override
  String get syncRunning => 'جارٍ المزامنة…';

  @override
  String get syncOffline =>
      'لا يوجد اتصال؛ السجلات محفوظة على الهاتف وتُرفع لاحقاً.';

  @override
  String syncLast(String time) {
    return 'آخر رفع $time';
  }

  @override
  String get syncNever => 'لم تتم المزامنة بعد';

  @override
  String get syncStale =>
      'توجد سجلات لم تُرفع منذ أكثر من 24 ساعة. اتصل بالإنترنت لرفعها.';

  @override
  String syncRejected(int count) {
    return 'رفض الخادم $count عملية حفظ';
  }

  @override
  String get syncRejectedBody =>
      'غالباً لأن مهلة التعديل انتهت قبل الرفع أو تغيّر إسنادك. أعد المحاولة، أو احذفها من الهاتف واطلب التعديل من مسؤول المرحلة.';

  @override
  String get syncDiscard => 'حذف من الهاتف';

  @override
  String get syncDiscardBody =>
      'ستُحذف هذه التعديلات من الهاتف، وتُنزَّل نسخة الخادم عند تحديث السجل.';

  @override
  String syncProblem(String code) {
    return 'تعذّرت المزامنة ($code)';
  }

  @override
  String get homeDataFixAction => 'تصحيح المعرّفات وحذف الاستيراد الخاطئ';

  @override
  String get fixTitle => 'تصحيح البيانات';

  @override
  String get fixRenameTab => 'تغيير معرّف';

  @override
  String get fixDeleteTab => 'حذف بيانات خاطئة';

  @override
  String get fixKindStudent => 'رقم جامعي';

  @override
  String get fixKindCourse => 'رمز مادة';

  @override
  String get fixKindTeacher => 'بريد تدريسي';

  @override
  String get fixStage => 'المرحلة';

  @override
  String get fixOldId => 'المعرّف الحالي';

  @override
  String get fixNewId => 'المعرّف الجديد';

  @override
  String get fixRenameHelp =>
      'يُنقل كل ما يرتبط بالمعرّف إلى المعرّف الجديد (الحضور والإحصائيات والمجموعات والإسنادات والإجازات) ثم يُحذف القديم. إن كان المعرّف الجديد موجوداً بالاسم نفسه (استيراد مكرر) يُدمج فيه.';

  @override
  String get fixTeacherHelp =>
      'يُنقل الحساب وإسناداته إلى البريد الجديد، ثم يفعّل التدريسي حسابه بالبريد الجديد. يبقى البريد القديم في سجل الحضور السابق لأنه من سجّل حينها.';

  @override
  String get fixDeleteStudents => 'طلبة';

  @override
  String get fixDeleteCourses => 'مواد';

  @override
  String get fixOnlyOne => 'معرّف واحد فقط (اختياري)';

  @override
  String get fixOnlyOneHint => 'اتركه فارغاً لكل ما في المرحلة';

  @override
  String get fixDeleteHelp =>
      'يُحذف فقط ما ليس له تاريخ: الطالب الذي لم يُسجَّل له حضور ولا إجازة، والمادة التي لم تُفتح لها محاضرة (مع مجموعاتها وإسناداتها). ما له تاريخ يبقى.';

  @override
  String get fixPhonesNote =>
      'تتحدّث هواتف التدريسيين في المزامنة التالية. الأفضل التنفيذ قبل بدء التسجيل أو حين لا تكون على الهواتف سجلات غير مرفوعة.';

  @override
  String get fixPreview => 'معاينة';

  @override
  String get fixApply => 'تنفيذ';

  @override
  String get fixWillMove => 'سيُنقل';

  @override
  String get fixWillDelete => 'سيُحذف';

  @override
  String get fixConfirmTitle => 'تنفيذ التصحيح؟';

  @override
  String get fixConfirmBody =>
      'لا يمكن التراجع تلقائياً عن هذا التصحيح، ويُسجَّل في سجل التدقيق.';

  @override
  String fixDone(int count) {
    return 'اكتمل التصحيح ($count عملية كتابة).';
  }

  @override
  String fixInterrupted(String code) {
    return 'توقّف التنفيذ ($code). أعد المعاينة ثم التنفيذ لإكماله من حيث توقّف.';
  }

  @override
  String fixMerge(String name) {
    return 'المعرّف الجديد موجود باسم «$name» وسيُدمج فيه.';
  }

  @override
  String get fixProblemInvalidId => 'المعرّف غير صالح.';

  @override
  String get fixProblemSameId => 'المعرّفان متطابقان.';

  @override
  String get fixProblemNotFound =>
      'المعرّف الحالي غير موجود (أو ليس في هذه المرحلة).';

  @override
  String fixProblemTargetExists(String name) {
    return 'المعرّف الجديد مستعمل لسجل آخر: «$name». إن كان مكرراً فاحذفه أولاً من «حذف بيانات خاطئة».';
  }

  @override
  String get fixProblemOwnAccount => 'لا يمكنك تغيير بريد حسابك أنت.';

  @override
  String get fixProblemNothing =>
      'لا يوجد ما يُحذف: كل ما اخترته له تاريخ حضور.';

  @override
  String fixCountStudents(int n) {
    return 'الطلبة: $n';
  }

  @override
  String fixCountCourses(int n) {
    return 'المواد: $n';
  }

  @override
  String fixCountUsers(int n) {
    return 'الحسابات: $n';
  }

  @override
  String fixCountGroups(int n) {
    return 'مجموعات العملي: $n';
  }

  @override
  String fixCountAssignments(int n) {
    return 'الإسنادات: $n';
  }

  @override
  String fixCountSessions(int n) {
    return 'المحاضرات: $n';
  }

  @override
  String fixCountRecords(int n) {
    return 'سجلات الحضور: $n';
  }

  @override
  String fixCountStats(int n) {
    return 'إحصائيات الغياب: $n';
  }

  @override
  String fixCountLeaves(int n) {
    return 'الإجازات: $n';
  }

  @override
  String fixCountKept(int n) {
    return 'يبقى لأن له تاريخاً: $n';
  }

  @override
  String get accountDelete => 'حذف الحساب';

  @override
  String accountDeleteBody(String email, int count) {
    return 'سيُحذف الحساب $email مع إسناداته ($count). لا يمكن التراجع. يستطيع صاحبه بعدها تفعيل حسابه ببريده الصحيح وإرسال طلب انضمام.';
  }

  @override
  String get accountDeleted => 'حُذف الحساب.';

  @override
  String get fixDeleteTeachers => 'تدريسيون';

  @override
  String get fixDeleteTeachersHelp =>
      'يُحذف حساب التدريسي (بلا صلاحية إدارية) الذي لم يسجّل أي محاضرة، مع إسناداته، كحسابات استُوردت ببريد خاطئ. من سجّل محاضرات يبقى: أوقف حسابه أو غيّر بريده.';

  @override
  String get fixOnlyTeacherHint =>
      'اتركه فارغاً لكل التدريسيين الذين لم يسجّلوا أي محاضرة';

  @override
  String get fixOnlyEmail => 'بريد واحد فقط (اختياري)';

  @override
  String get fixProblemHasHistory =>
      'سجّل هذا الحساب محاضرات، فلا يُحذف حفاظاً على السجل. أوقف الحساب بدلاً من ذلك، أو غيّر بريده من «تصحيح البيانات».';

  @override
  String get accountChangeEmail => 'تغيير البريد';

  @override
  String get accountNewEmail => 'البريد الصحيح';

  @override
  String accountChangeEmailBody(String from, int count, String to) {
    return 'سينتقل الحساب $from مع إسناداته ($count) إلى $to. بعدها يفعّل صاحبه حسابه بالبريد الجديد من «أول مرة؟ فعّل حسابك» ويضع كلمة مروره.';
  }

  @override
  String get accountEmailChanged =>
      'تغيّر البريد. أخبر صاحبه أن يفعّل حسابه بالبريد الجديد من «أول مرة؟ فعّل حسابك» — «نسيت كلمة المرور» لا يعمل لبريد لم يُفعَّل.';

  @override
  String get groupsEditAction => 'تعديل أعضاء المجاميع';

  @override
  String get groupsEditTitle => 'أعضاء المجاميع';

  @override
  String get groupsHelp =>
      'حدّد طالباً أو أكثر ثم «نقل إلى…». لا يُشترط تساوي أعداد المجاميع. الحضور المسجَّل سابقاً يبقى في محاضرات مجموعته القديمة.';

  @override
  String groupsUnassigned(int count) {
    return 'بلا مجموعة · عدد الطلبة: $count';
  }

  @override
  String groupsSelected(int count) {
    return 'المحدَّدون: $count';
  }

  @override
  String get groupsMoveTo => 'نقل إلى…';

  @override
  String groupsMoveTitle(int count) {
    return 'نقل $count طالب إلى';
  }

  @override
  String groupsMoved(int count, String group) {
    return 'نُقل $count إلى $group.';
  }

  @override
  String groupsMovedCourses(int count, String group, int courses) {
    return 'نُقل $count إلى $group في $courses مواد.';
  }

  @override
  String get groupsApplyTitle => 'تطبيق النقل على مواد أخرى؟';

  @override
  String groupsApplyBody(int count, String group, String course) {
    return 'نقل $count طالب إلى $group في «$course». اختر المواد الأخرى التي يُطبَّق عليها النقل نفسه:';
  }

  @override
  String groupsApplyMissing(String group) {
    return 'لا توجد فيها $group';
  }

  @override
  String get groupsApplyOnlyThis => 'هذه المادة فقط';

  @override
  String groupsApply(int count) {
    return 'تطبيق على $count أخرى';
  }

  @override
  String get groupsAdd => 'إضافة مجموعة';

  @override
  String groupsAdded(String group) {
    return 'أُضيفت $group؛ انقل إليها الطلبة.';
  }

  @override
  String get groupsNone =>
      'لا مجاميع بعد. أنشئها أولاً من «إنشاء / إعادة توزيع المجاميع».';

  @override
  String get assignmentsRedistributeWarning =>
      'تنبيه: إعادة التوزيع تلغي أي نقل يدوي سابق بين المجاميع.';

  @override
  String get yearTitle => 'إعدادات السنة الدراسية';

  @override
  String get yearAction => 'إعدادات السنة والنسب';

  @override
  String get yearNone =>
      'لا توجد سنة دراسية نشطة. أنشئها من «تهيئة النظام» في الرئيسية.';

  @override
  String yearHeader(String year) {
    return 'السنة $year';
  }

  @override
  String get yearHelp =>
      'هذه قرارات القسم التي تُحسب بها نسب الغياب. يمكن تعديلها في أي وقت، فتُعاد النسب كلها تلقائياً.';

  @override
  String yearSemesterN(int n) {
    return 'الفصل $n';
  }

  @override
  String get yearThresholds => 'عتبات الغياب (نسبة من محاضرات المادة)';

  @override
  String get levelAlert => 'تنبيه';

  @override
  String get levelWarning => 'إنذار';

  @override
  String get levelDismissal => 'فصل';

  @override
  String get yearPlanned => 'عدد محاضرات المادة في الفصل';

  @override
  String get yearWeeks => 'عدد أسابيع الفصل';

  @override
  String get yearPerUnit => 'محاضرات أسبوعياً لكل وحدة';

  @override
  String get yearPerUnitHelp =>
      'مثلاً 1: مادة بثلاث وحدات = 3 محاضرات أسبوعياً. اكتب 0.5 إن كانت الوحدتان محاضرة واحدة.';

  @override
  String yearExample(int count, String percent) {
    return 'مثال: مادة بثلاث وحدات = $count محاضرة في الفصل، والغياب الواحد = $percent٪.';
  }

  @override
  String get yearCombined => 'نسبة واحدة للنظري والعملي معاً';

  @override
  String get yearCombinedOn => 'غيابات النظري والعملي تُجمع في نسبة المادة.';

  @override
  String get yearCombinedOff =>
      'نسبة للنظري وأخرى للعملي، وكل منهما من محاضرات المادة نفسها.';

  @override
  String get yearLock => 'إقفال السجل';

  @override
  String get yearLockHours => 'يُقفل السجل بعد نهاية يوم المحاضرة بـ';

  @override
  String get yearHoursSuffix => 'ساعة';

  @override
  String get yearLockHelp =>
      'بعدها لا يعدّل التدريسي المحاضرة إلا بطلب، ويعدّلها مسؤول المرحلة والمدير مباشرة.';

  @override
  String get yearLeaves => 'الإجازات';

  @override
  String get yearLeavesCount => 'الإجازات تُحتسب ضمن الغياب';

  @override
  String get yearLeavesCountOn =>
      'الغياب المُجاز (والمغطّى بإجازة) يدخل في النسبة.';

  @override
  String get yearLeavesCountOff =>
      'الغياب المُجاز والمغطّى بإجازة معتمدة لا يدخل في النسبة.';

  @override
  String get yearMaxLeave => 'الحد الأعلى لأيام الإجازة المقبولة (اختياري)';

  @override
  String get yearMaxLeaveHelp =>
      'فارغ = بلا حد. ما زاد عليه من أيام الإجازة يُحسب غياباً.';

  @override
  String get yearBadNumber => 'رقم غير صالح';

  @override
  String get yearInvalid =>
      'تحقّق من القيم: العتبات تصاعدية (تنبيه < إنذار < فصل ≤ 100)، والأسابيع 1–30، والإقفال 1–720 ساعة.';

  @override
  String get yearSaved => 'حُفظت إعدادات السنة.';

  @override
  String get leavesTitle => 'الإجازات';

  @override
  String get leavesAction => 'الإجازات';

  @override
  String get leavesHelp =>
      'الإجازة المُدخلة هنا معتمدة: غياب الطالب في أيامها يُحسب «مُجاز» في كل مواده (حسب إعدادات السنة).';

  @override
  String get leavesEmpty => 'لا إجازات في هذه المرحلة.';

  @override
  String get leaveAdd => 'إضافة إجازة';

  @override
  String get leaveStudent => 'الطالب (اسم أو رقم جامعي)';

  @override
  String get leaveTypeLabel => 'نوع الإجازة';

  @override
  String get leaveTypeSick => 'مرضية';

  @override
  String get leaveTypeOfficial => 'رسمية';

  @override
  String get leaveTypeEmergency => 'ظرف طارئ';

  @override
  String get leaveTypeParticipation => 'مشاركة رسمية (نشاط أو وفد)';

  @override
  String get leaveTypeOther => 'أخرى';

  @override
  String get leavePickRange => 'اختر الفترة (من – إلى)';

  @override
  String leaveRange(String from, String to) {
    return 'من $from إلى $to';
  }

  @override
  String leaveDays(int count) {
    return '$count يوم';
  }

  @override
  String get leaveRef => 'رقم الكتاب أو التقرير الطبي';

  @override
  String leaveRefShown(String ref) {
    return 'الكتاب: $ref';
  }

  @override
  String get leaveSaved => 'حُفظت الإجازة.';

  @override
  String get leaveDeleteTitle => 'حذف الإجازة؟';

  @override
  String leaveDeleteBody(String name) {
    return 'تُحذف إجازة $name، فيعود غيابه في أيامها غياباً.';
  }

  @override
  String get warnTitle => 'النسب والقوائم';

  @override
  String get warnAction => 'النسب وقوائم التنبيه والإنذار';

  @override
  String get warnTabLists => 'القوائم';

  @override
  String get warnTabDecisions => 'القرارات';

  @override
  String get warnCourse => 'المادة';

  @override
  String get warnAllCourses => 'كل المواد';

  @override
  String get warnAll => 'الكل';

  @override
  String get warnEdge => 'على الحافة';

  @override
  String get warnHelp =>
      'النسبة = الغيابات المحتسبة ÷ محاضرات المادة المقررة في الفصل (من إعدادات السنة). تُحدَّث مع كل حفظ وإجازة.';

  @override
  String get warnEdgeHelp => 'طلبة يصلون إلى المستوى التالي بعد غياب واحد.';

  @override
  String get warnEmpty => 'لا أحد في هذه القائمة.';

  @override
  String warnSaveAction(String level) {
    return 'حفظ قرار قسم بقائمة $level';
  }

  @override
  String get warnSaveTitle => 'حفظ قرار القسم؟';

  @override
  String warnSaveBody(int count, String level) {
    return 'تُحفظ قائمة $level بـ $count طالب كما هي اليوم. يبقى القرار قابلاً للتعديل وإعادة التوليد حتى يحوّله المدير إلى قرار عمادة.';
  }

  @override
  String get warnSaved => 'حُفظ قرار القسم. تجده في «القرارات».';

  @override
  String warnAbsences(int absences, int planned, String percent) {
    return 'الغياب $absences من $planned محاضرة = $percent٪';
  }

  @override
  String warnExcused(int count) {
    return 'مُجاز (لا يُحتسب): $count';
  }

  @override
  String warnOneMore(String level) {
    return '⚠ يصل إلى $level بعد غياب واحد';
  }

  @override
  String get warnNoDecisions => 'لا قرارات محفوظة لهذه المرحلة.';

  @override
  String warnDecisionTitle(String level, String course, int count) {
    return '$level · $course · $count طالب';
  }

  @override
  String warnDeanery(String number, String date) {
    return 'قرار عمادة رقم $number في $date';
  }

  @override
  String warnDepartment(String date) {
    return 'قرار قسم (أولي) · $date';
  }

  @override
  String get warnDeaneryLabel => 'قرار عمادة (نهائي ومقفل)';

  @override
  String get warnDepartmentLabel => 'قرار قسم (أولي)';

  @override
  String get warnDepartmentHelp =>
      'يمكن إعادة توليده من نسب اليوم (بعد نقل أو تأجيل أو إجازة)، ثم يحوّله المدير إلى قرار عمادة برقم الأمر وتاريخه.';

  @override
  String get warnRegenerate => 'إعادة التوليد';

  @override
  String warnRegenerateBody(int before, int after) {
    return 'تُستبدل قائمة القرار ($before طالب) بقائمة اليوم ($after طالب).';
  }

  @override
  String get warnRegenerated => 'أُعيد توليد القرار.';

  @override
  String get warnFinalize => 'تحويل إلى قرار عمادة';

  @override
  String get warnFinalizeBody =>
      'بعد التحويل يُقفل القرار نهائياً ولا يُعدَّل ولا يُحذف؛ أي تغيير بعده يحتاج قراراً جديداً.';

  @override
  String get warnOrderNumber => 'رقم الأمر الإداري';

  @override
  String get warnOrderDate => 'تاريخ الأمر';

  @override
  String get warnFinalized => 'صار القرار قرار عمادة مقفلاً.';

  @override
  String get warnDeleteTitle => 'حذف قرار القسم؟';

  @override
  String get warnDeleteBody => 'يُحذف القرار المحفوظ (النسب نفسها لا تتأثر).';

  @override
  String get warnDeleted => 'حُذف القرار.';

  @override
  String get registerPercent => 'النسبة';

  @override
  String get registerPercentHelp =>
      'نسبة غياب الطالب في المادة كلها (النظري والعملي حسب إعدادات السنة)، بعد احتساب الإجازات. تُحدَّث بزر التحديث عند الاتصال.';

  @override
  String get recordRequestHint =>
      'المحاضرة مقفلة: المس طالباً لطلب تعديل حالته من مسؤول المرحلة.';

  @override
  String get editRequestTitle => 'طلب تعديل';

  @override
  String editRequestNow(String status) {
    return 'الحالة الآن: $status';
  }

  @override
  String get editRequestReason => 'سبب التعديل (إلزامي)';

  @override
  String get editRequestSend => 'إرسال الطلب';

  @override
  String get editRequestSent => 'أُرسل الطلب إلى مسؤول المرحلة.';

  @override
  String get editRequestPending => '⏳ طلب تعديل بانتظار الموافقة';

  @override
  String get editRequestsTitle => 'طلبات التعديل';

  @override
  String get editRequestsAction => 'طلبات التعديل';

  @override
  String get editRequestsEmpty => 'لا طلبات معلّقة.';

  @override
  String editRequestLecture(String course, String date, int n) {
    return '$course · $date · المحاضرة $n';
  }

  @override
  String editRequestWhy(String reason) {
    return 'السبب: $reason';
  }

  @override
  String get editRequestApprove => 'موافقة وتعديل';

  @override
  String get editRequestReject => 'رفض';

  @override
  String get editRequestNote => 'ملاحظة (اختياري)';

  @override
  String get editRequestApproved =>
      'عُدّل السجل ووصل التعديل إلى هواتف التدريسيين عند التحديث.';

  @override
  String get editRequestRejected => 'رُفض الطلب.';

  @override
  String get dashTitle => 'لوحة المرحلة';

  @override
  String get dashAction => 'لوحة المرحلة';

  @override
  String dashToday(int count) {
    return 'محاضرات مسجّلة اليوم: $count';
  }

  @override
  String dashWeek(int count) {
    return 'آخر 7 أيام: $count محاضرة';
  }

  @override
  String dashIdle(int count) {
    return 'صفوف بلا تسجيل منذ 7 أيام: $count';
  }

  @override
  String get dashIdleHelp =>
      'قد تكون عطلة أو محاضرات ملغاة؛ تابع مع تدريسييها.';

  @override
  String dashRequests(int count) {
    return 'طلبات تعديل معلّقة: $count';
  }

  @override
  String reportPrinted(String date) {
    return 'طُبع في $date';
  }

  @override
  String reportPage(int page, int pages) {
    return 'صفحة $page من $pages';
  }

  @override
  String get reportSignatureHint => 'الاسم والتوقيع';

  @override
  String get reportPdf => 'PDF للطباعة والتوقيع';

  @override
  String get reportPdfHelp => 'بترويسة القسم وأماكن التوقيع';

  @override
  String get reportExcel => 'Excel';

  @override
  String get reportExcelHelp => 'جدول قابل للتعديل والفرز';

  @override
  String get reportSaved => 'حُفظ الملف.';

  @override
  String get reportExport => 'تصدير';

  @override
  String get reportLetterPresent => 'ح';

  @override
  String get reportLetterAbsent => 'غ';

  @override
  String get reportLetterLate => 'ت';

  @override
  String get reportLetterExcused => 'م';

  @override
  String get reportRegisterSheet => 'السجل';

  @override
  String reportLecturesRange(int from, int to) {
    return 'المحاضرات من $from إلى $to';
  }

  @override
  String reportRegisterTitle(String course) {
    return 'سجل حضور مادة $course';
  }

  @override
  String reportLectureCount(int count) {
    return 'عدد المحاضرات المسجلة: $count';
  }

  @override
  String get reportLegend =>
      'ح = حاضر، غ = غائب، ت = متأخر، م = مُجاز، – = لم يُسجَّل.';

  @override
  String get reportPercentNote =>
      'النسبة = الغيابات المحتسبة ÷ محاضرات المادة المقررة في الفصل × 100 حسب إعدادات السنة، وتشمل كل محاضرات المادة والإجازات المعتمدة.';

  @override
  String get reportSignTeacher => 'التدريسي';

  @override
  String get reportSignStageManager => 'مسؤول المرحلة';

  @override
  String get reportSignHead => 'رئيس القسم';

  @override
  String get reportSignDean => 'عميد الكلية';

  @override
  String get reportPlanned => 'المقررة';

  @override
  String reportListTitle(String list, String stage) {
    return 'قائمة $list — $stage';
  }

  @override
  String reportStudentCount(int count) {
    return 'عدد الطلبة: $count';
  }

  @override
  String reportDecisionTitle(String level, String stage) {
    return 'قرار $level — $stage';
  }

  @override
  String reportStudentTitle(String name) {
    return 'ملخص غياب الطالب $name';
  }

  @override
  String get reportStudentSheet => 'الملخص';

  @override
  String get reportExcused => 'مُجاز';

  @override
  String get reportLevel => 'المستوى';

  @override
  String get reportStudentNote =>
      'تظهر المواد التي سُجّل للطالب فيها غياب أو تأخر أو إجازة.';

  @override
  String reportStatsTitle(String stage) {
    return 'إحصائية الغياب — $stage';
  }

  @override
  String get reportStatsSheet => 'الإحصائية';

  @override
  String reportStatsLevels(int alert, int warning, int dismissal) {
    return 'تنبيه: $alert · إنذار: $warning · فصل: $dismissal';
  }

  @override
  String get reportStatsByCourse => 'المواد حسب مجموع الغيابات';

  @override
  String get reportAbsentStudents => 'طلبة متغيبون';

  @override
  String get reportTotalAbsences => 'مجموع الغيابات';

  @override
  String get reportTopSheet => 'الأعلى غياباً';

  @override
  String reportTopStudents(int count) {
    return 'الطلبة الأعلى غياباً ($count)';
  }

  @override
  String get reportStudentAction => 'ملخص الطالب (PDF)';

  @override
  String get reportStatsAction => 'إحصائية المرحلة';

  @override
  String get reportListAction => 'تصدير القائمة';

  @override
  String get reportRegisterAction => 'تصدير السجل';

  @override
  String get letterWarningTitle => 'إنذار بالغياب';

  @override
  String get letterDismissalTitle => 'إشعار رسوب بسبب الغياب';

  @override
  String get letterNumberDate =>
      'العدد: ................     التاريخ: ....../....../..........';

  @override
  String letterTo(String name, String id, String stage) {
    return 'إلى الطالب/ة: $name — الرقم الجامعي $id — $stage';
  }

  @override
  String letterWarningBody(
    String course,
    String percent,
    int absences,
    int planned,
    String warning,
    String dismissal,
  ) {
    return 'نظراً لبلوغ غيابك في مادة ($course) نسبة $percent٪ من محاضرات المادة المقررة في الفصل ($absences غياب من $planned محاضرة)، وهي نسبة تتجاوز حد الإنذار المعتمد في القسم ($warning٪)، نوجّه إليك هذا الإنذار، ونلفت انتباهك إلى أن بلوغ نسبة $dismissal٪ يعرّضك للرسوب في المادة بسبب الغياب وفق التعليمات النافذة.';
  }

  @override
  String get letterWarningClosing =>
      'يرجى الالتزام بالحضور ومراجعة مسؤول المرحلة عند وجود عذر مشروع.';

  @override
  String letterDismissalBody(
    String course,
    String percent,
    int absences,
    int planned,
    String dismissal,
  ) {
    return 'نظراً لبلوغ غيابك في مادة ($course) نسبة $percent٪ من محاضرات المادة المقررة في الفصل ($absences غياب من $planned محاضرة)، وهي نسبة تبلغ حد الرسوب بسبب الغياب المعتمد في القسم ($dismissal٪)، نشعرك بأنك تُعدّ راسباً في المادة بسبب الغياب وفق التعليمات النافذة.';
  }

  @override
  String get letterDismissalClosing =>
      'يُعدّ هذا الإشعار أولياً حتى صدور قرار العمادة.';

  @override
  String get letterAction => 'كتاب إنذار (PDF)';

  @override
  String get letterBatchAction => 'كتب الإنذار لكل القائمة (PDF)';

  @override
  String get backupAction => 'النسخ الاحتياطي';

  @override
  String get backupTitle => 'النسخ الاحتياطي';

  @override
  String get backupAdminsOnly => 'النسخ الاحتياطي للمدراء فقط.';

  @override
  String get backupNever => 'لم تُحفظ نسخة احتياطية بعد.';

  @override
  String backupLast(String date, String time) {
    return 'آخر نسخة: $date الساعة $time';
  }

  @override
  String backupLastDetail(int count, String by) {
    return '$count وثيقة · $by';
  }

  @override
  String backupAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'آخر نسخة احتياطية قبل $days يوماً',
      few: 'آخر نسخة احتياطية قبل $days أيام',
      two: 'آخر نسخة احتياطية قبل يومين',
      one: 'آخر نسخة احتياطية قبل يوم',
      zero: 'آخر نسخة احتياطية اليوم',
    );
    return '$_temp0';
  }

  @override
  String get backupDue => 'مرّ أكثر من أسبوع؛ احفظ نسخة جديدة.';

  @override
  String get backupCreateTitle => 'إنشاء نسخة احتياطية';

  @override
  String get backupCreateHelp =>
      'ملف واحد مشفّر بكلمة مرور فيه كل بيانات القسم. احفظه خارج الهاتف (الحاسوب، Google Drive، البريد). لا يُفتح إلا بكلمة المرور.';

  @override
  String get backupCount => 'حساب حجم النسخة';

  @override
  String backupEstimate(int count) {
    return '$count وثيقة (الحسابات، المواد، الطلبة، المحاضرات، الإحصائيات…)';
  }

  @override
  String backupWithRecords(int count) {
    return 'تضمين سجلات الحضور التفصيلية ($count)';
  }

  @override
  String get backupRecordsHelp =>
      'كل سجل قراءة من حصة الخطة المجانية (50,000 قراءة يومياً). النسب لا تحتاجها فهي في الإحصائيات؛ إن كانت كثيرة فاحفظها في يوم هادئ.';

  @override
  String get backupPassword => 'كلمة مرور النسخة';

  @override
  String get backupPasswordConfirm => 'تأكيد كلمة المرور';

  @override
  String get backupPasswordWarning =>
      'إن نُسيت كلمة المرور فلا يمكن فتح النسخة أبداً.';

  @override
  String get backupPasswordShort => 'كلمة المرور 8 أحرف على الأقل.';

  @override
  String get backupPasswordMismatch => 'كلمتا المرور غير متطابقتين.';

  @override
  String get backupCreate => 'إنشاء النسخة وحفظها';

  @override
  String backupReading(String name) {
    return 'قراءة $name…';
  }

  @override
  String get backupEncrypting => 'تشفير الملف…';

  @override
  String backupSaved(int count) {
    return 'حُفظت النسخة ($count وثيقة).';
  }

  @override
  String backupCollection(String name) {
    String _temp0 = intl.Intl.selectLogic(name, {
      'academicYears': 'السنوات',
      'stages': 'المراحل',
      'users': 'الحسابات',
      'courses': 'المواد',
      'students': 'الطلبة',
      'groups': 'المجاميع',
      'assignments': 'الإسنادات',
      'sessions': 'المحاضرات',
      'leaves': 'الإجازات',
      'stats': 'الإحصائيات',
      'warningLists': 'القرارات',
      'config': 'الإعدادات',
      'editRequests': 'طلبات التعديل',
      'accessRequests': 'طلبات الانضمام',
      'auditLog': 'سجل التدقيق',
      'records': 'سجلات الحضور',
      'other': '$name',
    });
    return '$_temp0';
  }

  @override
  String get backupRestoreTitle => 'الاستعادة من نسخة';

  @override
  String get backupRestoreHelp =>
      'للمدير العام فقط. تعيد كل وثائق النسخة كما كانت وتكتب فوق الحالية، ولا تحذف ما أُضيف بعدها. طلبات التعديل والانضمام وسجل التدقيق لا تُستعاد. يمكن إعادة تشغيلها إن انقطعت.';

  @override
  String get backupPickFile => 'اختيار ملف النسخة (.uobk)';

  @override
  String get backupOpen => 'فتح الملف';

  @override
  String get backupWrongPassword => 'كلمة المرور خاطئة أو الملف تالف.';

  @override
  String get backupNotABackup => 'هذا ليس ملف نسخة احتياطية لهذا البرنامج.';

  @override
  String backupFileInfo(String date, String by) {
    return 'نسخة $date — $by';
  }

  @override
  String get backupRestore => 'استعادة';

  @override
  String get backupRestoreConfirmTitle => 'استعادة النسخة؟';

  @override
  String get backupRestoreConfirmBody =>
      'ستُستبدل البيانات الحالية بما في النسخة لكل وثيقة موجودة فيها، ولا يمكن التراجع. احفظ نسخة من الحالة الحالية أولاً إن لم تفعل.';

  @override
  String get backupRestoreTypeTitle => 'تأكيد أخير';

  @override
  String backupRestoreType(String word) {
    return 'اكتب «$word» للمتابعة';
  }

  @override
  String get backupRestoreWord => 'استعادة';

  @override
  String backupRestoreProgress(int done, int total) {
    return 'الدفعة $done من $total';
  }

  @override
  String backupRestored(int count) {
    return 'اكتملت الاستعادة ($count كتابة).';
  }

  @override
  String backupRestoreFailed(String error) {
    return 'توقفت الاستعادة: $error. أعد تشغيلها لتكمل (قد تكون حصة الكتابة اليومية انتهت).';
  }

  @override
  String get auditOpen => 'سجل التدقيق';

  @override
  String get auditTitle => 'سجل التدقيق';

  @override
  String get auditAllStages => 'كل القسم';

  @override
  String get auditEmpty => 'لا توجد عمليات مسجلة.';

  @override
  String get auditMore => 'عرض المزيد';

  @override
  String get auditEnd => 'نهاية السجل';

  @override
  String get auditBefore => 'قبل';

  @override
  String get auditAfter => 'بعد';

  @override
  String auditActionLabel(String action) {
    String _temp0 = intl.Intl.selectLogic(action, {
      'session_missed': 'تسجيل محاضرة فائتة',
      'session_exclude': 'جعل محاضرة غير محتسبة',
      'session_include': 'إرجاع محاضرة محتسبة',
      'record_update': 'تعديل حضور طالب',
      'editRequest_reject': 'رفض طلب تعديل',
      'leave_create': 'إضافة إجازة',
      'leave_delete': 'حذف إجازة',
      'warnings_create': 'إنشاء قرار',
      'warnings_regenerate': 'إعادة توليد قرار',
      'warnings_delete': 'حذف قرار',
      'warnings_finalize': 'تحويل قرار إلى العمادة',
      'user_create': 'إضافة حساب',
      'user_update': 'تعديل حساب',
      'user_approve': 'قبول طلب انضمام',
      'user_reject': 'رفض طلب انضمام',
      'user_rename': 'تغيير بريد حساب',
      'users_delete': 'حذف حسابات',
      'student_create': 'إضافة طالب',
      'student_update': 'تعديل طالب',
      'student_delete': 'حذف طالب',
      'student_transfer': 'نقل طالب إلى مرحلة أخرى',
      'student_groups': 'تغيير مجاميع طالب',
      'notice_create': 'إضافة كتاب خارجي',
      'notice_delete': 'حذف كتاب خارجي',
      'student_rename': 'تغيير رقم جامعي',
      'students_delete': 'حذف طلبة',
      'course_create': 'إضافة مادة',
      'course_update': 'تعديل مادة',
      'course_rename': 'تغيير رمز مادة',
      'session_delete': 'حذف محاضرة',
      'sessions_delete': 'حذف محاضرات',
      'courses_delete': 'حذف مواد',
      'import_students': 'استيراد طلبة',
      'import_teachers': 'استيراد تدريسيين',
      'import_courses': 'استيراد مواد',
      'year_update': 'تعديل إعدادات السنة',
      'backup_export': 'نسخة احتياطية',
      'backup_restore': 'استعادة نسخة احتياطية',
      'config_update': 'تعديل إصدار التطبيق',
      'other': '$action',
    });
    return '$_temp0';
  }

  @override
  String get deptAction => 'لوحة القسم';

  @override
  String get deptTitle => 'لوحة القسم';

  @override
  String deptActiveAccounts(int count) {
    return '$count حساب فعّال';
  }

  @override
  String deptAccessRequests(int count) {
    return 'طلبات الانضمام المعلّقة: $count';
  }

  @override
  String get deptStageEmpty => 'لا بيانات بعد.';

  @override
  String deptStudents(int count) {
    return '$count طالب';
  }

  @override
  String deptCourses(int count) {
    return '$count مادة';
  }

  @override
  String deptLecturesToday(int count) {
    return 'محاضرات اليوم: $count';
  }

  @override
  String deptPendingRequests(int count) {
    return 'طلبات تعديل: $count';
  }

  @override
  String get syncRejectedTap => 'المس لمعرفة السبب وإعادة المحاولة';

  @override
  String get syncReasonLocked =>
      'انتهت مهلة التسجيل لهذه المحاضرة قبل رفعها. لا يحفظها الآن إلا مسؤول المرحلة: أرسل له الأسماء، ثم احذفها من الهاتف.';

  @override
  String get syncReasonDenied =>
      'رفض الخادم الحفظ. اضغط «إعادة المحاولة» (التطبيق يعيد حساب موعد الإقفال من إعدادات السنة)، وإن تكرر فتأكد من إسنادك لهذه المادة لدى مسؤول المرحلة.';

  @override
  String deptPartial(String collections, String code) {
    return 'تعذّرت قراءة بعض الأعداد ($collections) — $code. إن كان «permission-denied» فالقواعد المنشورة أقدم من التطبيق: انشر firestore.rules.';
  }

  @override
  String get errorDetails => 'التفاصيل';

  @override
  String get errorReportTitle => 'تقرير المشكلة';

  @override
  String get errorReportHelp =>
      'اضغط «نسخ» ثم الصقه في رسالة للمطوّر (أو صوّر الشاشة). لا يحتوي كلمات مرور.';

  @override
  String get errorCopy => 'نسخ';

  @override
  String get errorLogAction => 'سجل الأخطاء (للإرسال إلى المطوّر)';

  @override
  String get errorLogEmpty => 'لم يُسجَّل أي خطأ منذ فتح التطبيق.';

  @override
  String errorLogCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خطأ منذ فتح التطبيق',
      few: '$count أخطاء منذ فتح التطبيق',
      two: 'خطآن منذ فتح التطبيق',
      one: 'خطأ واحد منذ فتح التطبيق',
      zero: 'لا أخطاء منذ فتح التطبيق',
    );
    return '$_temp0';
  }

  @override
  String get syncDiagnose => 'تشخيص';

  @override
  String get syncDiagnoseTitle => 'تشخيص عملية الحفظ';

  @override
  String get syncDiagnoseRunning => 'جارٍ الفحص على الخادم…';

  @override
  String get studentNoData =>
      'لم تُنزَّل بيانات هذه المادة بعد؛ اضغط تحديث السجل.';

  @override
  String get lectureExcludeTitle => 'لا تُحتسب هذه المحاضرة';

  @override
  String get lectureExcludeHelp =>
      'لا يُحسب غياب أي طالب فيها (مثلاً إن لم يحضر الطلبة). يبقى التسجيل كما هو، ويمكن إرجاعها.';

  @override
  String get lectureExcludedShort => 'غير محتسبة';

  @override
  String get lectureExcludedHelp =>
      'محاضرة غير محتسبة: لا يُحسب غيابها لأي طالب';

  @override
  String get lectureExcludedLocked =>
      'هذه المحاضرة غير محتسبة: لا يُحسب غياب أحد فيها.';

  @override
  String get lectureExcludedConfirm =>
      'المحاضرة غير محتسبة: لن يُحسب غياب أي طالب فيها.';

  @override
  String get lectureExcludedDone => 'صارت المحاضرة غير محتسبة.';

  @override
  String get lectureIncludedDone => 'عادت المحاضرة محتسبة.';

  @override
  String get reportExcludedNote =>
      '* محاضرة غير محتسبة: لا يدخل غيابها في العدد ولا في النسبة.';

  @override
  String get reportCourseRegisterAction =>
      'السجل الكامل للمادة: النظري والعملي';

  @override
  String get reportThisClassAction => 'سجل هذا الصف فقط';

  @override
  String get coursePanelSummaryAction => 'ملخّص المادة: الطلبة والمحاضرات';

  @override
  String get reportCourseRegisterSheet => 'السجل الكامل';

  @override
  String reportCourseRegisterTitle(String name) {
    return 'السجل الكامل لمادة $name';
  }

  @override
  String get reportCourseRegisterNote =>
      'ن = نظري، ع = عملي ومعه اسم المجموعة. الخانة الفارغة محاضرة لصف آخر غير صف الطالب.';

  @override
  String get registerTheoryShort => 'ن';

  @override
  String get registerPracticalShort => 'ع';

  @override
  String get periodAction => 'تقرير غياب المرحلة';

  @override
  String get periodTitle => 'تقرير غياب المرحلة';

  @override
  String periodReportTitle(String stage) {
    return 'غياب طلبة $stage';
  }

  @override
  String periodCount(int count) {
    return 'عدد الطلبة الغائبين في الفترة: $count';
  }

  @override
  String periodRow(int absences, int lectures) {
    return '$absences غياب من $lectures محاضرة';
  }

  @override
  String get periodEmpty => 'لا غياب في هذه الفترة.';

  @override
  String get periodAbsences => 'غيابات الفترة';

  @override
  String get periodLectures => 'محاضرات الفترة';

  @override
  String get periodPercent => 'نسبة الفترة';

  @override
  String get periodNote =>
      'نسبة الفترة = غيابات الفترة ÷ محاضرات صف الطالب في الفترة × 100. للاطلاع فقط: نسبة الفصل والتنبيه والإنذار لا تتغيّر.';

  @override
  String get dayAbsencesAction => 'غيابات يوم';

  @override
  String get dayAbsencesHelp => 'أسماء الغائبين في يوم واحد تختاره';

  @override
  String dayAbsencesTitle(String course, String day) {
    return 'غيابات $course ليوم $day';
  }

  @override
  String dayAbsencesCount(int count) {
    return 'عدد الغائبين: $count';
  }

  @override
  String get dayAbsencesNone => 'لا يوجد غائب في هذا اليوم.';

  @override
  String get fileShare => 'مشاركة';

  @override
  String get fileShareHelp => 'واتساب، البريد، Drive… أو أي تطبيق آخر';

  @override
  String get fileSave => 'حفظ في الهاتف';

  @override
  String get transferAction => 'نقل إلى مرحلة أخرى';

  @override
  String get transferTitle => 'نقل الطالب إلى مرحلة أخرى';

  @override
  String transferFrom(String stage) {
    return 'المرحلة الحالية: $stage';
  }

  @override
  String get transferTo => 'المرحلة الجديدة';

  @override
  String get transferHelp =>
      'يُنقل الطالب بكل تفاصيله: غياباته في كل مادة تُضاف إلى المادة بالرمز نفسه في المرحلة الجديدة فتستمر نسبته، وإجازاته، ويخرج من مجاميع العملي القديمة إلى ما تختاره هنا. سجلات المحاضرات القديمة تبقى كما هي.';

  @override
  String transferDone(String name, String stage) {
    return 'نُقل $name إلى $stage.';
  }

  @override
  String transferNotCarried(String codes) {
    return 'لم تُنقل غيابات مواد ليست في المرحلة الجديدة: $codes';
  }

  @override
  String get periodWholeSemester => 'الفصل كله';

  @override
  String get periodDayChoice => 'يوم واحد';

  @override
  String periodOneDay(String day) {
    return 'يوم $day';
  }

  @override
  String get periodMinHours => 'الحد الأدنى للساعات';

  @override
  String periodMinHoursLine(int count) {
    return 'من غاب $count ساعة أو أكثر في مادة';
  }

  @override
  String periodHours(int count) {
    return '$count ساعة';
  }

  @override
  String get periodTotal => 'المجموع';

  @override
  String get menuAbsenceReport => 'تقرير غياب المرحلة';

  @override
  String get warnTabNotices => 'كتب خارجية';

  @override
  String get noticeHelp =>
      'كتاب تنبيه أو إنذار صدر للطالب خارج التطبيق (مثلاً ورقياً قبل العمل بالتطبيق): أضِفه هنا ليُحتسب. يبقى الطالب في المستوى نفسه على الأقل في المواد التي شملها، وأي غياب جديد بعد تاريخه ينقله إلى المستوى التالي.';

  @override
  String get noticeAdd => 'إضافة كتاب صادر خارج التطبيق';

  @override
  String get noticeStudent => 'الطالب (الاسم أو الرقم الجامعي)';

  @override
  String get noticeLevel => 'نوع الكتاب';

  @override
  String get noticeDate => 'تاريخ الكتاب';

  @override
  String get noticeCourses => 'المواد التي شملها الكتاب';

  @override
  String get noticeAllCourses => 'كل مواد المرحلة';

  @override
  String get noticeReference => 'رقم الكتاب (اختياري)';

  @override
  String get noticeEmpty => 'لا توجد كتب خارجية لهذه المرحلة.';

  @override
  String get noticeSaved => 'أُضيف الكتاب.';

  @override
  String get noticeRequired => 'اختر الطالب من القائمة ومادة واحدة على الأقل.';

  @override
  String get noticeDeleteTitle => 'حذف الكتاب؟';

  @override
  String get noticeDeleteBody =>
      'يعود مستوى الطالب إلى ما تحسبه نسبة غيابه في التطبيق.';

  @override
  String noticeLine(String level, String date) {
    return 'كتاب خارجي: $level بتاريخ $date';
  }

  @override
  String get recordHelpTitle => 'تعليمات التسجيل';

  @override
  String get recordAllPresent => 'الكل حاضر';

  @override
  String get recordAllAbsent => 'الكل غائب';

  @override
  String get recordAllHelp =>
      '«الكل حاضر» و«الكل غائب» تجعل كل طلبة الصف بالحالة نفسها، ثم تعدّل القلة المختلفين بالضغط عليهم.';

  @override
  String get lectureExcludeShortHelp => '(لا يُحسب غياب أحد فيها)';

  @override
  String studentHistory(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count محاضرة لم يحضرها كاملة',
      few: '$count محاضرات لم يحضرها كاملة',
      two: 'محاضرتان لم يحضرهما كاملتين',
      one: 'محاضرة واحدة لم يحضرها كاملة',
      zero: 'لا غياب ولا تأخير',
    );
    return '$_temp0';
  }

  @override
  String get studentNoAbsences => 'حضر كل المحاضرات المسجّلة.';

  @override
  String get studentSourceNote =>
      'يشمل محاضرات المادة لكل تدريسييها كما نُزّلت آخر مرة (زر التحديث في السجل)، وتسجيلات هذا الهاتف.';

  @override
  String studentCounts(int lates, int excused, int byLeave) {
    return 'تأخير: $lates · مُجاز: $excused · منها بإجازة معتمدة: $byLeave';
  }

  @override
  String studentUntilNext(int count, String level) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يصل إلى $level بعد $count غياباً',
      few: 'يصل إلى $level بعد $count غيابات',
      two: 'يصل إلى $level بعد غيابين',
      one: 'يصل إلى $level بعد غياب واحد',
    );
    return '$_temp0';
  }

  @override
  String get studentOnLeave => 'بإجازة معتمدة';

  @override
  String get reportPeriodAll => 'الفصل كله';

  @override
  String get reportPeriodPick => 'فترة محددة…';

  @override
  String reportPeriod(String from, String to) {
    return 'الفترة: من $from إلى $to';
  }

  @override
  String get reportPeriodNote =>
      'عمود الغياب للمحاضرات ضمن الفترة فقط، والنسبة للفصل كله.';

  @override
  String get auditSearch => 'بحث';

  @override
  String get auditSearchActive => 'بحث (مفعّل)';

  @override
  String get auditActor => 'بريد المستخدم الذي نفّذ العملية';

  @override
  String get auditText => 'رقم جامعي أو نص';

  @override
  String get auditTextHelp => 'يُبحث في هدف العملية وقيمها قبل وبعد';

  @override
  String get auditAnyDate => 'كل التواريخ';

  @override
  String get auditClear => 'مسح';

  @override
  String get auditApply => 'بحث';

  @override
  String get auditNoMatch => 'لا نتائج مطابقة.';

  @override
  String get notifTitle => 'الإشعارات';

  @override
  String get notifCompose => 'رسالة جديدة';

  @override
  String get notifMessages => 'رسائل القسم';

  @override
  String get notifNoMessages => 'لا رسائل.';

  @override
  String get notifRequests => 'طلبات التعديل';

  @override
  String get notifDecisions => 'قرارات طلباتك';

  @override
  String get notifAlerts => 'طلبة وصلوا حدّ التنبيه';

  @override
  String get notifAlertsOnPhone => 'تظهر طلبة صفوفك على الهاتف.';

  @override
  String get notifNoAlerts => 'لا طلبة في مستوى التنبيه أو أعلى.';

  @override
  String get notifNew => 'جديد';

  @override
  String get notifApproved => 'وافق مسؤول المرحلة على طلبك';

  @override
  String get notifRejected => 'رُفض طلبك';

  @override
  String notifStageAlerts(String stage) {
    return '$stage: افتح لعرض الطلبة';
  }

  @override
  String notifOpenWarnings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count طالباً — فتح النسب والقوائم',
      few: '$count طلبة — فتح النسب والقوائم',
      two: 'طالبان — فتح النسب والقوائم',
      one: 'طالب واحد — فتح النسب والقوائم',
    );
    return '$_temp0';
  }

  @override
  String get notifAudience => 'إلى';

  @override
  String get notifToAll => 'الجميع';

  @override
  String get notifToTeachers => 'التدريسيون';

  @override
  String get notifToStageManagers => 'مسؤولو المراحل';

  @override
  String get notifToStage => 'مرحلة محددة';

  @override
  String get notifMessageTitle => 'العنوان';

  @override
  String get notifMessageBody => 'نص الرسالة';

  @override
  String get notifSend => 'إرسال';

  @override
  String get notifSent => 'أُرسلت الرسالة.';

  @override
  String get chartTitle => 'نسب الغياب';

  @override
  String get chartHelp =>
      'متوسط نسبة غياب الطلبة (من لم يغب يُحسب صفراً) للفصل الحالي. يقرأ إحصائيات كل المراحل، فاعرضه عند الحاجة.';

  @override
  String get chartShow => 'عرض الرسم';

  @override
  String get chartByStage => 'حسب المرحلة';

  @override
  String chartByCourse(String stage) {
    return 'حسب المادة — $stage';
  }

  @override
  String get chartTapStage => 'المس مرحلة لعرض موادها.';

  @override
  String get chartNoData => 'لا بيانات بعد.';

  @override
  String chartBarTip(String mean, int alert, int students) {
    return 'متوسط الغياب $mean٪ · في التنبيه فأعلى: $alert من $students طالب';
  }

  @override
  String get missedTitle => 'تسجيل محاضرة فائتة';

  @override
  String get missedHelp =>
      'لمحاضرة لم تُسجَّل في وقتها، لأي صف في مرحلتك. تُحفظ مباشرة على الخادم (يلزم الاتصال)، وتصل إلى هواتف التدريسيين، وتُحسب في النسب.';

  @override
  String get missedClass => 'الصف';

  @override
  String get missedPickClass => 'اختر الصف';

  @override
  String get missedDate => 'تاريخ المحاضرة';

  @override
  String missedLectureNo(int no) {
    return 'ستُحفظ المحاضرة رقم $no لهذا الصف في هذا اليوم.';
  }

  @override
  String get missedHint =>
      'اضغط على اسم الطالب لتغيير حالته بالترتيب: حاضر، غائب، متأخر، مُجاز.';

  @override
  String get missedAllPresent => 'الكل حاضر';

  @override
  String get missedSave => 'حفظ المحاضرة';

  @override
  String missedConfirm(
    int no,
    String date,
    String cls,
    int absent,
    int late,
    int excused,
    int present,
  ) {
    return 'ستُحفظ المحاضرة رقم $no بتاريخ $date لـ $cls:\nغائب $absent، متأخر $late، مُجاز $excused، حاضر $present.\nلا يحذفها بعد ذلك إلا مسؤول المرحلة أو المدير.';
  }

  @override
  String get missedSaved => 'حُفظت المحاضرة.';

  @override
  String get missedNoClasses => 'لا توجد صفوف مُسندة في هذه المرحلة.';

  @override
  String get missedNoStudents => 'لا يوجد طلبة في هذا الصف.';

  @override
  String get dashMissedHelp =>
      'لصف لم تُسجَّل محاضرته في وقتها، بأي تاريخ سابق.';

  @override
  String get yearMissed => 'السماح بتسجيل محاضرة فائتة';

  @override
  String get yearMissedOn =>
      'مفعّل: يرى مسؤول المرحلة والمدير «تسجيل محاضرة فائتة» في لوحة المرحلة، لأي صف في مرحلته وبأي تاريخ سابق.';

  @override
  String get yearMissedOff =>
      'معطّل: المحاضرة التي فات موعد إقفالها تُصحَّح بطلبات التعديل فقط.';

  @override
  String get missedDisabled =>
      'تسجيل المحاضرات الفائتة معطّل. يفعّله المدير من «إعدادات السنة».';

  @override
  String get yearSystems => 'نظام المراحل';

  @override
  String get yearSystemsHelp =>
      'المرحلة الفصلية: مواد كل فصل تُحسب نسبتها على أسابيع الفصل. المرحلة السنوية: موادها تستمر طوال السنة وتُحسب نسبتها على أسابيع السنة. العتبات نفسها للنظامين.';

  @override
  String get yearSystemSemester => 'فصلي';

  @override
  String get yearSystemAnnual => 'سنوي';

  @override
  String get yearWeeksYear => 'عدد أسابيع السنة (للمراحل السنوية)';

  @override
  String get yearWeeksYearHelp =>
      'مثلاً 30: مادة سنوية بثلاث وحدات = 90 محاضرة في السنة.';

  @override
  String assignmentsCourseInfoAnnual(String code, String units) {
    return '$code · $units وحدات · سنوية';
  }

  @override
  String get activityAction => 'متابعة التدريسيين';

  @override
  String get activityTitle => 'متابعة التدريسيين';

  @override
  String get activityHelp =>
      'آخر مرة فتح فيها كل تدريسي البرنامج، وآخر مرة رفع هاتفه حضوراً (تسجيل محاضرة أو تعديلها). تبدأ المتابعة من تحديث البرنامج هذا، فمن لم يفتحه بعد يظهر «لم يدخل بعد». المسّ اسماً لتفاصيله ومحاضراته وسجلات صفوفه ولإرسال إشعار.';

  @override
  String get activityAll => 'الكل';

  @override
  String get activityToday => 'اليوم';

  @override
  String get activityRecent => 'خلال 7 أيام';

  @override
  String get activityIdle => 'غير نشط';

  @override
  String get activityNever => 'لم يدخل بعد';

  @override
  String get activityEmpty => 'لا يوجد تدريسيون في هذا التصنيف.';

  @override
  String get activityNeverSeen => 'لم يدخل بعد';

  @override
  String activityLastSeen(String when) {
    return 'آخر دخول: $when';
  }

  @override
  String get activityNoUpload => 'لم يرفع حضوراً بعد';

  @override
  String activityLastUpload(String when) {
    return 'آخر رفع للحضور: $when';
  }

  @override
  String activityDevice(String device) {
    return 'الجهاز والإصدار: $device';
  }

  @override
  String activityLectures(int count) {
    return 'المحاضرات التي فتحها: $count';
  }

  @override
  String activityLectureNo(int no) {
    return 'المحاضرة $no';
  }

  @override
  String get activityLecturesError => 'تعذّرت قراءة المحاضرات.';

  @override
  String get activitySendMessage => 'إرسال إشعار';

  @override
  String activityMessageShown(int count) {
    return 'إرسال إشعار للمعروضين ($count)';
  }

  @override
  String activityRecipients(int count) {
    return '$count تدريسياً';
  }

  @override
  String activityTo(String names) {
    return 'إلى: $names';
  }

  @override
  String get activityInAppOnly =>
      'يظهر في «الإشعارات» داخل البرنامج مع شارة في الرئيسية عند فتحه، ولا يصل كإشعار هاتف والبرنامج مغلق.';

  @override
  String activitySent(int count) {
    return 'أُرسل الإشعار إلى $count.';
  }

  @override
  String get agoJustNow => 'الآن';

  @override
  String agoMinutes(int n) {
    return 'منذ $n دقيقة';
  }

  @override
  String agoHours(int n) {
    return 'منذ $n ساعة';
  }

  @override
  String agoDays(int n) {
    return 'منذ $n يوم';
  }

  @override
  String get notifToMe => 'رسالة خاصة';

  @override
  String activitySentPush(int count, int phones) {
    return 'أُرسل الإشعار إلى $count، ووصل إلى $phones هاتف.';
  }

  @override
  String activitySentNoPush(int count) {
    return 'أُرسل الإشعار إلى $count داخل البرنامج، وتعذّر إرساله إلى الهواتف الآن.';
  }

  @override
  String get activityPushOn => 'الإشعارات مفعّلة';

  @override
  String get activityPushOnLong =>
      'إشعارات الهاتف مفعّلة: تصله الرسائل والبرنامج مغلق.';

  @override
  String get activityPushOff =>
      'إشعارات الهاتف غير مفعّلة (لم يثبّت الإصدار 1.4 أو لم يسمح بالإشعارات).';

  @override
  String get activityPushNote =>
      'يصل إشعاراً على هاتف من ثبّت الإصدار 1.4 وسمح بالإشعارات، ويظهر للجميع في «الإشعارات» داخل البرنامج.';

  @override
  String get reportVerifyHint =>
      'امسح الرمز للتحقق من صحة الوثيقة، أو أدخل رمز التحقق:';

  @override
  String get annAction => 'إعلانات القسم';

  @override
  String get annTitle => 'إعلانات القسم';

  @override
  String get annHelp =>
      'تظهر هذه الإعلانات للجميع بلا تسجيل دخول في صفحة الإعلانات العامة، وهي التي يفتحها رمز QR المعلّق في القسم.';

  @override
  String get annEmpty => 'لا إعلانات بعد.';

  @override
  String get annAdd => 'إعلان جديد';

  @override
  String get annEdit => 'تعديل الإعلان';

  @override
  String get annFieldTitle => 'العنوان';

  @override
  String get annFieldBody => 'نص الإعلان';

  @override
  String get annSaved => 'حُفظ الإعلان.';

  @override
  String get annDeleteTitle => 'حذف الإعلان؟';

  @override
  String get annDeleteBody => 'يختفي من صفحة الإعلانات العامة فوراً.';

  @override
  String get annDeleted => 'حُذف الإعلان.';

  @override
  String get annQr => 'رمز صفحة الإعلانات';

  @override
  String get annQrHelp =>
      'علّق هذا الرمز في القسم: من يمسحه بكاميرا الهاتف يفتح صفحة الإعلانات.';

  @override
  String get annCopyLink => 'نسخ الرابط';

  @override
  String get annLinkCopied => 'نُسخ الرابط.';

  @override
  String get annPoster => 'ملصق PDF للطباعة';

  @override
  String get annPosterTitle => 'إعلانات القسم';

  @override
  String get annPosterLine => 'امسح الرمز بكاميرا الهاتف لعرض آخر الإعلانات';

  @override
  String annEdited(String date) {
    return 'عُدِّل $date';
  }

  @override
  String get releaseAction => 'إصدار التطبيق';

  @override
  String get releaseTitle => 'إصدار التطبيق';

  @override
  String get releaseHelp =>
      'بعد نشر APK جديد، اكتب رقمه ورابط تنزيله هنا: كل من نسخته أقدم يرى لافتة «تحديث جديد» مع زر التنزيل. الرقع الصغيرة (Shorebird) تصل وحدها ولا تحتاج هذا.';

  @override
  String releaseInstalled(String version) {
    return 'نسختك على هذا الجهاز: $version';
  }

  @override
  String get releaseLatest => 'أحدث إصدار (مثل 1.4.0)';

  @override
  String get releaseMinimum => 'أقدم إصدار مسموح (اختياري)';

  @override
  String get releaseMinimumHelp =>
      'من نسخته أقدم من هذا لا يستطيع استعمال التطبيق حتى يحدّث. اتركه فارغاً ما لم تتغير القواعد بشكل يكسر النسخ القديمة.';

  @override
  String get releaseAndroidUrl => 'رابط تنزيل Android';

  @override
  String get releaseIosUrl => 'رابط iOS (اختياري)';

  @override
  String get releaseUrlHelp =>
      'رابط عام يعمل بلا تسجيل دخول، مثل رابط Google Drive بمشاركة «أي شخص لديه الرابط».';

  @override
  String get releaseNotes => 'ما الجديد (يظهر في اللافتة)';

  @override
  String releasePreview(String latest) {
    return 'بعد الحفظ: من نسخته أقدم من $latest يرى لافتة التحديث.';
  }

  @override
  String releasePreviewRequired(String minimum) {
    return 'ومن نسخته أقدم من $minimum يُمنع من استعمال التطبيق حتى يحدّث.';
  }

  @override
  String get releaseSaved => 'حُفظ. تظهر اللافتة عند فتح التطبيق.';

  @override
  String get releaseConfirmTitle => 'إيقاف النسخ القديمة؟';

  @override
  String releaseConfirmBody(String minimum) {
    return 'كل من نسخته أقدم من $minimum لن يستطيع استعمال التطبيق حتى يثبّت التحديث، وقد تبقى عنده سجلات غير مرفوعة حتى يحدّث. تأكد أن الرابط يعمل قبل الحفظ.';
  }

  @override
  String get releaseLatestMissing => 'اكتب رقم أحدث إصدار.';

  @override
  String get releaseVersionInvalid => 'الصيغة: أرقام بنقاط، مثل 1.4.0';

  @override
  String get releaseMinimumAboveLatest =>
      'أقدم إصدار مسموح لا يكون أحدث من أحدث إصدار.';

  @override
  String get releaseUrlInvalid => 'الرابط يجب أن يبدأ بـ https://';

  @override
  String get releaseOpenLink => 'تجربة الرابط';

  @override
  String get activitySearch => 'ابحث باسم التدريسي أو بريده';

  @override
  String get coursePanelAction => 'لوحة المادة';

  @override
  String get coursePanelExport => 'تنزيل لوحة المادة PDF أو Excel';

  @override
  String get coursePanelInfo => 'المعلومات';

  @override
  String coursePanelLectures(int count) {
    return 'المحاضرات ($count)';
  }

  @override
  String coursePanelStudents(int count) {
    return 'الطلبة ($count)';
  }

  @override
  String get coursePanelMissing => 'لم تعد هذه المادة موجودة.';

  @override
  String coursePanelWithPractical(int count) {
    return 'نظري وعملي ($count مجاميع)';
  }

  @override
  String get coursePanelTheoryOnly => 'نظري فقط';

  @override
  String coursePanelLastLecture(String date) {
    return 'آخر محاضرة: $date';
  }

  @override
  String get coursePanelClasses => 'الصفوف والتدريسيون';

  @override
  String get coursePanelClassesHelp => 'المس صفاً لعرض سجله وتنزيله.';

  @override
  String get coursePanelNoClasses => 'لا تدريسي مُسنَد لهذه المادة بعد.';

  @override
  String get coursePanelNoTeacher => 'بلا تدريسي';

  @override
  String coursePanelLectureCount(int count) {
    return '$count محاضرة';
  }

  @override
  String get coursePanelAllPresent => 'لا غائب في هذه المحاضرة.';

  @override
  String get coursePanelSearch => 'ابحث باسم الطالب أو رقمه';

  @override
  String coursePanelReportTitle(String name) {
    return 'لوحة مادة $name';
  }

  @override
  String get coursePanelStudentsSheet => 'الطلبة';

  @override
  String get coursePanelLecturesSheet => 'المحاضرات';

  @override
  String get coursePanelGroup => 'المجموعة';

  @override
  String get coursePanelDate => 'التاريخ';

  @override
  String get coursePanelLectureNo => 'رقمها';

  @override
  String get coursePanelClass => 'الصف';

  @override
  String get coursePanelTeacher => 'التدريسي';

  @override
  String homeGroupsList(String groups) {
    return 'المجاميع: $groups';
  }

  @override
  String get homePickGroup => 'اختر المجموعة لتسجيل حضورها أو عرض سجلها.';

  @override
  String get fixDeleteLectures => 'محاضرات';

  @override
  String get fixAllStages => 'كل المراحل';

  @override
  String get fixLecturesPickDays => 'اختر اليوم أو الأيام';

  @override
  String fixLecturesDays(String from, String to) {
    return 'من $from إلى $to';
  }

  @override
  String fixLecturesTooLong(int days) {
    return 'اختر $days يوماً على الأكثر.';
  }

  @override
  String get fixDeleteLecturesHelp =>
      'تُحذف كل المحاضرات المسجلة في هذه الأيام للمرحلة والمادة المختارتين (أو للكل) مع حضورها، وتُزال من نسب الطلبة، وتُرفض طلبات التعديل المعلّقة عليها. لأيام أُدخلت للتجربة أو بالخطأ. لا يمكن التراجع، فخذ نسخة احتياطية قبلها إن شئت.';

  @override
  String get fixLecturesPhonesNote =>
      'تختفي من هاتف التدريسي حين يفتح الصف (التسجيل أو السجل)، إلا محاضرة لها حفظ غير مرفوع على هاتفه.';

  @override
  String fixLecturesList(int count) {
    return 'المحاضرات التي ستُحذف ($count)';
  }

  @override
  String get fixLecturesRejectNote => 'حُذفت المحاضرة من الإدارة.';

  @override
  String get fixLecturesCourse => 'المادة';

  @override
  String get fixAllCourses => 'كل المواد';

  @override
  String get studentsTitle => 'الطلبة';

  @override
  String get studentsAdd => 'إضافة طالب';

  @override
  String get studentsEdit => 'تعديل طالب';

  @override
  String get studentsRequired => 'اكتب الرقم الجامعي والاسم.';

  @override
  String get studentsNameHint => 'يُفضَّل الاسم الرباعي.';

  @override
  String get studentsNoSection => 'بلا شعبة';

  @override
  String get studentsCarryOverHelp =>
      'المحمَّل يحضر الامتحانات فقط، فلا يظهر في قوائم الحضور ولا النسب.';

  @override
  String studentsGroupOf(String course) {
    return 'مجموعة العملي: $course';
  }

  @override
  String get studentsNoGroup => 'بلا مجموعة (تُحدَّد لاحقاً)';

  @override
  String get studentsGroupsTitle => 'مجاميع العملي';

  @override
  String get studentsGroupsAll => 'المجموعة نفسها في كل المواد';

  @override
  String get studentsGroupsAllHelp =>
      'تُطبَّق على كل مادة فيها مجموعة بهذا الاسم، ثم يمكن تغيير أي مادة وحدها.';

  @override
  String get studentsGroupsMissing => 'ليس في أي مجموعة';

  @override
  String get studentsGroupsNote =>
      'يدخل الطالب المجموعة الجديدة من الآن، وحضوره السابق يبقى في محاضرات مجموعته القديمة.';

  @override
  String studentsMissingGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بلا مجموعة في $count مادة',
      few: 'بلا مجموعة في $count مواد',
      two: 'بلا مجموعة في مادتين',
      one: 'بلا مجموعة في مادة واحدة',
    );
    return '$_temp0';
  }

  @override
  String studentsFilterNoGroup(int count) {
    return 'بلا مجموعة ($count)';
  }

  @override
  String get studentsPhonesNote =>
      'يظهر الطالب في هواتف التدريسيين بعد مزامنتها (مرة يومياً، أو فوراً بـ«مزامنة الآن»).';

  @override
  String studentsAdded(String name) {
    return 'أُضيف $name.';
  }

  @override
  String get studentsSaved => 'حُفظت التعديلات.';

  @override
  String studentsExists(String name, String stage) {
    return 'هذا الرقم الجامعي مسجّل باسم $name في $stage.';
  }

  @override
  String get studentsElsewhere =>
      'تعذّرت الإضافة: الرقم الجامعي غالباً مسجّل في مرحلة أخرى. راجع المدير.';

  @override
  String get coursePanelDeleteLecture => 'حذف هذه المحاضرة';

  @override
  String coursePanelDeleteLectureBody(String lecture) {
    return 'تُحذف المحاضرة «$lecture» مع حضورها، وتخرج من نسب الطلبة، وتختفي من هاتف التدريسي عند فتحه الصف. لا يمكن التراجع.';
  }

  @override
  String get coursePanelLectureDeleted => 'حُذفت المحاضرة.';

  @override
  String get coursePanelLectureNotFound =>
      'لم تُعثر على هذه المحاضرة على الخادم (ربما حُذفت من قبل). أُعيد تحميل اللوحة.';

  @override
  String get studentsDelete => 'حذف الطالب';

  @override
  String get studentsDeleteTitle => 'حذف الطالب؟';

  @override
  String studentsDeleteBody(String name) {
    return 'يُحذف «$name» من المرحلة ومن كل مجاميع العملي، ولا يظهر بعدها في قوائم الحضور ولا النسب. لا يمكن التراجع، لكن يمكن إضافته من جديد.';
  }

  @override
  String studentsDeleteHistory(int absences, int leaves) {
    String _temp0 = intl.Intl.pluralLogic(
      absences,
      locale: localeName,
      other: '$absences غياب',
      many: '$absences غياباً',
      few: '$absences غيابات',
      two: 'غيابان',
      one: 'غياب واحد',
      zero: 'لا غياب',
    );
    String _temp1 = intl.Intl.pluralLogic(
      leaves,
      locale: localeName,
      other: '$leaves إجازة',
      many: '$leaves إجازة',
      few: '$leaves إجازات',
      two: 'إجازتان',
      one: 'إجازة واحدة',
      zero: 'لا إجازة',
    );
    return 'له في البرنامج $_temp0 و$_temp1، وتُحذف معه. إن كان منسحباً فالأفضل تغيير حالته إلى «منسحب» بدل حذفه.';
  }

  @override
  String studentsDeleted(String name) {
    return 'حُذف «$name»';
  }

  @override
  String get whatsNewHeading => 'ما الجديد';

  @override
  String get whatsNewIntro =>
      'ميزات أُضيفت في التحديث الأخير. وتجدها لاحقاً في «الملف الشخصي» تحت «ما الجديد».';

  @override
  String get whatsNewOk => 'فهمت';

  @override
  String whatsNewTitle(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'courseEdit': 'إضافة مادة وتعديلها',
      'lectureDelete': 'حذف محاضرة سُجّلت بالخطأ',
      'sectionGroups': 'المجاميع داخل كل شعبة',
      'studentGroups': 'مجاميع الطالب من نافذته',
      'sectionMove': 'نقل طالب بين الشعبتين',
      'studentDelete': 'حذف طالب',
      'other': '$id',
    });
    return '$_temp0';
  }

  @override
  String whatsNewBody(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'courseEdit': 'في «الربط» اختر المرحلة واضغط «إضافة مادة»: الرمز والاسم والوحدات والفصل وهل فيها عملي، ويمكن إضافتها للصباحي والمسائي معاً. ولتعديل مادة افتح بطاقتها واضغط «تعديل المادة». بعدها اربطها بتدريسييها كالمعتاد.',
      'lectureDelete': 'سجّلت محاضرة بيوم خاطئ أو لم تحصل؟ افتح «تسجيل الحضور» على تلك المحاضرة واضغط زر السلة أعلى الشاشة. يعمل قبل انتهاء مهلة الإقفال ويحتاج اتصالاً بالإنترنت.',
      'sectionGroups': 'في «الربط» افتح المادة واضغط «إنشاء / إعادة توزيع المجاميع» ثم فعّل «داخل كل شعبة»: مع 3 لكل شعبة تأخذ الشعبة أ المجاميع الثلاث الأولى والشعبة ب الثلاث التالية. ويمكن تطبيقه على كل المواد العملية مرة واحدة.',
      'studentGroups': 'في «الطلبة» المس الطالب لترى مجموعته في كل مادة وتغيّرها، أو اختر «المجموعة نفسها في كل المواد». وزر «بلا مجموعة» أعلى القائمة يعرض الطلبة الناقصين.',
      'sectionMove': 'غيّر «الشعبة» في نافذة الطالب، ثم اختر مجموعته في الشعبة الجديدة واحفظ. والنقل إلى الدراسة الأخرى من «نقل إلى مرحلة أخرى» أعلى النافذة.',
      'studentDelete': 'زر «حذف الطالب» أسفل نافذة الطالب لمن أُضيف بالخطأ. إن انسحب الطالب فالأفضل تغيير حالته إلى «منسحب».',
      'other': '$id',
    });
    return '$_temp0';
  }

  @override
  String get courseAdd => 'إضافة مادة';

  @override
  String get courseEdit => 'تعديل المادة';

  @override
  String get courseFormCode => 'رمز المادة';

  @override
  String get courseFormCodeHelp =>
      'مثل CS101. يكون فريداً في المرحلة، ويُكتب بالحروف اللاتينية.';

  @override
  String get courseFormCodeFixed =>
      'الرمز لا يُعدَّل هنا؛ تغييره من «تصحيح البيانات».';

  @override
  String get courseFormName => 'اسم المادة';

  @override
  String get courseFormUnitsLabel => 'عدد الوحدات';

  @override
  String get courseFormSemester => 'الفصل';

  @override
  String get courseFormSemester1 => 'الفصل الأول';

  @override
  String get courseFormSemester2 => 'الفصل الثاني';

  @override
  String get courseFormSemesterAnnual => 'سنوية (الفصلان معاً)';

  @override
  String get courseFormPractical => 'فيها عملي (مجاميع)';

  @override
  String get courseFormPracticalOff =>
      'المجاميع الموجودة تبقى، لكن العملي لن يظهر في «الربط».';

  @override
  String get courseFormBothShifts =>
      'أضفها للدراسة الأخرى أيضاً (صباحي ومسائي)';

  @override
  String get courseFormRequired => 'اكتب رمز المادة واسمها.';

  @override
  String get courseFormUnits => 'عدد الوحدات رقم من 1 إلى 20.';

  @override
  String courseAdded(String name) {
    return 'أُضيفت مادة «$name»';
  }

  @override
  String get courseSaved => 'حُفظت المادة';

  @override
  String courseExists(String code, String name, String stage) {
    return 'الرمز $code موجود أصلاً لمادة «$name» في $stage.';
  }
}
