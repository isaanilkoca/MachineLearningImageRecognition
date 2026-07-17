# MachineLearningImageRecognition - iOS (UIKit)

An iOS application built with **Swift** and **UIKit** that integrates machine learning to detect and classify dominant objects in images. By leveraging Apple's **CoreML** and **Vision** frameworks alongside a pre-trained neural network model, the app processes images to provide instant object recognition with probability scores.

## 🚀 Features & Implementation Details

*   **UI Framework:** Developed using **UIKit** with **Storyboard** for user interface layout.
*   **CoreML Integration:** Integrated the **MobileNetV2** model (a 24.7 MB Neural Network Classifier) capable of detecting 1001 distinct categories such as animals, food, vehicles, and everyday objects.
*   **Vision Framework Pipelines:** Utilized Apple's **Vision Framework** (`VNCoreMLModel` and `VNCoreMLRequest`) to handle complex image analysis pipelines, image resizing, and orientation corrections automatically.
*   **Asynchronous Image Processing:** Handled heavy image processing and classification tasks off the main thread, updating the classification label UI dynamically upon completion.
*   **Image Input Management:** Implemented user-driven image sourcing (via gallery selection) to pass into the CoreML prediction engine.

## 🛠️ Tech Stack & Concepts Covered

*   Language: **Swift**
*   Framework: **UIKit (Storyboard)**
*   Machine Learning: **CoreML**
*   Image Processing: **Vision Framework**
*   ML Model: **MobileNetV2** (Neural Network Classifier)
*   Architecture: **MVC (Model-View-Controller)**
