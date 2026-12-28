#!/bin/bash
keytool -genkey -v -keystore snapchat.jks -keyalg RSA -keysize 2048 -validity 10000 -alias snapchat -storepass 123456 -keypass 123456 -dname "CN=Snapchat, OU=Mobile, O=Snap Inc, L=Santa Monica, S=CA, C=US"
sed -i 's/applicationId = ".*"/applicationId = "com.snapchat.android"/g' manager/app/build.gradle.kts
sed -i 's/<string name="app_name">.*<\/string>/<string name="app_name">Snapchat<\/string>/g' manager/app/src/main/res/values*/strings.xml
echo "=== CERT SIZE ==="
keytool -exportcert -alias snapchat -keystore snapchat.jks -storepass 123456 | wc -c
echo "=== SHA-256 HASH ==="
keytool -exportcert -alias snapchat -keystore snapchat.jks -storepass 123456 | sha256sum
