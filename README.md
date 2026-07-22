# Machine Learning-Driven Beamforming for 5G Networks and Beyond

**Revolutionizing Wireless Communication using Machine Learning-Driven Beamforming for 5G Networks and Beyond**

MS Thesis · Department of Computer Science · The Islamia University of Bahawalpur, Pakistan

- **Author:** Muhammad Akhtar Khan
- **Supervisor:** Dr. Qaisar Shaheen — Assistant Professor, Department of Computer Science

---

## Overview

Traditional beamforming techniques struggle to keep up with the density, mobility, and complexity of modern mmWave 5G/B5G networks. This project investigates whether machine learning can replace or augment conventional beam selection in a multi-user Massive MIMO (MU-MIMO) system operating in the mmWave band (28/39 GHz).

Six classifiers were designed, trained, and benchmarked against each other on the same beam-selection task:

| Model | Type |
|---|---|
| Classification Tree (CT) | Classical supervised learning |
| Logistic Regression (LR) | Classical supervised learning |
| Proximal Policy Optimization (PPO-RLN) | Deep reinforcement learning |
| Soft Actor-Critic (SAC-RLN) | Deep reinforcement learning |
| Dense Network | Deep learning |
| Residual Network (ResNet) | Deep learning |

## System Model

![Classification Model](images/Classification%20Model.jpeg)

The proposed system considers a single base station (gNB) with a large uniform planar array serving multiple single-antenna user equipments (UEs) in a dense urban mmWave environment, using a hybrid beamforming architecture with a limited number of RF chains. The channel model accounts for path loss, log-normal shadowing, clustered multipath, dynamic blockage, Doppler effects from user mobility, and imperfect CSI feedback.

### Classification Tree Structure

![Hierarchical Decision Tree](images/hierarchical_decision_tree.jpeg)

## Dataset

- **Size:** 10,000 observations
- **Input features:** 24 total
  - 5 features — user x-coordinate history
  - 5 features — user y-coordinate history
  - 8 features — Channel State Information (CSI) across 8 paths
  - 5 features — beam allocation history
  - 1 feature — Signal-to-Interference-plus-Noise Ratio (SINR)
- **Target label:** Optimal Beam Index (OBI), one of 8 classes (0–7)
- **Source:** Publicly available on Kaggle for reproducibility

## Results

Each model was trained in MATLAB and evaluated on held-out test data using accuracy, precision, recall, specificity, and F1 score.

![Table of Efficiencies](images/Table%20of%20Efficiencies.jpeg)

| Model | Accuracy (%) | Precision (%) | Recall (%) | Specificity (%) | F1 Score (%) |
|---|---|---|---|---|---|
| **Classification Tree** | **85.44** | 84.20 | 85.39 | 97.62 | 85.37 |
| ResNet | 77.96 | 77.98 | 77.96 | 96.12 | 77.95 |
| Dense Network | 76.10 | 75.20 | 75.94 | 95.73 | 76.02 |
| Logistic Regression | 56.92 | 55.05 | 56.98 | 90.21 | 56.72 |
| PPO-RLN | 47.90 | 46.94 | 47.90 | 86.75 | 47.46 |
| SAC-RLN | 12.20 | 13.69 | 12.20 | 52.94 | 11.06 |

The Classification Tree came out on top on every metric, with the two deep networks (Dense, ResNet) placing next despite their added complexity, and the two RL-based classifiers (PPO, SAC) trailing well behind.

### Evaluation Graph

![Evaluation Graph](images/Eveluation%20graph.jpeg)

### Confusion Matrices

![Confusion Matrix 1](images/Confusion%20Matrix%201.jpeg)

![Confusion Matrix 2](images/Confisuon%20Matrix%202.jpeg)

![Confusion Matrix 3](images/Confusion%20Matrix%203.jpeg)

![Confusion Matrix 4](images/Confusion%20Matrix%204.jpeg)

## Key Findings

- Simpler, interpretable models (Classification Tree, Logistic Regression) outperformed both deep learning and reinforcement-learning approaches on this dataset and task.
- PPO and SAC, despite far longer training times, failed to converge to stable, discriminative decision boundaries across the 8 beam classes.
- Deeper architectures (Dense Network, ResNet) offered moderate accuracy gains over Logistic Regression but did not surpass the Classification Tree.
- The results argue for prioritizing interpretability and training efficiency in real-time beamforming systems.

## Future Directions

- Hybrid models combining tree-based interpretability with deep learning flexibility
- Improved RL training strategies (transfer learning, reward shaping, curriculum learning) to stabilize PPO/SAC convergence
- Larger, more diverse datasets and testing under varied noise/blockage conditions
- Exploring graph neural networks and transformer-based architectures for beam classification

## Tech Stack

- **MATLAB** — model implementation, training, and evaluation
- **Dataset:** Kaggle (mmWave beamforming classification dataset)

---

*This repository accompanies the MS thesis submitted to the Department of Computer Science, The Islamia University of Bahawalpur, 2026.*
