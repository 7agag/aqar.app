import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../../features/auth/presentation/bloc/auth_event.dart';
import '../../../features/auth/presentation/bloc/auth_state.dart';
import '../../../mock_data/mock_ids.dart';
import '../../theme/app_colors.dart';
import '../demo_mode_bloc.dart';
import '../demo_mode_state.dart';

/// Subtle floating switch between the Live API and Mock Data.
///
/// Tapping it flips demo mode. Turning demo mode off while a demo session is
/// active signs the demo user out so the next API call cannot leak.
class DemoModePill extends StatelessWidget {
  const DemoModePill({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DemoModeBloc, DemoModeState>(
      buildWhen: (previous, current) =>
          previous.isDemoMode != current.isDemoMode,
      builder: (context, state) {
        final isDemo = state.isDemoMode;

        return Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(30),
            onTap: () {
              final demoBloc = context.read<DemoModeBloc>();
              final authBloc = context.read<AuthBloc>();
              final turningOff = demoBloc.isDemoMode;

              demoBloc.setEnabled(!turningOff);

              if (!turningOff) return;

              // Only a demo session has to be torn down. A real session keeps
              // its token so switching back to Live API just resumes it.
              final authState = authBloc.state;
              final isDemoSession = authState is AuthProfileLoaded &&
                  authState.user.email == MockIds.demoUserEmail;
              if (isDemoSession) authBloc.add(LogoutRequested());
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: isDemo ? AppColors.primary : Colors.white,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: isDemo
                      ? AppColors.primary
                      : AppColors.textHint.withValues(alpha: 0.35),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isDemo
                          ? Colors.white
                          : const Color(0xFF2ECC71),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    isDemo ? 'MOCK DATA' : 'LIVE API',
                    style: TextStyle(
                      fontSize: 10,
                      letterSpacing: 0.8,
                      fontWeight: FontWeight.w800,
                      color: isDemo ? Colors.white : AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Icon(
                    isDemo
                        ? Icons.science_outlined
                        : Icons.cloud_done_outlined,
                    size: 14,
                    color: isDemo ? Colors.white : AppColors.textSecondary,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
