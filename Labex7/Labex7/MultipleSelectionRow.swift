//
//  MultipleSelectionRow.swift
//  Labex7
//
//  Created by radin on 2026-03-23.
//

import SwiftUI

struct MultipleSelectionRow: View {
    
    var title: String
    var isSelected: Bool
    var action: () -> Void
    
    var body: some View {
        Button(action:action){
            HStack{
                Text(title)
                Spacer()
                if isSelected{
                    Image(systemName: "checkmark")
                }
            }
        }
    }
}

