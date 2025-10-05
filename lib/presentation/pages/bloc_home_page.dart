import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../business_logic/blocs/counter/counter_bloc.dart';
import '../../business_logic/blocs/counter/counter_event.dart';
import '../../business_logic/blocs/counter/counter_state.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_text_styles.dart';

class BlocHomePage extends StatelessWidget {
  const BlocHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CounterBloc(),
      child: const _BlocHomePageView(),
    );
  }
}

class _BlocHomePageView extends StatelessWidget {
  const _BlocHomePageView();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('${AppConstants.appName} - BLoC Demo'),
        actions: [
          BlocBuilder<CounterBloc, CounterState>(
            builder: (context, state) {
              return IconButton(
                onPressed: context.read<CounterBloc>().isAtMinimum 
                    ? null 
                    : () => context.read<CounterBloc>().add(const CounterReset()),
                icon: const Icon(Icons.refresh),
                tooltip: 'Reset Counter',
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        child: BlocListener<CounterBloc, CounterState>(
          listener: (context, state) {
            // Handle side effects here (like showing snackbars, navigation, etc.)
            if (state is CounterValue && state.error != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.error!),
                  backgroundColor: theme.colorScheme.error,
                ),
              );
            }
          },
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.cardPadding),
                    child: Column(
                      children: [
                        Text(
                          'BLoC Counter Demo',
                          style: AppTextStyles.h4.copyWith(
                            color: theme.colorScheme.primary,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          'This demonstrates the BLoC pattern for state management',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: theme.colorScheme.onSurface,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
                Text(
                  'Counter Value:',
                  style: AppTextStyles.bodyLarge.copyWith(
                    color: theme.colorScheme.onBackground,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.md),
                
                // Counter Display with BlocBuilder
                BlocBuilder<CounterBloc, CounterState>(
                  builder: (context, state) {
                    int displayValue = 0;
                    bool isLoading = false;
                    
                    if (state is CounterValue) {
                      displayValue = state.value;
                      isLoading = state.isLoading;
                    }
                    
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                        vertical: AppSpacing.md,
                      ),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(AppBorderRadius.md),
                      ),
                      child: isLoading
                          ? const CircularProgressIndicator()
                          : Text(
                              '$displayValue',
                              style: AppTextStyles.h1.copyWith(
                                color: theme.colorScheme.onPrimaryContainer,
                              ),
                            ),
                    );
                  },
                ),
                
                const SizedBox(height: AppSpacing.md),
                
                // Status Text
                BlocBuilder<CounterBloc, CounterState>(
                  builder: (context, state) {
                    final bloc = context.read<CounterBloc>();
                    String statusText = '';
                    Color statusColor = theme.colorScheme.onBackground;
                    
                    if (bloc.isAtMaximum) {
                      statusText = 'Maximum reached!';
                      statusColor = theme.colorScheme.error;
                    } else if (bloc.isAtMinimum) {
                      statusText = 'Minimum reached!';
                      statusColor = theme.colorScheme.secondary;
                    }
                    
                    return statusText.isNotEmpty
                        ? Text(
                            statusText,
                            style: AppTextStyles.labelMedium.copyWith(
                              color: statusColor,
                            ),
                          )
                        : const SizedBox.shrink();
                  },
                ),
                
                const SizedBox(height: AppSpacing.xxl),
                
                // Action Buttons
                BlocBuilder<CounterBloc, CounterState>(
                  builder: (context, state) {
                    final bloc = context.read<CounterBloc>();
                    
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        FloatingActionButton(
                          onPressed: bloc.isAtMinimum 
                              ? null 
                              : () => context.read<CounterBloc>().add(const CounterDecrement()),
                          heroTag: 'decrement',
                          tooltip: 'Decrement',
                          child: const Icon(Icons.remove),
                        ),
                        FloatingActionButton.extended(
                          onPressed: bloc.isAtMaximum 
                              ? null 
                              : () => context.read<CounterBloc>().add(const CounterIncrement()),
                          heroTag: 'increment',
                          tooltip: 'Increment',
                          icon: const Icon(Icons.add),
                          label: const Text('Add'),
                        ),
                      ],
                    );
                  },
                ),
                
                const SizedBox(height: AppSpacing.lg),
                
                // Quick Actions
                Wrap(
                  spacing: AppSpacing.sm,
                  children: [
                    ElevatedButton(
                      onPressed: () => context.read<CounterBloc>().add(const CounterSetValue(10)),
                      child: const Text('Set to 10'),
                    ),
                    ElevatedButton(
                      onPressed: () => context.read<CounterBloc>().add(const CounterSetValue(50)),
                      child: const Text('Set to 50'),
                    ),
                    ElevatedButton(
                      onPressed: () => context.read<CounterBloc>().add(const CounterSetValue(100)),
                      child: const Text('Set to 100'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}