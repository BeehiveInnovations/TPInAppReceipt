// swift-tools-version:5.9

import PackageDescription

let package = Package(
    name: "TPInAppReceipt",
	platforms: [.macOS(.v12),
				.iOS(.v15),
				.tvOS(.v15),
                .watchOS("9.0"),
                .visionOS(.v1),
                .macCatalyst(.v15)],
	
    products: [
        .library(name: "TPInAppReceipt", targets: ["TPInAppReceipt"]),
	.library(name: "TPInAppReceiptDynamic", type: .dynamic, targets: ["TPInAppReceipt"]),	    
	.library(name: "TPInAppReceipt-Objc", targets: ["TPInAppReceipt-Objc"]),
    ],
	dependencies: [
		.package(url: "https://github.com/tikhop/ASN1Swift", .upToNextMajor(from: "1.0.0"))
	],
    targets: [
      .target(
        name: "TPInAppReceipt",
        dependencies: ["ASN1Swift"],
        path: "Sources",
        exclude: [
          "Bundle+Private.swift",
          "Objc/InAppReceipt+Objc.swift",
          "TPInAppReceipt_TPInAppReceipt.bundle/Contents/Info.plist",
        ],
        resources: [
          .process("TPInAppReceipt_TPInAppReceipt.bundle/Contents/Resources/AppleIncRootCertificate.cer"),
          .process("TPInAppReceipt_TPInAppReceipt.bundle/Contents/Resources/StoreKitTestCertificate.cer"),
          .process("PrivacyInfo.xcprivacy"),
        ]
      ),
		.target(
			name: "TPInAppReceipt-Objc",
			dependencies: ["TPInAppReceipt"],
			path: "Sources/Objc"
		),
		.testTarget(
			name: "TPInAppReceiptTests",
			dependencies: ["TPInAppReceipt"])
	],
	swiftLanguageVersions: [.v5]
)

    
