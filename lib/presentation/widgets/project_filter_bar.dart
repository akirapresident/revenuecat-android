import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/project_model.dart';

class ProjectFilterBar extends StatelessWidget {
  final List<ProjectModel> projects;
  final String? selectedProjectId;
  final Function(String?) onProjectSelected;

  const ProjectFilterBar({
    super.key,
    required this.projects,
    this.selectedProjectId,
    required this.onProjectSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          // "All Projects" option
          _ProjectPill(
            label: 'All Projects',
            isSelected: selectedProjectId == null,
            onTap: () => onProjectSelected(null),
          ),
          const SizedBox(width: 8),
          
          // Project pills
          ...projects.map((project) => Padding(
                padding: const EdgeInsets.only(right: 8),
                child: _ProjectPill(
                  label: project.name,
                  isSelected: selectedProjectId == project.id,
                  onTap: () => onProjectSelected(project.id),
                ),
              )),
        ],
      ),
    );
  }
}

class _ProjectPill extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _ProjectPill({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.cardBackground,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}

