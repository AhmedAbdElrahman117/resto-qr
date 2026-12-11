import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resto_qr/Core/Utils/app_constants.dart';
import 'package:resto_qr/Core/Utils/app_text.dart';
import 'package:resto_qr/Core/Utils/app_localiztion.dart';
import 'package:resto_qr/Core/Utils/app_theme.dart';
import 'package:resto_qr/Core/Utils/navigation.dart';
import 'package:resto_qr/Core/Utils/responsive.dart';
import 'package:resto_qr/Core/Widgets/custom_text_field.dart';
import 'package:resto_qr/Feature/Auth/Helper/business_info_helper.dart';
import 'package:resto_qr/Feature/Auth/Widgets/pick_image_button.dart';
import 'package:resto_qr/Feature/Maps/Model/place_model.dart';
import 'package:resto_qr/Feature/Maps/View%20Model/map_cubit.dart';
import 'package:resto_qr/Feature/Maps/map_view.dart';

class SignUpBusinessInfo extends StatelessWidget {
  const SignUpBusinessInfo({
    super.key,
    required this.businessInfoHelper,
  });

  final BusinessInfoHelper businessInfoHelper;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    final hPad = Responsive.horizontalPadding(MediaQuery.sizeOf(context).width);
    final fieldGap = Responsive.h(context, 16, min: 12, max: 20);
    return Form(
      key: businessInfoHelper.businessInfo,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: .fromLTRB(
          hPad,
          Responsive.h(context, 20, min: 12, max: 24),
          hPad,
          Responsive.h(context, 32, min: 20, max: 40),
        ),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Text(
              l10n.businessInfo,
              style: AppText().bold24(context),
            ),
            SizedBox(height: Responsive.h(context, 6, min: 4, max: 10)),
            Text(
              l10n.addRestaurantDetails,
              style: AppText().regular14(context),
            ),
            SizedBox(height: Responsive.h(context, 20, min: 14, max: 26)),
            PickImageButton(
              title: l10n.uploadRestaurantLogo,
              onImageSelected: (imagePath) {
                businessInfoHelper.image = imagePath;
              },
            ),
            SizedBox(height: Responsive.h(context, 20, min: 14, max: 26)),
            nameTextField(),
            SizedBox(height: fieldGap),
            locationTextField(context),
            SizedBox(height: fieldGap),
            addressTextField(),
            SizedBox(height: fieldGap),
            _BusinessHoursSection(
              businessInfoHelper: businessInfoHelper,
            ),
            SizedBox(height: fieldGap),
            descriptionTextField(),
          ],
        ),
      ),
    );
  }

  Widget descriptionTextField() {
    final l10n = AppLocalization.current;
    return CustomTextField(
      controller: businessInfoHelper.descriptionController,
      labelText: l10n.descriptionOptional,
      hintText: l10n.addRestaurantDescription,
      focusNode: businessInfoHelper.descriptionFocus,
      maxLines: 6,
      validator: (_) => null,
    );
  }

  CustomTextField addressTextField() {
    final l10n = AppLocalization.current;
    return CustomTextField(
      controller: businessInfoHelper.addressController,
      prefixIcon: Icons.map,
      labelText: l10n.restaurantAddress,
      hintText: l10n.enterRestaurantAddress,
      focusNode: businessInfoHelper.addressFocus,
      nextFocus: businessInfoHelper.descriptionFocus,
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return l10n.restaurantAddressRequired;
        }
        return null;
      },
    );
  }

  CustomTextField locationTextField(
    BuildContext context,
  ) {
    final l10n = AppLocalization.of(context);
    return CustomTextField(
      controller: businessInfoHelper.locationController,
      prefixIcon: Icons.location_pin,
      labelText: l10n.restaurantLocation,
      hintText: l10n.selectRestaurantLocation,
      enabled: false,
      onTap: () async {
        var res =
            await Navigation().push(
                  context,
                  BlocProvider(
                    create: (context) => MapCubit()
                      ..initMap(
                        onDisableGPS: (location) {},
                        onDeny: (location) {},
                        onPermanentlyDenied: (location) {},
                      ),
                    child: MapView(),
                  ),
                )
                as PlaceModel?;

        if (res != null) {
          businessInfoHelper.selectedPlace = res;

          businessInfoHelper.locationController.text = '${res.lat}, ${res.lng}';

          businessInfoHelper.addressController.text = res.address;
        }
      },
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return l10n.restaurantLocationRequired;
        }
        return null;
      },
    );
  }

  CustomTextField nameTextField() {
    final l10n = AppLocalization.current;
    return CustomTextField(
      controller: businessInfoHelper.nameController,
      prefixIcon: Icons.local_restaurant,
      labelText: l10n.restaurantName,
      hintText: l10n.enterRestaurantName,
      focusNode: businessInfoHelper.nameFocus,
      nextFocus: businessInfoHelper.addressFocus,
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return l10n.restaurantNameRequired;
        }
        return null;
      },
    );
  }
}

