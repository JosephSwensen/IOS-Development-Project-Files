//
//  RequestLog.swift
//  Holonet
//
//  Created by Joseph Swensen on 12/7/26.
//

actor RequestLog {
    var requestCount = 0
    
    func recordRequest(to urlString: String) {
        requestCount += 1
        print("Request \(requestCount): \(urlString)")
    }
}
