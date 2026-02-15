import 'package:flutter/material.dart';

import '../domain/triage_enums.dart';
import '../logic/triage_controller.dart';
import 'widgets/category_chip.dart';
import 'widgets/priority_chip.dart';
import 'widgets/resolved_toggle.dart';

class TriageDashboardPage extends StatefulWidget {
  final TriageController controller;

  const TriageDashboardPage({super.key, required this.controller});

  @override
  State<TriageDashboardPage> createState() => _TriageDashboardPageState();
}

class _TriageDashboardPageState extends State<TriageDashboardPage> {
  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onChanged);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onChanged);
    super.dispose();
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final width = MediaQuery.sizeOf(context).width;

    // Simple breakpoints
    final isMobile = width < 700;
    final isTablet = width >= 700 && width < 1100;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(isMobile ? 12 : 16),
          child: isMobile
              ? SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _Header(
                        showing: c.messages.length,
                        total: c.totalCount,
                        isMobile: isMobile,
                      ),
                      const SizedBox(height: 12),

                      _SummarySection(controller: c),

                      const SizedBox(height: 12),

                      _FiltersSection(
                        controller: c,
                        isMobile: isMobile,
                        isTablet: isTablet,
                      ),

                      const SizedBox(height: 12),

                      _MobileMessageList(
                        controller: c,
                        embeddedInScrollView: true,
                      ),
                    ],
                  ),
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _Header(
                      showing: c.messages.length,
                      total: c.totalCount,
                      isMobile: isMobile,
                    ),
                    const SizedBox(height: 12),

                    _SummarySection(controller: c),

                    const SizedBox(height: 12),

                    _FiltersSection(
                      controller: c,
                      isMobile: isMobile,
                      isTablet: isTablet,
                    ),

                    const SizedBox(height: 12),

                    Expanded(
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: _DesktopMessageTable(
                          controller: c,
                          isTablet: isTablet,
                        ),
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final int showing;
  final int total;
  final bool isMobile;

  const _Header({
    required this.showing,
    required this.total,
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            'Customer Support Triage Dashboard',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: isMobile ? 18 : 22,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          'Showing $showing / $total',
          style: const TextStyle(color: Colors.black54),
        ),
      ],
    );
  }
}

class _SummarySection extends StatelessWidget {
  final TriageController controller;

  const _SummarySection({required this.controller});

  @override
  Widget build(BuildContext context) {
    final c = controller;

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        _SummaryCard(
          title: 'Visible',
          value: '${c.visibleCount}',
          subtitle: 'of ${c.totalCount} total',
        ),

        // Categories
        _SummaryCard(
          title: 'Bugs',
          value: '${c.visibleCountByCategory(TriageCategory.bug)}',
          subtitle: 'of ${c.countByCategory(TriageCategory.bug)}',
        ),
        _SummaryCard(
          title: 'Billing',
          value: '${c.visibleCountByCategory(TriageCategory.billing)}',
          subtitle: 'of ${c.countByCategory(TriageCategory.billing)}',
        ),
        _SummaryCard(
          title: 'Feature Requests',
          value: '${c.visibleCountByCategory(TriageCategory.featureRequest)}',
          subtitle: 'of ${c.countByCategory(TriageCategory.featureRequest)}',
        ),
        _SummaryCard(
          title: 'General',
          value: '${c.visibleCountByCategory(TriageCategory.general)}',
          subtitle: 'of ${c.countByCategory(TriageCategory.general)}',
        ),

        // Priorities
        _SummaryCard(
          title: 'High Priority',
          value: '${c.visibleCountByPriority(TriagePriority.high)}',
          subtitle: 'of ${c.countByPriority(TriagePriority.high)}',
          emphasize: true,
        ),
        _SummaryCard(
          title: 'Medium Priority',
          value: '${c.visibleCountByPriority(TriagePriority.medium)}',
          subtitle: 'of ${c.countByPriority(TriagePriority.medium)}',
        ),
        _SummaryCard(
          title: 'Low Priority',
          value: '${c.visibleCountByPriority(TriagePriority.low)}',
          subtitle: 'of ${c.countByPriority(TriagePriority.low)}',
        ),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String title;
  final String value;
  final String? subtitle;
  final bool emphasize;

  const _SummaryCard({
    required this.title,
    required this.value,
    this.subtitle,
    this.emphasize = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 170,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: emphasize
            ? Border.all(color: Colors.red.withOpacity(0.4))
            : Border.all(color: Colors.black12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(color: Colors.black54, fontSize: 12),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: emphasize ? Colors.red : Colors.black87,
            ),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 2),
            Text(
              subtitle!,
              style: const TextStyle(fontSize: 11, color: Colors.black45),
            ),
          ],
        ],
      ),
    );
  }
}

class _FiltersSection extends StatefulWidget {
  final TriageController controller;
  final bool isMobile;
  final bool isTablet;

  const _FiltersSection({
    required this.controller,
    required this.isMobile,
    required this.isTablet,
  });

  @override
  State<_FiltersSection> createState() => _FiltersSectionState();
}

