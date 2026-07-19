import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

void main() {
  runApp(const NexusTodoApp());
}

class NexusTodoApp extends StatelessWidget {
  const NexusTodoApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nexus To-Do',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6366F1),
          brightness: Brightness.light,
        ),
        fontFamily: 'Roboto',
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6366F1),
          brightness: Brightness.dark,
        ),
      ),
      themeMode: ThemeMode.system,
      home: const TodoHomeScreen(),
    );
  }
}

class TodoHomeScreen extends StatefulWidget {
  const TodoHomeScreen({Key? key}) : super(key: key);

  @override
  State<TodoHomeScreen> createState() => _TodoHomeScreenState();
}

class _TodoHomeScreenState extends State<TodoHomeScreen> {
  late SharedPreferences _prefs;
  List<TodoItem> todos = [];
  String currentFilter = 'all';
  final TextEditingController _controller = TextEditingController();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    _prefs = await SharedPreferences.getInstance();
    await _loadTodos();
    setState(() {
      _isLoading = false;
    });
  }

  Future<void> _loadTodos() async {
    final String? todosJson = _prefs.getString('nexus_todos');
    if (todosJson != null) {
      try {
        final List<dynamic> decoded = jsonDecode(todosJson);
        setState(() {
          todos = decoded
              .map((item) => TodoItem.fromJson(item as Map<String, dynamic>))
              .toList();
        });
      } catch (e) {
        debugPrint('Error loading todos: $e');
      }
    }
  }

  Future<void> _saveTodos() async {
    try {
      await _prefs.setString(
        'nexus_todos',
        jsonEncode(todos.map((t) => t.toJson()).toList()),
      );
    } catch (e) {
      debugPrint('Error saving todos: $e');
      _showSnackBar('Failed to save tasks', isError: true);
    }
  }

  void _addTodo() {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      _showSnackBar('Please enter a task');
      return;
    }

    if (text.length > 200) {
      _showSnackBar('Task is too long (max 200 characters)');
      return;
    }

    setState(() {
      todos.insert(
        0,
        TodoItem(
          id: DateTime.now().millisecondsSinceEpoch,
          text: text,
          completed: false,
          priority: 'medium',
          createdAt: DateTime.now(),
        ),
      );
    });

    _controller.clear();
    _saveTodos();
    _showSnackBar('Task added successfully');
  }

  void _toggleTodo(int index) {
    setState(() {
      todos[index].completed = !todos[index].completed;
    });
    _saveTodos();
  }

  void _deleteTodo(int index) {
    final deletedTodo = todos[index];
    setState(() {
      todos.removeAt(index);
    });
    _saveTodos();
    _showSnackBar('Task deleted', action: () {
      setState(() {
        todos.insert(index, deletedTodo);
      });
      _saveTodos();
    });
  }

  void _clearCompleted() {
    final completedCount = todos.where((t) => t.completed).length;
    if (completedCount == 0) {
      _showSnackBar('No completed tasks to clear');
      return;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear Completed'),
        content: Text('Delete $completedCount completed task(s)?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                todos.removeWhere((t) => t.completed);
              });
              _saveTodos();
              Navigator.pop(context);
              _showSnackBar('Completed tasks cleared');
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  List<TodoItem> _getFilteredTodos() {
    switch (currentFilter) {
      case 'active':
        return todos.where((t) => !t.completed).toList();
      case 'completed':
        return todos.where((t) => t.completed).toList();
      default:
        return todos;
    }
  }

  void _showSnackBar(String message, {VoidCallback? action, bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError
            ? Theme.of(context).colorScheme.error
            : Theme.of(context).colorScheme.primary,
        action: action != null
            ? SnackBarAction(
                label: 'Undo',
                onPressed: action,
              )
            : null,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 16),
              const Text('Loading your tasks...'),
            ],
          ),
        ),
      );
    }

    final filteredTodos = _getFilteredTodos();
    final totalTasks = todos.length;
    final completedTasks = todos.where((t) => t.completed).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('📝 Nexus To-Do'),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            onPressed: _clearCompleted,
            tooltip: 'Clear completed',
          ),
        ],
      ),
      body: Column(
        children: [
          // Input section
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        decoration: InputDecoration(
                          hintText: 'Add a new task...',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          prefixIcon: const Icon(Icons.add_circle_outline),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                        onSubmitted: (_) => _addTodo(),
                      ),
                    ),
                    const SizedBox(width: 8),
                    FloatingActionButton(
                      onPressed: _addTodo,
                      child: const Icon(Icons.add),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Filter chips
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: ['all', 'active', 'completed'].map((filter) {
                  final isActive = currentFilter == filter;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: FilterChip(
                      label: Text(
                        filter.toUpperCase(),
                        style: TextStyle(
                          fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                      selected: isActive,
                      onSelected: (_) {
                        setState(() {
                          currentFilter = filter;
                        });
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          // Statistics
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _StatCard(
                  label: 'Total',
                  value: totalTasks.toString(),
                  color: Theme.of(context).colorScheme.primary,
                ),
                _StatCard(
                  label: 'Completed',
                  value: completedTasks.toString(),
                  color: Theme.of(context).colorScheme.secondary,
                ),
                _StatCard(
                  label: 'Active',
                  value: (totalTasks - completedTasks).toString(),
                  color: Theme.of(context).colorScheme.tertiary,
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          // Todo list
          Expanded(
            child: filteredTodos.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          currentFilter == 'completed'
                              ? '✅ No completed tasks yet'
                              : currentFilter == 'active'
                              ? '🎉 No active tasks. Great job!'
                              : '📭 No tasks yet. Add one to get started!',
                          style: Theme.of(context).textTheme.bodyLarge,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton.icon(
                          onPressed: () {
                            _controller.clear();
                            FocusScope.of(context).requestFocus(FocusNode());
                          },
                          icon: const Icon(Icons.add),
                          label: const Text('Add Task'),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    itemCount: filteredTodos.length,
                    itemBuilder: (context, index) {
                      final todo = filteredTodos[index];
                      final originalIndex = todos.indexOf(todo);

                      return TodoItemCard(
                        todo: todo,
                        onToggle: () => _toggleTodo(originalIndex),
                        onDelete: () => _deleteTodo(originalIndex),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatCard({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: color.withOpacity(0.1),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

class TodoItemCard extends StatelessWidget {
  final TodoItem todo;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  const TodoItemCard({
    required this.todo,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      child: ListTile(
        leading: Checkbox(
          value: todo.completed,
          onChanged: (_) => onToggle(),
        ),
        title: Text(
          todo.text,
          style: TextStyle(
            decoration: todo.completed ? TextDecoration.lineThrough : null,
            color: todo.completed ? Colors.grey : Colors.black87,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          _formatDate(todo.createdAt),
          style: Theme.of(context).textTheme.bodySmall,
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _PriorityBadge(priority: todo.priority),
            const SizedBox(width: 8),
            IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.red),
              onPressed: onDelete,
              tooltip: 'Delete task',
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      if (difference.inHours == 0) {
        return '${difference.inMinutes} min ago';
      }
      return '${difference.inHours} hours ago';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return '${date.month}/${date.day}';
    }
  }
}

class _PriorityBadge extends StatelessWidget {
  final String priority;

  const _PriorityBadge({required this.priority});

  @override
  Widget build(BuildContext context) {
    Color color;
    String label;

    switch (priority) {
      case 'high':
        color = Colors.red;
        label = 'H';
        break;
      case 'low':
        color = Colors.green;
        label = 'L';
        break;
      default:
        color = Colors.orange;
        label = 'M';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }
}

class TodoItem {
  final int id;
  final String text;
  bool completed;
  final String priority;
  final DateTime createdAt;

  TodoItem({
    required this.id,
    required this.text,
    required this.completed,
    required this.priority,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'text': text,
    'completed': completed,
    'priority': priority,
    'createdAt': createdAt.toIso8601String(),
  };

  factory TodoItem.fromJson(Map<String, dynamic> json) => TodoItem(
    id: json['id'] as int,
    text: json['text'] as String,
    completed: json['completed'] as bool? ?? false,
    priority: json['priority'] as String? ?? 'medium',
    createdAt: DateTime.parse(json['createdAt'] as String? ?? DateTime.now().toIso8601String()),
  );
}
