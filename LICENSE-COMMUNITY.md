# Brain Matter Community Binary License & EULA

Copyright (c) 2026 Brain Matter (`dalalvivang`). All Rights Reserved.

This Brain Matter Community Binary License Agreement ("Agreement") governs your download, installation, and use of compiled **Brain Matter (`bm`) Community Edition** executable binaries and accompanying documentation ("Software") made available by the copyright holder ("Licensor").

By downloading, installing, or running the Software, you agree to the terms of this Agreement.

---

## 1. Grant of Free Community License

Subject to your compliance with this Agreement, Licensor grants you (an individual or organization) a free, worldwide, non-exclusive, non-transferable, non-sublicensable license to:

1. Download and verify official prebuilt Community Edition binaries of Brain Matter (`bm`);
2. Install and run those binaries locally on hardware you own or control for personal, evaluation, research, or internal business use; and
3. Copy and use the accompanying public documentation and MCP client configuration examples (`README.md`, `SECURITY.md`, `CHANGELOG.md`, `docs/THREAT_MODEL.md`, `examples/mcp/`).

---

## 2. Proprietary Software & Reservation of Rights

Brain Matter (`bm`) is **proprietary software**. All right, title, copyright, and intellectual property interests in and to the Software—including its source code, architecture, algorithms, binaries, trade secrets, documentation, and trademarks—are and remain exclusively owned by Licensor.

No license, express or implied, is granted to obtain, inspect, modify, or distribute source code for Brain Matter (`bm`) under this Agreement.

---

## 3. Restrictions

Unless expressly authorized in a separate written agreement signed by Licensor, you may **not**:

1. Modify, adapt, translate, reverse-engineer, decompile, or disassemble the Software binaries, except solely to the limited extent expressly permitted by mandatory applicable law despite this limitation;
2. Redistribute modified binaries, resell the Software, or repackage Brain Matter (`bm`) as a standalone commercial product, managed/hosted service, or competing product; or
3. Remove, obscure, or alter any copyright notice, license text, or release checksum (`SHA256SUMS.txt`) included with the Software.

### Independent Offline & Zero-Egress Verification Carveout

Inspecting binary import tables (`dumpbin`, `ldd`, `otool`, `nm`), inspecting observable OS socket/network behavior, running in airplane mode, checking readable string tables, or verifying `SHA256SUMS.txt` digests purely to validate zero-egress security properties is expressly permitted and encouraged.

---

## 4. Zero-Telemetry Notice

Community Edition binaries are engineered to execute 100% locally over local I/O / MCP `stdio` with zero outbound telemetry, zero phone-home checks, and zero data collection by Licensor.

---

## 5. Disclaimer of Warranty ("AS IS")

TO THE MAXIMUM EXTENT PERMITTED BY APPLICABLE LAW, THE SOFTWARE IS PROVIDED **"AS IS"** AND **"AS AVAILABLE"**, WITH ALL FAULTS AND WITHOUT WARRANTY OF ANY KIND, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING WITHOUT LIMITATION ANY IMPLIED WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE, ACCURACY, QUIET ENJOYMENT, OR NON-INFRINGEMENT.

---

## 6. Limitation of Liability

TO THE MAXIMUM EXTENT PERMITTED BY APPLICABLE LAW:

1. IN NO EVENT SHALL LICENSOR BE LIABLE FOR ANY INDIRECT, INCIDENTAL, SPECIAL, CONSEQUENTIAL, EXEMPLARY, OR PUNITIVE DAMAGES, OR FOR ANY LOSS OF DATA, PROFITS, REVENUE, OR BUSINESS INTERRUPTION ARISING OUT OF OR IN CONNECTION WITH THE SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGES.
2. LICENSOR'S TOTAL CUMULATIVE LIABILITY FOR ALL CLAIMS ARISING OUT OF OR RELATING TO THIS AGREEMENT OR THE SOFTWARE SHALL NOT EXCEED THE TOTAL LICENSE FEES ACTUALLY PAID BY YOU TO LICENSOR FOR THE SOFTWARE (**$0.00 USD** FOR FREE COMMUNITY EDITION BINARIES).

---

## 7. Termination & Inquiries

This license terminates automatically if you materially breach its restrictions. Upon termination, you must cease using and destroy all copies of the Software binaries in your possession.

For commercial redistribution licensing, enterprise deployments, or security inquiries, see `SECURITY.md` or contact the maintainer via `https://github.com/dalalvivang/brain-matter`.
