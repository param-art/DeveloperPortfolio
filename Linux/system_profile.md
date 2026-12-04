# Workstation System Profile & Binary Number Analysis

**Course Outcome:** CO1 — Demonstrate proficiency with Linux system commands, hardware specification discovery, and binary arithmetic.  
**Audited By:** param-art  
**Date:** 2026-12-04

---

## 1. Hardware & Operating System Specifications

The following system specifications were captured using Linux terminal diagnostics (`lscpu`, `free -h`, `lsblk`, `uname -a`).

| Component | Specification |
| :--- | :--- |
| **CPU Model Name** | 12th Gen Intel(R) Core(TM) i5-12450H |
| **Number of CPU Cores** | 4 Cores |
| **Total System RAM** | 2.9Gi |
| **Available RAM** | 1.0Gi |
| **Primary Storage Size & Type** | 20G (Solid State Drive / NVMe) |
| **Operating System & Kernel** | Linux 6.19.14+kali-amd64 |

---

## 2. Binary Number Representation

### Manual Conversion 1: Decimal 75 to Binary (Base 10 to Base 2)

Using the **repeated division-by-2 algorithm**, we divide the quotient by 2 until it reaches 0 and record each remainder. The final binary string is read from bottom (**Most Significant Bit - MSB**) to top (**Least Significant Bit - LSB**):

-  \div 2 = 37$ with remainder **1** (LSB)
-  \div 2 = 18$ with remainder **1**
-  \div 2 = 9$ with remainder **0**
-  \div 2 = 4$ with remainder **1**
-  \div 2 = 2$ with remainder **0**
-  \div 2 = 1$ with remainder **0**
-  \div 2 = 0$ with remainder **1** (MSB)

Reading the remainders from bottom to top:  
2105\mathbf{75_{10} = 1001011_2}2105

---

### Manual Conversion 2: Binary 110101 to Decimal (Base 2 to Base 10)

Using the **Positional Weight Method**, we multiply each bit by its corresponding power of 2 (^n$, indexed from right to left starting at 0) and sum the values:

2105\begin{aligned}
110101_2 &= (1 \times 2^5) + (1 \times 2^4) + (0 \times 2^3) + (1 \times 2^2) + (0 \times 2^1) + (1 \times 2^0) \
&= (1 \times 32) + (1 \times 16) + (0 \times 8) + (1 \times 4) + (0 \times 2) + (1 \times 1) \
&= 32 + 16 + 0 + 4 + 0 + 1 \
&= \mathbf{53_{10}}
\end{aligned}2105

2105\mathbf{110101_2 = 53_{10}}2105

---

### Why Modern Computers Use Binary Internally
Computers use binary internally because digital microprocessors are built from billions of microscopic transistors that can reliably represent and switch between only two physical electrical voltage states (HIGH for logic `1` and LOW for logic `0`), which provides near-total noise immunity and simplifies algebraic logic circuit design.
