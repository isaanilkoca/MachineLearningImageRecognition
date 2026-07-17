//
//  ViewController.swift
//  MachineLearningImageRecognition
//
//  Created by İsa Anıl Koca on 16.04.2026.
//

import UIKit
import CoreML
import Vision // coreml le kullandıgımız image recognitionla kullandıgmız yardımcı kütüphanelerden birisi

class ViewController: UIViewController,UIImagePickerControllerDelegate,UINavigationControllerDelegate{
    
    @IBOutlet weak var imageView: UIImageView!
    
    @IBOutlet weak var resultLabel: UILabel!
    
    var chosenImage = CIImage()
    
    override func viewDidLoad() {
        
        super.viewDidLoad()
    }
    
    @IBAction func changeClicked(_ sender: Any) {
        
        // Sistem fotoğraf seçici (picker) oluşturuyoruz.
        let picker = UIImagePickerController()
        
        // Picker'ın geri bildirimlerini ViewController alacak.
        picker.delegate = self
        
        // Kaynak olarak fotoğraf galerisi seçiliyor.
        picker.sourceType = .photoLibrary
        
        // Fotoğraf seçici modally (tam ekran) gösterilir.
        present(picker,animated: true,completion: nil)
    }
    // resim cekildikten sonra ne yapacagız
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) { 
        // Kullanıcı fotoğraf seçtikten sonra çağrılır.
        
        // info'dan orjinal resmi alıp imageView'da gösteriyoruz.
        imageView.image = info[.originalImage] as? UIImage
        
        // Fotoğraf seçici arayüzünü kapatıyoruz.
        self.dismiss(animated: true,completion: nil)
        
        // UIImage'ı Vision/CoreML için CIImage'a çeviriyoruz.
        if let ciImage = CIImage(image: imageView.image!){
            chosenImage = ciImage
        }
        
        // Seçim yapar yapmaz sınıflandırmaya başlıyoruz.
        recognizeImage(image: chosenImage) // resmi secer secmez cagıracagız avantajı kullancıı secitigi gibi yapmaya baslayacak dezavantahı ise su zamana kadar kullanmadıgımız CIimage bekleyecek bu yapıda
    }
    func recognizeImage(image: CIImage){
        // 1- ) reguest olusturmak ve
        // 2 handler etmek ele almak yani
        
        // Modeli CoreML'den Vision'a sarmalayıp kullanıyoruz. (MobileNetV2 -> VNCoreMLModel)
        // Amaç: Görüntüyü sınıflandırmak için hazır eğitilmiş modeli Vision ile çalıştırmak
        if let model = try? VNCoreMLModel(for: MobileNetV2().model) { // bu proje icersiinde ki MobileNetV2().modelini kullanıp bu modeli bir degiskene atamak
            
            // Vision tarafında bir istek (request) oluşturuyoruz.
            // Bu request çalıştırıldığında, sonuçları closure içinde `vnrequest.results` olarak alırız.
            let request = VNCoreMLRequest(model: model) { (vnrequest, error) in // bi request veriyor bi error veriyor
                
                // Çıktıları sınıflandırma sonuçları olarak dönüştürüyoruz.
                // VNClassificationObservation: sınıf adı (identifier) + güven (confidence)
                if let results = vnrequest.results as? [VNClassificationObservation]{ // VNClassificationObservation görsel analizinin istegi sonucu üretilen bir sınıflandırma bu sınıflandırma gözlemi sonucunu bizle paylasıyor
                    
                    if results.count > 0 {
                        // En yüksek güvene sahip sonucu alıyoruz.
                        let topResult = results.first // ilk secenegi alırız
                        
                        // UI güncellemeleri ana thread üzerinde yapılmalı.
                        DispatchQueue.main.async{
                            // Güven puanını yüzdeye çeviriyoruz.
                            let confidenceLevel = (topResult?.confidence ?? 0) * 100 // yüzde kac ihtimalle olacagınıgösteriyor
                            
                            // Sonucu etikete yazdırıyoruz (ör: "%87.4 it is cat")
                            self.resultLabel.text = "\(confidenceLevel)% it is \(topResult?.identifier )" // ne oldugnuu gösterier maymun yaar orman yazar gibi
                            // request tamamlandı ama calıstırılmadı burada
                        }
                    }
                }
            }
            
            // Request'i çalıştırmak için bir handler oluşturuyoruz.
            // Handler, verdiğimiz CIImage üzerinde yukarıdaki request'i yürütür.
            let handler = VNImageRequestHandler(ciImage: image)
            
            // Ağır işi arka planda yapıyoruz (kullanıcı arayüzünü kilitlememek için)
            DispatchQueue.global(qos: .userInteractive).async {
                do {
                    // Oluşturduğumuz request'i çalıştırıyoruz. Sonuçlar closure içinde işlenecek.
                    try handler.perform([request])
                } catch {
                    print("error occured")
                }
            }
        }
    }
        
        
        
        
    }
    



