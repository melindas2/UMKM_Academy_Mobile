import 'package:flutter/material.dart';

class AccordionItem {
  final String title;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;

  AccordionItem({required this.title, this.leading, this.trailing, this.onTap});
}

class AccordionWidget extends StatefulWidget {
  final String title;
  final List<AccordionItem> children;

  const AccordionWidget({
    super.key,
    required this.title,
    required this.children,
  });

  @override
  State<AccordionWidget> createState() => _AccordionWidgetState();
}

class _AccordionWidgetState extends State<AccordionWidget> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // HEADER
        ListTile(
          contentPadding: EdgeInsets.only(left: 0, right: 0, top: 8, bottom: 8),
          title: Text(
            widget.title,
            style: TextStyle(
              fontWeight: FontWeight.normal,
              color: Colors.black,
              fontSize: 18,
            ),
          ),
          trailing: Icon(
            isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
          ),
          onTap: () {
            setState(() {
              isExpanded = !isExpanded;
            });
          },
          shape: Border(
            bottom: BorderSide(
              color: Color(0xFFD0D0D0),
              width: 1,
            ), // Only bottom border
          ),
        ),

        // CHILDREN
        if (isExpanded)
          Column(
            children: widget.children.map((item) {
              return ListTile(
                contentPadding: EdgeInsets.only(
                  left: 0,
                  right: 0,
                  top: 5,
                  bottom: 5,
                ),
                leading: item.leading, // if null, nothing shows
                title: Text(
                  item.title,
                  style: TextStyle(fontWeight: FontWeight.w400),
                ),
                trailing: item.trailing, // if null, nothing shows
                onTap: item.onTap,
              );
            }).toList(),
          ),
      ],
    );
  }
}

/* class AccordionWidget extends StatelessWidget {
  final String title;
  final List<Map<String, dynamic>> children;

  const AccordionWidget({
    super.key,
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      title: Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      children: children.map((item) => ListTile(
        leading: Icon(
            item["isCompleted"] == true
                ? Icons.check_circle
                : item["type"] == "video"
                    ? Icons.play_circle_outline
                    : item["type"] == "pdf"
                        ? Icons.picture_as_pdf
                        : Icons.insert_drive_file,
          ),
        title: Text(item["name"]),
      )).toList(),
    );
  }
} */
