import 'package:flutter/material.dart';
import 'package.ar_flutter_plugin_updated/ar_flutter_plugin.dart';
import 'package.ar_flutter_plugin_updated/datatypes/node_types.dart';
import 'package.ar_flutter_plugin_updated/managers/ar_anchor_manager.dart';
import 'package.ar_flutter_plugin_updated/managers/ar_location_manager.dart';
import 'package.ar_flutter_plugin_updated/managers/ar_object_manager.dart';
import 'package.ar_flutter_plugin_updated/managers/ar_session_manager.dart';
import 'package.ar_flutter_plugin_updated/models/ar_node.dart';
import 'package:vector_math/vector_math_64.dart' as vector;

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  MyHomePage({Key? key}) : super(key: key);

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late ARSessionManager arSessionManager;
  late ARObjectManager arObjectManager;

  // The new plugin uses a different approach to adding nodes.
  // We'll add a simple cube for now.
  ARNode? node;

  @override
  void dispose() {
    arSessionManager.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ARView(
        onARViewCreated: onARViewCreated,
      ),
    );
  }

  void onARViewCreated(
      ARSessionManager arSessionManager,
      ARObjectManager arObjectManager,
      ARAnchorManager arAnchorManager,
      ARLocationManager arLocationManager) {
    this.arSessionManager = arSessionManager;
    this.arObjectManager = arObjectManager;

    this.arSessionManager.onInitialize(
          showFeaturePoints: false,
          showPlanes: true,
          customPlaneTexturePath: "assets/triangle.png",
          showWorldOrigin: true,
          handleTaps: false,
        );
    this.arObjectManager.onInitialize();

    _addCube();
  }

  Future<void> _addCube() async {
    // The new plugin doesn't support .sfb files.
    // You'll need to convert your "Toon.sfb" model to .glb or .gltf format.
    // For now, we'll add a simple cube as a placeholder.
    if (this.node != null) {
      this.arObjectManager.removeNode(this.node!);
    }
    var newNode = ARNode(
        type: NodeType.localGLTF2,
        uri: "assets/Chicken_01/Chicken_01.gltf",
        scale: vector.Vector3(0.2, 0.2, 0.2),
        position: vector.Vector3(0.0, 0.0, 0.0),
        rotation: vector.Vector4(1.0, 0.0, 0.0, 0.0));
    bool? didAddNode = await this.arObjectManager.addNode(newNode);
    this.node = (didAddNode!) ? newNode : null;
  }
}
