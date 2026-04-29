# OrbitFlow

This workspace contains two matching builds inspired by the provided hero reference:

- `web/`: a Next.js landing page with a dark cinematic hero, glowing orbit objects, and a glassmorphism code stage.
- `ios/`: a SwiftUI iPhone app with the same visual language and a generated Xcode project.

The iOS project is configured with:

- `organizationName: SOBYTES LTD`
- `DEVELOPMENT_TEAM: FT97GD7996`

## Web

```bash
cd web
npm install
npm run dev
```

## iPhone

```bash
cd ios
xcodegen generate
xcodebuild -project OrbitFlow.xcodeproj -scheme OrbitFlow -destination "generic/platform=iOS" CODE_SIGNING_ALLOWED=NO -derivedDataPath ../.derivedData-device build
```

To run it interactively in Xcode, open `ios/OrbitFlow.xcodeproj` and build with your normal signing flow.
