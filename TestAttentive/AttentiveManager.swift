//
//  AttentiveManager.swift
//  TestAttentive
//
//  Created by M, Vivek on 03/02/26.
//

import Foundation
import ATTNSDKFramework

class AttentiveManager {
    var attentiveSdk: ATTNSDK?
    
    init () {
        ATTNSDK.initialize(domain: "domain", mode: .debug) { [weak self] result in
            switch result {
            case .success(let sdk):
                self?.attentiveSdk = sdk
                
                sdk.registerForPushNotifications { success, error in
                    print(error)
                }
                print("Attentive SDK initialized successfully")

            case .failure(let error):
                print("Attentive SDK init failed: \(error)")
            }
        }
    }
}

