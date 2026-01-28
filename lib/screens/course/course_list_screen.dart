import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../providers/course_provider.dart';
import '../../models/course.dart';
import '../../widgets/course_card.dart';
import 'course_detail_screen.dart';

class CourseListScreen extends StatefulWidget {
  const CourseListScreen({super.key});

  @override
  State<CourseListScreen> createState() => _CourseListScreenState();
}

class _CourseListScreenState extends State<CourseListScreen> {
  final _searchController = TextEditingController();
  CourseCategory? _selectedCategory;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CourseProvider>().loadCourses();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _handleSearch(String query) {
    if (query.isEmpty) {
      context.read<CourseProvider>().loadCourses();
    } else {
      context.read<CourseProvider>().searchCourses(query);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('课程列表'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(100),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: '搜索课程...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              _handleSearch('');
                            },
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: Theme.of(context).colorScheme.surface,
                  ),
                  onChanged: _handleSearch,
                ),
                const SizedBox(height: 8),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildCategoryChip(context, null, '全部'),
                      const SizedBox(width: 8),
                      ...CourseCategory.values.map(
                        (category) => Padding(
                          padding: const EdgeInsets.only(right: 8.0),
                          child: _buildCategoryChip(
                            context,
                            category,
                            _getCategoryName(category),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: Consumer<CourseProvider>(
        builder: (context, courseProvider, child) {
          if (courseProvider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (courseProvider.errorMessage != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    courseProvider.errorMessage!,
                    style: const TextStyle(color: Colors.red),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      courseProvider.loadCourses();
                    },
                    child: const Text('重试'),
                  ),
                ],
              ),
            );
          }

          if (courseProvider.courses.isEmpty) {
            return const Center(
              child: Text('暂无课程'),
            );
          }

          // 如果选择了分类，过滤课程
          final filteredCourses = _selectedCategory == null
              ? courseProvider.courses
              : courseProvider.courses
                  .where((course) => course.category == _selectedCategory)
                  .toList();

          return ListView.builder(
            itemCount: filteredCourses.length,
            itemBuilder: (context, index) {
              final course = filteredCourses[index];
              return CourseCard(
                course: course,
                onTap: () {
                  context.push('/course/${course.id}');
                },
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildCategoryChip(
    BuildContext context,
    CourseCategory? category,
    String label,
  ) {
    final isSelected = _selectedCategory == category;
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          _selectedCategory = selected ? category : null;
        });
        if (category == null) {
          context.read<CourseProvider>().loadCourses();
        } else {
          context.read<CourseProvider>().loadCoursesByCategory(category);
        }
      },
    );
  }

  String _getCategoryName(CourseCategory category) {
    switch (category) {
      case CourseCategory.math:
        return '数学';
      case CourseCategory.chinese:
        return '语文';
      case CourseCategory.english:
        return '英语';
      case CourseCategory.science:
        return '科学';
      case CourseCategory.history:
        return '历史';
      case CourseCategory.geography:
        return '地理';
    }
  }
}
