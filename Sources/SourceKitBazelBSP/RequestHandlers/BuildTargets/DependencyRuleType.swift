// Copyright (c) 2025 Spotify AB.
//
// Licensed to the Apache Software Foundation (ASF) under one
// or more contributor license agreements.  See the NOTICE file
// distributed with this work for additional information
// regarding copyright ownership.  The ASF licenses this file
// to you under the Apache License, Version 2.0 (the
// "License"); you may not use this file except in compliance
// with the License.  You may obtain a copy of the License at
//
// http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing,
// software distributed under the License is distributed on an
// "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
// KIND, either express or implied.  See the License for the
// specific language governing permissions and limitations
// under the License.

import ArgumentParser
import BuildServerProtocol
import Foundation
import LanguageServerProtocol

private let logger = makeFileLevelBSPLogger()

/// The list of **dependency rules** we know how to process in the BSP.
/// See also: SupportedExtension.swift, TopLevelRuleType.swift
public enum DependencyRuleType: String, CaseIterable, ExpressibleByArgument, Sendable {
    case swiftLibrary = "swift_library"
    case objcLibrary = "objc_library"
    case ccLibrary = "cc_library"
    case swiftTest = "swift_test"

    var compileMnemonic: String {
        switch self {
        case .swiftLibrary, .swiftTest: return "SwiftCompile"
        case .objcLibrary: return "ObjcCompile"
        case .ccLibrary: return "CppCompile"
        }
    }

    var language: Language {
        switch self {
        case .swiftLibrary, .swiftTest: return .swift
        case .objcLibrary: return .objective_c
        case .ccLibrary: return .cpp
        }
    }
}
