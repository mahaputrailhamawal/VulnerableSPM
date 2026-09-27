# Uncomment the next line to define a global platform for your project
# platform :ios, '9.0'

target 'VulnerableSPM' do
  # Comment the next line if you don't want to use dynamic frameworks
  use_frameworks!

  # Pods for VulnerableSPM
  # Pod standar (contoh aman)
  pod 'Alamofire', '~> 5.8.1'

  # 🚨 CONTOH VULNERABLE POD 1: AFNetworking versi lawas
  # AFNetworking versi 2.7.0 memiliki celah keamanan kritis yang terkenal 
  # terkait kelemahan validasi sertifikat SSL (CVE-2016-2495).
  pod 'AFNetworking', '2.7.0'

  # 🚨 CONTOH VULNERABLE POD 2: SDWebImage versi lawas
  # SDWebImage versi 4.0.0 memiliki beberapa kerentanan lawas terkait 
  # parsing gambar yang bisa memicu Denial of Service (DoS).
  pod 'SDWebImage', '4.0.0'

end
