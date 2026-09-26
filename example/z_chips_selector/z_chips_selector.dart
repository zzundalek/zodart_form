import 'package:flutter/material.dart';
import 'package:zodart/zodart.dart';
import 'package:zodart_form/zodart_form.dart';

typedef Tag = ({String label, Color color, String id});

final tags = <Tag>{
  (label: 'Label1', color: Colors.blue, id: 'label_1'),
  (label: 'Label2', color: Colors.green, id: 'label_2'),
  (label: 'Label3', color: Colors.red, id: 'label_3'),
  (label: 'Label4', color: Colors.lightBlue, id: 'label_4'),
};

enum TagProps { tag }

final schema = ZObject.withMapper({
  'tag': ZArray(ZString()).min(2),
}, fromJson: (val) => (tag: val['tag']));

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ZodArt Form Demo',
      home: Scaffold(
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(25),
              child: ZRootForm(
                zObject: schema,
                builder: (context, controller) => Column(
                  children: [
                    ZChipsSelector(
                      TagProps.tag,
                      chipEntries: tags,
                      getId: (entry) => entry.id,
                      getLabel: (entry) => entry.label,
                      // initialSelection: {tags.first.id},
                      // hideValidationErrors: true,
                      chipBuilder: (context, entry, onDeleted) => InputChip(
                        key: Key(entry.id),
                        label: Text(entry.label),
                        backgroundColor: entry.color,
                        onDeleted: onDeleted,
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        final res = controller.submitForm();

                        print(res.rawIssues);
                        print(res.value);
                      },
                      child: const Text('Submit'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
