//
//  PhotoCaptureView.swift
//  3amBrainstorm
//
//  Created by Thomas Trompeter on 11/19/26.
//

import PhotosUI
import SwiftUI

struct PhotoCaptureSheet: View {
    @Environment(\.dismiss) private var dismiss
    @State private var isShowingCamera = false
    @State private var isShowingTakePhotoButton = true
    @State private var capturedImage: UIImage?
    @State private var selectedImage: UIImage?

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                if let capturedImage {
                        Image(uiImage: capturedImage)
                            .resizable()
                            .scaledToFit()
                            .frame(maxHeight: 400)
                            .clipShape(RoundedRectangle(cornerRadius: 18))
                        Button("Save to Photos Library") {
                            UIImageWriteToSavedPhotosAlbum(capturedImage, nil, nil, nil)
                            dismiss()
                        }
                        .buttonStyle(.borderedProminent)
                        HStack {
                            Button("Discard") {
                                isShowingCamera = true
                            }
                            .buttonStyle(.borderedProminent)
                            Button("Dismiss") {
                                dismiss()
                            }
                            .buttonStyle(.borderedProminent)
                        }
                } else {
                        ContentUnavailableView("No Photo Available", systemImage: "camera")
                            .symbolRenderingMode(.hierarchical)
                            .foregroundStyle(.primarybs)
                            .background(Color.surfacebs)
                            .clipShape(RoundedRectangle(cornerRadius: 20))
                }
                if isShowingTakePhotoButton {
                    Button("Take Photo") {
                        if UIImagePickerController.isSourceTypeAvailable(.camera) {
                            isShowingCamera = true
                            isShowingTakePhotoButton = false
                        }
                    }
                    .buttonStyle(.borderedProminent)
                }
            }
            .padding()
            .background(.clear)
            .sheet(isPresented: $isShowingCamera) {
                CameraPicker(image: $capturedImage)
                    .ignoresSafeArea()
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(role: .cancel) {
                        dismiss()
                    }
                }
            }
        }
        .presentationBackground(.backgroundbs)
    }
}

#Preview {
    PhotoCaptureSheet()
}
