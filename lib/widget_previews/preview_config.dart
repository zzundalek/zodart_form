import 'package:flutter/material.dart';
import 'package:zodart/zodart.dart';

import '../zodart_form.dart';

Widget getWrapperForField<T extends Object>(Widget child, ZObject<T> zObject) {
  return MaterialApp(
    home: Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ZRootForm(
          zObject: zObject,
          builder: (context, controller) {
            return Center(
              child: Column(
                spacing: 20,
                children: [
                  child,
                  ElevatedButton(onPressed: controller.submitForm, child: const Text('Submit')),
                ],
              ),
            );
          },
        ),
      ),
    ),
  );
}
