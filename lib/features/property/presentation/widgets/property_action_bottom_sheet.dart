import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:aqar/features/property/domain/entities/property_entity.dart';
import 'package:aqar/features/property/presentation/bloc/property_bloc.dart';
import 'package:aqar/features/property/presentation/bloc/property_event.dart';
import 'package:aqar/features/sponsor/presentation/pages/sponsorship_page.dart';
import 'package:aqar/core/localization/app_strings.dart';
import 'package:aqar/core/theme/app_colors.dart';

void showPropertyActionSheet(BuildContext context, PropertyEntity property) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (sheetCtx) => Container(
      padding: EdgeInsets.fromLTRB(24, 24, 24, 32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Color(0xFFE0E0E0),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(height: 24),
            Text(
              AppStrings.editProperty,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 24),
            _actionTile(
              icon: Icons.rocket_launch_rounded,
              title: AppStrings.promote,
              color: AppColors.primary,
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SponsorshipPage(
                      propertyId: property.propertyId,
                    ),
                  ),
                );
              },
            ),
            _actionTile(
              icon: Icons.visibility_off_rounded,
              title: AppStrings.unlist,
              color: AppColors.navyBlue,
              onTap: () async {
                final confirm = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: Text(AppStrings.unlist),
                    content: Text(AppStrings.unlistConfirm),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx, false),
                        child: Text(AppStrings.cancel),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(ctx, true),
                        child: Text(AppStrings.confirm),
                      ),
                    ],
                  ),
                );
                if (confirm == true && context.mounted) {
                  Navigator.pop(sheetCtx);
                  context.read<PropertyBloc>().add(
                        EditPropertyRequested(
                          id: property.propertyId,
                          data: const {'listing_status': 'inactive'},
                        ),
                      );
                }
              },
            ),
            _actionTile(
              icon: Icons.delete_outline_rounded,
              title: AppStrings.delete,
              color: AppColors.error,
              isDestructive: true,
              onTap: () async {
                final confirm = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: Text(AppStrings.delete),
                    content: Text(AppStrings.deleteConfirm),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx, false),
                        child: Text(AppStrings.cancel),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(ctx, true),
                        child: Text(
                          AppStrings.delete,
                          style: TextStyle(color: AppColors.error),
                        ),
                      ),
                    ],
                  ),
                );
                if (confirm == true && context.mounted) {
                  Navigator.pop(sheetCtx);
                  context.read<PropertyBloc>().add(
                        DeletePropertyRequested(id: property.propertyId),
                      );
                }
              },
            ),
          ],
        ),
      ),
    ),
  );
}

Widget _actionTile({
  required IconData icon,
  required String title,
  required Color color,
  required VoidCallback onTap,
  bool isDestructive = false,
}) {
  return Container(
    margin: EdgeInsets.only(bottom: 8),
    decoration: BoxDecoration(
      color: (isDestructive ? AppColors.error : color).withValues(alpha: 0.06),
      borderRadius: BorderRadius.circular(14),
    ),
    child: ListTile(
      leading: Icon(icon, color: color),
      title: Text(
        title,
        style: TextStyle(fontWeight: FontWeight.w600, color: color),
      ),
      trailing: Icon(Icons.chevron_right_rounded, color: color),
      onTap: onTap,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    ),
  );
}
