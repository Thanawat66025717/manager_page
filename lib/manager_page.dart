import 'package:flutter/material.dart';

class ManagerPage extends StatefulWidget {
  const ManagerPage({super.key});

  @override
  State<ManagerPage> createState() => _ManagerPageState();
}

class _ManagerPageState extends State<ManagerPage> {
  static const List<String> columnNames = [
    'เลขรถ',
    'สายเดินรถ',
    'สายรถวันเสาร์',
    'สายรถวันอาทิตย์',
    'รถที่วิ่งได้',
  ];

  final List<String> dropdownOptions = ["s1", "s2", "s3"];

  final List<TextEditingController> controllersCol0 = List.generate(
    31,
    (_) => TextEditingController(),
  );

  final List<List<String?>> dropdownValues = List.generate(
    31,
    (_) => List.generate(4, (_) => null),
  );

  final List<bool> row0CheckboxesCols1to3 = List.generate(3, (_) => false);

  final List<bool> checkboxesCol4 = List.generate(31, (_) => false);

  @override
  void initState() {
    super.initState();
    for (int i = 1; i <= 30; i++) {
      controllersCol0[i].text = i.toString().padLeft(2, '0');
    }
  }

  Widget buildDropdown(int row, int col) {
    return DropdownButtonFormField<String>(
      value: dropdownValues[row][col + 1],
      isExpanded: true,
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.black26),
        ),
        filled: true,
        fillColor: row0CheckboxesCols1to3[col]
            ? Colors.white
            : Colors.grey.shade200,
      ),
      items: dropdownOptions
          .map((v) => DropdownMenuItem(value: v, child: Text(v)))
          .toList(),
      onChanged: row0CheckboxesCols1to3[col]
          ? (val) {
              setState(() {
                dropdownValues[row][col + 1] = val;
              });
            }
          : null,
      disabledHint: const Text(
        "เลือกไม่ได้",
        style: TextStyle(color: Colors.grey),
      ),
    );
  }

  Widget buildCheckboxWithText(
    bool value,
    Function(bool?) onChanged,
    String text,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Checkbox(
          value: value,
          onChanged: onChanged,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          activeColor: Colors.purple,
        ),
        const SizedBox(width: 4),
        Text(text, style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('จัดการการเดินรถ'),
        backgroundColor: Colors.purple,
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SingleChildScrollView(
          child: Container(
            margin: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade400,
                  blurRadius: 8,
                  offset: const Offset(2, 2),
                ),
              ],
            ),
            child: Table(
              border: TableBorder.symmetric(
                inside: const BorderSide(color: Colors.black12),
                outside: const BorderSide(color: Colors.black26),
              ),
              defaultVerticalAlignment: TableCellVerticalAlignment.middle,
              columnWidths: const {
                0: FixedColumnWidth(100),
                1: FixedColumnWidth(150),
                2: FixedColumnWidth(150),
                3: FixedColumnWidth(150),
                4: FixedColumnWidth(120),
              },
              children: [
                // Header
                TableRow(
                  decoration: BoxDecoration(color: Colors.purple.shade100),
                  children: columnNames
                      .map(
                        (name) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Text(
                            name,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
                // Row 0: Checkbox column 1-3 + column 4 "ทั้งหมด"
                TableRow(
                  children: [
                    const SizedBox(),
                    for (int c = 0; c < 3; c++)
                      buildCheckboxWithText(row0CheckboxesCols1to3[c], (val) {
                        setState(() {
                          row0CheckboxesCols1to3[c] = val!;
                        });
                      }, "เพื่อสายรถ"),
                    buildCheckboxWithText(checkboxesCol4[0], (val) {
                      setState(() {
                        checkboxesCol4[0] = val!;
                        for (int i = 1; i < checkboxesCol4.length; i++) {
                          checkboxesCol4[i] = val;
                        }
                      });
                    }, "ทั้งหมด"),
                  ],
                ),
                // Row 1–30
                for (int r = 1; r <= 30; r++)
                  TableRow(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: TextField(
                          controller: controllersCol0[r],
                          textAlign: TextAlign.center,
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 8,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: const BorderSide(
                                color: Colors.black26,
                              ),
                            ),
                            filled: true,
                            fillColor: Colors.white,
                          ),
                          readOnly: true,
                        ),
                      ),
                      for (int c = 0; c < 3; c++)
                        Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: buildDropdown(r, c),
                        ),
                      Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: SizedBox(
                          width: 30,
                          height: 30,
                          child: Checkbox(
                            value: checkboxesCol4[r],
                            onChanged: (val) {
                              setState(() {
                                checkboxesCol4[r] = val!;
                                checkboxesCol4[0] = checkboxesCol4
                                    .sublist(1)
                                    .every((e) => e);
                              });
                            },
                          ),
                        ),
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
