import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quotes_project/src/core/theme/app_theme.dart';
import 'package:quotes_project/src/feature/home/cubit/home_cubit.dart';
import 'package:quotes_project/src/feature/home/screens/home_screen.dart';
import 'package:quotes_project/src/feature/home/screens/like_screen.dart';
import 'package:quotes_project/src/feature/home/widget/add_widget.dart';
import 'package:quotes_project/src/feature/main/cubit/main_cubit.dart';
import 'package:quotes_project/src/feature/main/cubit/main_state.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  Future<void> _openAddSheet(BuildContext context) async {
    final homeCubit = context.read<HomeCubit>();

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => const AddQuoteWidget(),
    );

    // * yangi iqtibos qo'shilgandan keyin ro'yxatni yangilaymiz
    await homeCubit.getData();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => MainCubit()),
        BlocProvider(create: (_) => HomeCubit()..getData()),
      ],
      child: BlocBuilder<MainCubit, MainState>(
        builder: (context, state) {
          return Scaffold(
            body: IndexedStack(
              index: state.currentIndex,
              children: const [HomeScreen(), FavoritesScreen()],
            ),
            bottomNavigationBar: _AppNavBar(
              index: state.currentIndex,
              onTap: (index) => context.read<MainCubit>().changePage(index),
            ),
            floatingActionButton: state.currentIndex == 0
                ? FloatingActionButton(
                    onPressed: () => _openAddSheet(context),
                    elevation: 0,
                    highlightElevation: 0,
                    backgroundColor: scheme.primary,
                    foregroundColor: scheme.onPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(Icons.add_rounded),
                  )
                : null,
          );
        },
      ),
    );
  }
}

class _AppNavBar extends StatelessWidget {
  final int index;
  final ValueChanged<int> onTap;

  const _AppNavBar({required this.index, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: scheme.surface,
        border: Border(top: BorderSide(color: context.palette.border)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 58,
          child: Row(
            children: [
              _NavBarItem(
                icon: Icons.format_quote_outlined,
                activeIcon: Icons.format_quote_rounded,
                label: 'Quotes',
                selected: index == 0,
                onTap: () => onTap(0),
              ),
              _NavBarItem(
                icon: Icons.favorite_border_rounded,
                activeIcon: Icons.favorite_rounded,
                label: 'Favorites',
                selected: index == 1,
                onTap: () => onTap(1),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavBarItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _NavBarItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = selected ? scheme.onSurface : context.palette.muted;

    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(selected ? activeIcon : icon, size: 22, color: color),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
