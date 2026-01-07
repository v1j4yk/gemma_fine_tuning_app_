# Keep MediaPipe classes required for flutter_gemma
-keep class com.google.mediapipe.** { *; }
-dontwarn com.google.mediapipe.**

# Keep protobuf classes
-keep class com.google.protobuf.** { *; }
-dontwarn com.google.protobuf.**

# RAG functionality
-keep class com.google.ai.edge.localagents.** { *; }
-dontwarn com.google.ai.edge.localagents.**

# TensorFlow Lite
-keep class org.tensorflow.** { *; }
-dontwarn org.tensorflow.**