class _BusinessHoursSection extends StatelessWidget {
  const _BusinessHoursSection({
    required this.businessInfoHelper,
  });

  final BusinessInfoHelper businessInfoHelper;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalization.of(context);
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          l10n.openingHours,
          style: AppText().semiBold14(context),
        ),
        SizedBox(height: Responsive.h(context, 10, min: 8, max: 14)),
        LayoutBuilder(
          builder: (context, constraints) {
            final openPicker = _TimePickerField(
              notifier: businessInfoHelper.openTime,
              label: l10n.openTime,
              placeholder: l10n.selectOpenTime,
              icon: Icons.wb_sunny_outlined,
              defaultInitialTime: const TimeOfDay(hour: 9, minute: 0),
              validator: (value) {
                if (value == null) {
                  return l10n.openTimeRequired;
                }
                return null;
              },
            );

            final closePicker = _TimePickerField(
              notifier: businessInfoHelper.closeTime,
              label: l10n.closeTime,
              placeholder: l10n.selectCloseTime,
              icon: Icons.nights_stay_outlined,
              defaultInitialTime: const TimeOfDay(hour: 23, minute: 0),
              validator: (value) {
                if (value == null) {
                  return l10n.closeTimeRequired;
                }
                final open = businessInfoHelper.openTime.value;
                if (open != null &&
                    open.hour == value.hour &&
                    open.minute == value.minute) {
                  return l10n.closeTimeSameAsOpen;
                }
                return null;
              },
            );

            if (constraints.maxWidth < 310) {
              return Column(
                spacing: Responsive.spacing(context, 10),
                children: [openPicker, closePicker],
              );
            }

            return Row(
              crossAxisAlignment: .start,
              children: [
                Expanded(child: openPicker),
                SizedBox(width: Responsive.spacing(context, 12)),
                Expanded(child: closePicker),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _TimePickerField extends StatelessWidget {
  const _TimePickerField({
    required this.notifier,
    required this.label,
    required this.placeholder,
    required this.icon,
    required this.defaultInitialTime,
    required this.validator,
  });

  final ValueNotifier<TimeOfDay?> notifier;
  final String label;
  final String placeholder;
  final IconData icon;
  final TimeOfDay defaultInitialTime;
  final String? Function(TimeOfDay? value) validator;

  Future<void> _pickTime(
    BuildContext context,
    FormFieldState<TimeOfDay> field,
  ) async {
    FocusScope.of(context).unfocus();
    final picked = await showTimePicker(
      context: context,
      initialTime: notifier.value ?? defaultInitialTime,
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
          child: child!,
        );
      },
    );
    if (picked != null) {
      notifier.value = picked;
      field.didChange(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme();
    final constants = AppConstants();
    return FormField<TimeOfDay>(
      initialValue: notifier.value,
      validator: (_) => validator(notifier.value),
      builder: (field) {
        final hasError = field.hasError;
        return ValueListenableBuilder<TimeOfDay?>(
          valueListenable: notifier,
          builder: (context, selectedTime, _) {
            final isSelected = selectedTime != null;
            return Column(
              crossAxisAlignment: .start,
              mainAxisSize: .min,
              children: [
                InkWell(
                  onTap: () => _pickTime(context, field),
                  borderRadius: .circular(Responsive.radius(context, 8)),
                  child: Container(
                    padding: .symmetric(
                      horizontal: Responsive.spacing(context, 12),
                      vertical: Responsive.spacing(context, 12),
                    ),
                    decoration: BoxDecoration(
                      color: theme.fillColor(context),
                      borderRadius: .circular(Responsive.radius(context, 8)),
                      border: .all(
                        color: hasError
                            ? constants.errorRed
                            : isSelected
                            ? constants.neonBlue
                            : theme.borderColor(context),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          icon,
                          size: Responsive.icon(context, 20),
                          color: isSelected
                              ? constants.neonBlue
                              : theme.iconColor(context),
                        ),
                        SizedBox(width: Responsive.spacing(context, 10)),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: .start,
                            mainAxisSize: .min,
                            children: [
                              Text(
                                label,
                                maxLines: 1,
                                overflow: .ellipsis,
                                style: AppText().regular12(
                                  context,
                                  theme.secondaryText(context),
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                isSelected
                                    ? BusinessInfoHelper.formatTime12Hour(
                                        selectedTime,
                                      )
                                    : placeholder,
                                maxLines: 1,
                                overflow: .ellipsis,
                                style: AppText()
                                    .regular14(context)
                                    .copyWith(
                                      fontWeight: isSelected ? .w600 : .w400,
                                      color: isSelected
                                          ? theme.primaryText(context)
                                          : theme.secondaryText(context),
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (hasError) ...[
                  const SizedBox(height: 6),
                  Padding(
                    padding: .symmetric(
                      horizontal: Responsive.spacing(context, 12),
                    ),
                    child: Text(
                      field.errorText!,
                      style: AppText().regular12(context, constants.errorRed),
                    ),
                  ),
                ],
              ],
            );
          },
        );
      },
    );
  }
}