class _FiltersSectionState extends State<_FiltersSection> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(
      text: widget.controller.searchQuery,
    );
    widget.controller.addListener(_syncSearchText);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_syncSearchText);
    _searchController.dispose();
    super.dispose();
  }

  void _syncSearchText() {
    final desired = widget.controller.searchQuery;
    if (_searchController.text != desired) {
      _searchController.value = _searchController.value.copyWith(
        text: desired,
        selection: TextSelection.collapsed(offset: desired.length),
        composing: TextRange.empty,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;

    return Wrap(
      spacing: 12,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        _CategoryDropdown(value: c.selectedCategory, onChanged: c.setCategory),
        _PriorityDropdown(value: c.selectedPriority, onChanged: c.setPriority),
        _SearchBox(
          controller: _searchController,
          onChanged: c.setSearchQuery,
          width: widget.isMobile ? null : (widget.isTablet ? 260 : 340),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Checkbox(
              value: c.hideResolved,
              onChanged: (v) => c.toggleHideResolved(v ?? false),
            ),
            const Text('Hide resolved'),
          ],
        ),
        TextButton.icon(
          onPressed: c.clearFilters,
          icon: const Icon(Icons.refresh),
          label: const Text('Clear filters'),
        ),
      ],
    );
  }
}

class _MobileMessageList extends StatelessWidget {
  final TriageController controller;

  final bool embeddedInScrollView;

  const _MobileMessageList({
    required this.controller,
    this.embeddedInScrollView = false,
  });

  @override
  Widget build(BuildContext context) {
    final messages = controller.messages;

    if (messages.isEmpty) {
      return const Center(child: Text('No messages match your filters.'));
    }

    return ListView.separated(
      shrinkWrap: embeddedInScrollView,
      physics: embeddedInScrollView
          ? const NeverScrollableScrollPhysics()
          : const AlwaysScrollableScrollPhysics(),
      itemCount: messages.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, i) {
        final m = messages[i];

        return Container(
          decoration: BoxDecoration(
            color: const Color(0xFFFAFAFD),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.black12),
          ),
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      m.customerName ?? 'Unknown customer',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  PriorityChip(priority: m.priority),
                ],
              ),
              const SizedBox(height: 6),
              Text(m.body, maxLines: 4, overflow: TextOverflow.ellipsis),
              const SizedBox(height: 10),
              Row(
                children: [
                  CategoryChip(category: m.category),
                  const SizedBox(width: 8),
                  StatusChip(isResolved: m.isResolved),
                  const Spacer(),
                  ResolveActionButton(
                    isResolved: m.isResolved,
                    onPressed: () => controller.toggleResolved(m.id),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _DesktopMessageTable extends StatelessWidget {
  final TriageController controller;
  final bool isTablet;

  const _DesktopMessageTable({
    required this.controller,
    required this.isTablet,
  });

  @override
  Widget build(BuildContext context) {
    final messages = controller.messages;

    if (messages.isEmpty) {
      return const Center(child: Text('No messages match your filters.'));
    }

    return SingleChildScrollView(
      child: DataTable(
        columnSpacing: isTablet ? 16 : 24,
        headingRowHeight: 44,
        dataRowMinHeight: 56,
        dataRowMaxHeight: 72,
        columns: const [
          DataColumn(label: Text('Customer')),
          DataColumn(label: Text('Message')),
          DataColumn(label: Text('Category')),
          DataColumn(label: Text('Priority')),
          DataColumn(label: Text('Status')),
          DataColumn(label: Text('Action')),
        ],
        rows: messages.map((m) {
          return DataRow(
            cells: [
              DataCell(
                Text(
                  m.customerName ?? 'Unknown',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              DataCell(
                SizedBox(
                  width: isTablet ? 220 : 360,
                  child: Text(
                    m.body,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              DataCell(CategoryChip(category: m.category)),
              DataCell(PriorityChip(priority: m.priority)),
              DataCell(StatusChip(isResolved: m.isResolved)),
              DataCell(
                ResolveActionButton(
                  isResolved: m.isResolved,
                  onPressed: () => controller.toggleResolved(m.id),
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}

class _CategoryDropdown extends StatelessWidget {
  final TriageCategory? value;
  final ValueChanged<TriageCategory?> onChanged;

  const _CategoryDropdown({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return DropdownButton<TriageCategory?>(
      value: value,
      hint: const Text('Category: All'),
      onChanged: onChanged,
      items: [
        const DropdownMenuItem<TriageCategory?>(
          value: null,
          child: Text('Category: All'),
        ),
        ...TriageCategory.values.map(
          (c) =>
              DropdownMenuItem<TriageCategory?>(value: c, child: Text(c.label)),
        ),
      ],
    );
  }
}

class _PriorityDropdown extends StatelessWidget {
  final TriagePriority? value;
  final ValueChanged<TriagePriority?> onChanged;

  const _PriorityDropdown({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return DropdownButton<TriagePriority?>(
      value: value,
      hint: const Text('Priority: All'),
      onChanged: onChanged,
      items: [
        const DropdownMenuItem<TriagePriority?>(
          value: null,
          child: Text('Priority: All'),
        ),
        ...TriagePriority.values.map(
          (p) =>
              DropdownMenuItem<TriagePriority?>(value: p, child: Text(p.label)),
        ),
      ],
    );
  }
}

class _SearchBox extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final double? width;

  const _SearchBox({
    required this.controller,
    required this.onChanged,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    final field = TextField(
      controller: controller,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: 'Search messages or customer...',
        prefixIcon: const Icon(Icons.search),
        isDense: true,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );

    if (width == null) return field;
    return SizedBox(width: width, child: field);
  }
}
