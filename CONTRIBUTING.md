# Contributing to DPI Engine

Thank you for your interest in contributing to this project! Here's how you can help:

## How to Contribute

### 1. Fork & Clone
```bash
git clone https://github.com/YOUR_USERNAME/Packet_analyzer.git
cd Packet_analyzer
```

### 2. Create a Feature Branch
```bash
git checkout -b feature/your-feature-name
```

### 3. Make Your Changes
- Follow C++17 standards
- Keep functions focused and well-commented
- Add new headers to `include/`
- Add implementations to `src/`

### 4. Test Your Changes
```powershell
g++ -std=c++17 -O2 -I include -o dpi_engine.exe src/dpi_mt.cpp src/pcap_reader.cpp src/packet_parser.cpp src/sni_extractor.cpp src/types.cpp
.\dpi_engine.exe test_dpi.pcap output.pcap
```

### 5. Commit & Push
```bash
git add .
git commit -m "feat: add feature description"
git push origin feature/your-feature-name
```

### 6. Open a Pull Request
- Describe what you changed and why
- Reference any related issues

## Ideas for Contributions

- [ ] QUIC/HTTP3 SNI extraction support
- [ ] Real-time traffic statistics dashboard
- [ ] Pcap filtering by protocol/port
- [ ] GeoIP-based blocking rules
- [ ] Performance benchmarking utilities
- [ ] Additional app signatures (Discord, Twitch, etc.)
- [ ] Unit tests for packet parser
- [ ] Configuration file support

## Code Guidelines

### Style
- Use `camelCase` for variables and functions
- Use `PascalCase` for classes and types
- 4-space indentation
- 80-character line limit where practical

### Comments
```cpp
// Single-line comments for clarification
/* Multi-line comments for complex logic explanations */
```

### Error Handling
Always validate input and handle edge cases:
```cpp
if (!ptr || size < MIN_SIZE) {
    return std::nullopt;  // or throw
}
```

## Questions?

Feel free to open an issue to discuss ideas before starting work!
