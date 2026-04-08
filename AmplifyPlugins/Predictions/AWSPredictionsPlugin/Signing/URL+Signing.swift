//
// Copyright Amazon.com Inc. or its affiliates.
// All Rights Reserved.
//
// SPDX-License-Identifier: Apache-2.0
//

import Foundation

extension URL {
    var hostWithPort: String {
        let resolvedHost: String?
        if #available(iOS 16, macOS 13, *) {
            resolvedHost = self.host(percentEncoded: false)
        } else {
            resolvedHost = host
        }

        let value: String

        switch (resolvedHost, port) {
        case (.some(let host), .some(let port)):
            value = "\(host):\(String(port))"

        case (.some(let host), .none):
            value = host

        case (.none, .some):
            preconditionFailure("port shouldn't exist without host")

        case (.none, .none):
            value = ""
        }

        return value
    }

    func replacing(queryString: String) -> URL {
        let split = absoluteString.split(separator: "?")
        let url: URL?
        if split.count == 2 {
            let baseURL = String(split[0])
            url = URL(
                string: baseURL + "?" + queryString
            )
        } else {
            url = URL(string: absoluteString + "?" + queryString)
        }

        return url ?? self
    }
}
