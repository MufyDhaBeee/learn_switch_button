///Example 1:
// import 'package:flutter/material.dart';
//
// /// Flutter code sample for [Switch].
//
// void main() => runApp(const SwitchApp());
//
// class SwitchApp extends StatelessWidget {
//   const SwitchApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(title: const Text('Switch Sample')),
//         body: const Center(child: SwitchExample()),
//       ),
//     );
//   }
// }
//
// class SwitchExample extends StatefulWidget {
//   const SwitchExample({super.key});
//
//   @override
//   State<SwitchExample> createState() => _SwitchExampleState();
// }
//
// class _SwitchExampleState extends State<SwitchExample> {
//   bool light = true;
//
//   @override
//   Widget build(BuildContext context) {
//     return Switch(
//       // This bool value toggles the switch.
//       value: light,
//       activeThumbColor: Colors.red,
//       onChanged: (bool value) {
//         // This is called when the user toggles the switch.
//         setState(() {
//           light = value;
//         });
//       },
//     );
//   }
// }
///Example 2:
// import 'package:flutter/material.dart';
//
// /// Flutter code sample for [Switch].
//
// void main() => runApp(const SwitchApp());
//
// class SwitchApp extends StatelessWidget {
//   const SwitchApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(title: const Text('Switch Sample')),
//         body: const Center(child: SwitchExample()),
//       ),
//     );
//   }
// }
//
// class SwitchExample extends StatefulWidget {
//   const SwitchExample({super.key});
//
//   @override
//   State<SwitchExample> createState() => _SwitchExampleState();
// }
//
// class _SwitchExampleState extends State<SwitchExample> {
//   bool light = true;
//
//   @override
//   Widget build(BuildContext context) {
//     // This object sets amber as the track color when the switch is selected.
//     // Otherwise, it resolves to null and defers to values from the theme data.
//     const WidgetStateProperty<Color?> trackColor =
//     WidgetStateProperty<Color?>.fromMap(<WidgetStatesConstraint, Color>{
//       WidgetState.selected: Colors.amber,
//     });
//     // This object sets the track color based on two WidgetState attributes.
//     // If neither state applies, it resolves to null.
//     final WidgetStateProperty<Color?> overlayColor =
//     WidgetStateProperty<Color?>.fromMap(<WidgetState, Color>{
//       WidgetState.selected: Colors.amber.withValues(alpha: 0.54),
//       WidgetState.disabled: Colors.grey.shade400,
//     });
//
//     return Switch(
//       // This bool value toggles the switch.
//       value: light,
//       overlayColor: overlayColor,
//       trackColor: trackColor,
//       thumbColor: const WidgetStatePropertyAll<Color>(Colors.black),
//       onChanged: (bool value) {
//         // This is called when the user toggles the switch.
//         setState(() {
//           light = value;
//         });
//       },
//     );
//   }
// }
///Example 3:
// import 'package:flutter/material.dart';
//
// /// Flutter code sample for [Switch].
//
// void main() => runApp(const SwitchApp());
//
// class SwitchApp extends StatelessWidget {
//   const SwitchApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(title: const Text('Switch Sample')),
//         body: const Center(child: SwitchExample()),
//       ),
//     );
//   }
// }
//
// class SwitchExample extends StatefulWidget {
//   const SwitchExample({super.key});
//
//   @override
//   State<SwitchExample> createState() => _SwitchExampleState();
// }
//
// class _SwitchExampleState extends State<SwitchExample> {
//   bool light0 = true;
//   bool light1 = true;
//
//   static const WidgetStateProperty<Icon> thumbIcon =
//   WidgetStateProperty<Icon>.fromMap(<WidgetStatesConstraint, Icon>{
//     WidgetState.selected: Icon(Icons.check),
//     WidgetState.any: Icon(Icons.close),
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: <Widget>[
//         Switch(
//           value: light0,
//           onChanged: (bool value) {
//             setState(() {
//               light0 = value;
//             });
//           },
//         ),
//         Switch(
//           thumbIcon: thumbIcon,
//           value: light1,
//           onChanged: (bool value) {
//             setState(() {
//               light1 = value;
//             });
//           },
//         ),
//       ],
//     );
//   }
// }
///Example 4:

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// Flutter code sample for [Switch].

void main() => runApp(const SwitchApp());

class SwitchApp extends StatelessWidget {
  const SwitchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        // Use the ambient CupertinoThemeData to style all widgets which would
        // otherwise use iOS defaults.
        cupertinoOverrideTheme: const CupertinoThemeData(applyThemeToAll: true),
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('Switch Sample')),
        body: const Center(child: SwitchExample()),
      ),
    );
  }
}

class SwitchExample extends StatefulWidget {
  const SwitchExample({super.key});

  @override
  State<SwitchExample> createState() => _SwitchExampleState();
}

class _SwitchExampleState extends State<SwitchExample> {
  bool light = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Switch.adaptive(
          value: light,
          onChanged: (bool value) {
            setState(() {
              light = value;
            });
          },
        ),
        Switch.adaptive(
          // Don't use the ambient CupertinoThemeData to style this switch.
          applyCupertinoTheme: false,
          value: light,
          onChanged: (bool value) {
            setState(() {
              light = value;
            });
          },
        ),
      ],
    );
  }
}