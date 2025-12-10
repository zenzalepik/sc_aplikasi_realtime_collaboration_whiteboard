import 'package:flutter/material.dart';

/// Toolbar widget with all drawing controls
class DrawingToolbar extends StatelessWidget {
  final Color currentColor;
  final double currentStrokeWidth;
  final bool isEraser;
  final ValueChanged<Color> onColorChanged;
  final ValueChanged<double> onStrokeWidthChanged;
  final VoidCallback onUndo;
  final VoidCallback onRedo;
  final VoidCallback onClear;
  final ValueChanged<bool> onEraserToggle;

  const DrawingToolbar({
    super.key,
    required this.currentColor,
    required this.currentStrokeWidth,
    required this.isEraser,
    required this.onColorChanged,
    required this.onStrokeWidthChanged,
    required this.onUndo,
    required this.onRedo,
    required this.onClear,
    required this.onEraserToggle,
  });

  static const List<Color> _availableColors = [
    Colors.black,
    Colors.red,
    Colors.blue,
    Colors.green,
    Colors.yellow,
    Colors.orange,
    Colors.purple,
    Colors.pink,
    Colors.teal,
    Colors.brown,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Wrap(
        spacing: 12,
        runSpacing: 8,
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          // Pen/Eraser toggle
          SegmentedButton<bool>(
            segments: const [
              ButtonSegment(
                value: false,
                label: Text('Pen'),
                icon: Icon(Icons.edit),
              ),
              ButtonSegment(
                value: true,
                label: Text('Eraser'),
                icon: Icon(Icons.auto_fix_high),
              ),
            ],
            selected: {isEraser},
            onSelectionChanged: (Set<bool> selected) {
              onEraserToggle(selected.first);
            },
          ),

          const VerticalDivider(width: 1),

          // Color picker
          if (!isEraser) ...[
            const Text('Color:'),
            ...List.generate(_availableColors.length, (index) {
              final color = _availableColors[index];
              final isSelected = currentColor == color;

              return GestureDetector(
                onTap: () => onColorChanged(color),
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected ? Colors.purple : Colors.grey.shade300,
                      width: isSelected ? 3 : 1,
                    ),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: color.withOpacity(0.5),
                              blurRadius: 8,
                              spreadRadius: 2,
                            ),
                          ]
                        : null,
                  ),
                  child: isSelected
                      ? const Icon(Icons.check, color: Colors.white, size: 18)
                      : null,
                ),
              );
            }),
          ],

          const VerticalDivider(width: 1),

          // Stroke width
          const Text('Width:'),
          SizedBox(
            width: 150,
            child: Row(
              children: [
                Expanded(
                  child: Slider(
                    value: currentStrokeWidth,
                    min: 1,
                    max: 20,
                    divisions: 19,
                    label: currentStrokeWidth.round().toString(),
                    onChanged: onStrokeWidthChanged,
                    activeColor: Colors.purple.shade600,
                  ),
                ),
                Container(
                  width: 30,
                  alignment: Alignment.center,
                  child: Text(
                    '${currentStrokeWidth.round()}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),

          const VerticalDivider(width: 1),

          // Undo/Redo
          IconButton(
            onPressed: onUndo,
            icon: const Icon(Icons.undo),
            tooltip: 'Undo',
            style: IconButton.styleFrom(backgroundColor: Colors.grey.shade100),
          ),
          IconButton(
            onPressed: onRedo,
            icon: const Icon(Icons.redo),
            tooltip: 'Redo',
            style: IconButton.styleFrom(backgroundColor: Colors.grey.shade100),
          ),

          const VerticalDivider(width: 1),

          // Clear
          IconButton(
            onPressed: onClear,
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Clear All',
            style: IconButton.styleFrom(
              backgroundColor: Colors.red.shade50,
              foregroundColor: Colors.red,
            ),
          ),
        ],
      ),
    );
  }
}
