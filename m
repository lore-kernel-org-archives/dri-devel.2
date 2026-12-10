Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 512E8606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=Hd7QylDV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 597CB113175;
	Fri, 11 Dec 2026 08:00:20 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E1190112C55
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 16:15:06 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4a357b1c649so1502699f8f.3
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 08:15:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=arduino.cc; s=google; t=1796919305; x=1797524105; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=R1YzSeQoQAvY+xm7vMchXlg7DRqLL3HzWO2nn6Jcrqc=;
 b=Hd7QylDVg6o6DH43L6ATQ1HhR2FqMj/VrKPQTu5OS5lhjeNZy2VpjAu1veZJbj6trn
 boQ8jb7qJz9IKFZSkw9L9sxnOK+2YbtLWekhGIEeEeW5xc2YB+OXoK8hDFv5O2/J1PVs
 URp1Kb4QanmoAzf2r4jb4HeNSGuLaPTntRSbU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796919305; x=1797524105;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=R1YzSeQoQAvY+xm7vMchXlg7DRqLL3HzWO2nn6Jcrqc=;
 b=y5mVJy2MX4hxix8IIt0Zannq6pJugwQJtSthrmCrb7gwdlWiO159guV2uyAiMp8yff
 H7JZY8OgbC3C/2cq8GW3cx5DT4JoTc/brkCjbGGW5LHz4wfHAZa9Tuzdrd7ZJSo0buNF
 CnDrJDDGnoqXf8TFyMs/jYx2bTsDBR0/+99ZFiwAQOj6luyAQSdL2BjUdPe/NN5KuYk+
 Mp/SLfhT/2hM6k4PYZrXRRmWsZqPMtIFTMKUGulWByk/MP9cO7DzlG6HNr3BjWTwrrvW
 1+/vXqdPPudYXZGAFu1gBI5/HlXdoEe2njENU2yyyiAIJeKAkOYfGp2q1cDC6i0tSqXd
 bQHA==
X-Forwarded-Encrypted: i=1;
 AL+hErEIxCWYL0OVAHYqqIyQeS5IzU3MS3LzEP1TwaOdSxMmbwym3IkCyuoVIl4F+25Wi/ZpGeGZuO1lx4w=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/iq0AEViVV7+jV+VELiuSaCm6j7gjSv5BPxPFw19aZiM3JT1Tf
 584Q/BT21p7XNo3tUsxX40rF6oFABoazMrJTcAEC9xam3N++mALhYm37vHCV/CzzZ5M=
X-Gm-Gg: AZFdTZeV6v1OYALcnrSceamXSJ2aTiHaOOhMdKALqEbT/RH6sa6KdRuW9hBBqnFyqa4
 Q8pygI68lOPdltrw8SJZRICxpQ1d9ZWAA1GLdo5G+1/Oc5OAnR95npXyhrtRq2ecZ8a0GzfHput
 NgA2QOP1OPJXnj4AmTv+CY8zyvc2P0yPa0nkUknv4z017Dc3CupMWbutTF5rxLevLbCa+fz4NmW
 t195pkv22A6ZGD0dyZ2Wqi3ofQKwIewWhZP3+OKF4gnDjfYEMTp09V392eiSju2rBmZOjv+Xt9W
 ZJP3UMVpjBBxsIghO+GLn+hZeLd5gZ6dHPy7DbTmb7eqlz2YYNVxYXUaM0Sl4KkFcRKaBCqipEe
 ja92R2TCjH9elX1Hx6uJ2/5IieJfd4rUBGgiQ9zv/XcRVdyLzrHQnsDFS3n0DdCtCC7aRt64+Kh
 KuBj0bxeGtlW09GixxC1MN9VKexUiKUwWacI2n7Q7Zok7CbZnc3jYKEe1z9jc2FQlxzBlJqjpnU
 RXc5Q8khjROn2PNSGblQmpZZeB4HWUlm5YhyNk1eMC9u4f5q7dB2PeeZuAIvnsKPsrK/jHEUpfw
 ixn23B/PHOBrPJMRdBfmFATFDnT+DnG3zD+XOxrIDjkZOaitSpV20+oeRHCXrw==
X-Received: by 2002:a05:600c:3e8c:b0:4a1:fa27:df7c with SMTP id
 5b1f17b1804b1-4bc0ed35848mr119276565e9.34.1796919305176; 
 Thu, 10 Dec 2026 08:15:05 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1aadb107sm56246965e9.3.2026.12.10.08.15.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 08:15:04 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Xin Ji <xji@analogixsemi.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Riccardo Mereu <r.mereu@arduino.cc>,
 Srinivas Kandagatla <srini@kernel.org>,
 Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Alexey Klimov <alexey.klimov@linaro.org>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/3] arm64: dts: qcom: qrb2210-arduino-imola: add DP audio
 playback
