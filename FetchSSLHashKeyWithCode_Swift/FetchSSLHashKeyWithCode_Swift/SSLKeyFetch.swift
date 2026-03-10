//
//  SSLKeyFetch.swift
//  FetchSSLHashKeyWithCode_Swift
//
//  Created by NK on 10/03/26.
//

import Foundation
import Security
import CryptoKit

func publicKeyHashFromCertificate() -> String? {
    guard let certURL = Bundle.main.url(forResource: "certificate", withExtension: "cer"),
          let certData = try? Data(contentsOf: certURL),
          let certificate = SecCertificateCreateWithData(nil, certData as CFData)
    else {
        print("Certificate not found")
        return nil
    }
    
    let hash = SHA256.hash(data: SecCertificateCopyData(certificate) as Data)
    return Data(hash).base64EncodedString()
}