Date: Thu, 10 Dec 2026 17:14:57 +0100
Message-ID: <20261210161459.642000-4-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
References: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 11 Dec 2026 08:00:19 +0000
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Riccardo Mereu <r.mereu@arduino.cc>

The UNO Q drives DisplayPort over its USB-C port through an ANX7625
bridge. The bridge takes audio on an I2S input wired to the LPASS
Secondary MI2S interface, data on SD0.

Describe that path: make the ANX7625 a DAI provider, give Secondary
MI2S its data line, select the LPI I2S2 pins, and add a DP playback
link to the sound card.

The ANX7625 takes standard I2S with its channel length fixed to 32
bits, so the link sets a 32-bit cpu slot width. The link name matches
the one used on RB1, and a MultiMedia4 frontend is added because the
qcm2290 UCM configuration plays HDMI/DP audio on it.

The DSI lanes also go to a panel connector. A panel there takes DSI0
away from the ANX7625, which then does not register its DAI, and the
whole sound card fails to probe. Label the DP link and build the DTB
with symbols, so that a panel overlay can disable the link.

Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile             |  1 +
 .../boot/dts/qcom/qrb2210-arduino-imola.dts   | 43 +++++++++++++++++++
 2 files changed, 44 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 5b99987ec2bb..201b77e58a35 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -289,6 +289,7 @@ qcs9100-ride-r3-el2-dtbs := qcs9100-ride-r3.dtb lemans-el2.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= qcs9100-ride-el2.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= qcs9100-ride-r3-el2.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= qdu1000-idp.dtb
+DTC_FLAGS_qrb2210-arduino-imola := -@
 dtb-$(CONFIG_ARCH_QCOM)	+= qrb2210-arduino-imola.dtb
 
 qrb2210-arduino-imola-el2-dtbs	:= qrb2210-arduino-imola.dtb agatti-el2.dtbo
diff --git a/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts b/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts
index cc0afb63bb6d..518e21323e1d 100644
--- a/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts
+++ b/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts
@@ -111,6 +111,8 @@ multi-led {
 
 	sound {
 		compatible = "qcom,qrb2210-sndcard";
+		pinctrl-0 = <&lpi_i2s2_active>;
+		pinctrl-names = "default";
 		model = "Arduino-Imola-HPH-LOUT";
 		audio-routing =	"IN1_HPHL", "HPHL_OUT",
 				"IN2_HPHR", "HPHR_OUT",
@@ -132,6 +134,23 @@ platform {
 			};
 		};
 
+		dp_audio_link: hdmi-i2s-dai-link {
+			link-name = "HDMI/I2S Playback";
+
+			codec {
+				sound-dai = <&anx7625 0>;
+			};
+
+			cpu {
+				sound-dai = <&q6afedai SECONDARY_MI2S_RX>;
+				dai-tdm-slot-width = <32>;
+			};
+
+			platform {
+				sound-dai = <&q6routing>;
+			};
+		};
+
 		hph-capture-dai-link {
 			link-name = "Headphones Capture";
 
@@ -203,6 +222,14 @@ cpu {
 				sound-dai = <&q6asmdai MSM_FRONTEND_DAI_MULTIMEDIA3>;
 			};
 		};
+
+		mm4-dai-link {
+			link-name = "MultiMedia4";
+
+			cpu {
+				sound-dai = <&q6asmdai MSM_FRONTEND_DAI_MULTIMEDIA4>;
+			};
+		};
 	};
 
 	vreg_anx_30: regulator-anx-30 {
@@ -259,6 +286,7 @@ anx7625: encoder@58 {
 		vdd10-supply = <&pm4125_l11>;
 		vdd18-supply = <&pm4125_l15>;
 		vdd33-supply = <&vreg_anx_30>;
+		#sound-dai-cells = <1>;
 		analogix,audio-enable;
 		analogix,lane0-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
 		analogix,lane1-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
@@ -340,6 +368,21 @@ &pm4125_vbus {
 	status = "okay";
 };
 
+/* Secondary MI2S uses SD0 for audio on the ANX7625 DP bridge */
+&q6afedai {
+	dai@18 {
+		reg = <SECONDARY_MI2S_RX>;
+		qcom,sd-lines = <0>;
+	};
+};
+
+/* The qcm2290 UCM plays DP audio on MultiMedia4 */
+&q6asmdai {
+	dai@3 {
+		reg = <MSM_FRONTEND_DAI_MULTIMEDIA4>;
+	};
+};
+
 &qupv3_id_0 {
 	firmware-name = "qcom/qcm2290/qupv3fw.elf";
 
-- 
2.56.1

