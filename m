Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A0BD606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:30:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=dysG61C6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A586A10FFD2;
	Wed,  2 Dec 2026 09:30:27 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 074D210E3A2
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 13:12:38 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4c84abcb7bdso914258f8f.1
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 05:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=arduino.cc; s=google; t=1796130756; x=1796735556; darn=lists.freedesktop.org;
 h=content-type:mime-version:references:in-reply-to:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=886zc6Hyw36LqYZmwNICWoXDOL2SJ+Hf6uUcI+fzHf0=;
 b=dysG61C6h+NkmV9tRzxMjFJglnJqkhOkzWEJT6I8PaqPeB+s5qpIWW1ebBZwkF0F0r
 5kEZWPlgxWYPWhHVZXJP/OPkfAphnXJ3viD+oDiErbEo7ZDdR/msQRbidYoqd10mgNUe
 mrF0dX78liADYC8OO0WV6iUsJd86+13smrJ7c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130756; x=1796735556;
 h=content-type:mime-version:references:in-reply-to:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=886zc6Hyw36LqYZmwNICWoXDOL2SJ+Hf6uUcI+fzHf0=;
 b=ivi9nYljR8XnzfHnKVmALwJNuV9MRC4OtXtl2KynsHb9CR5iW+cjBMVUAKr2+I/3AW
 QHKT7Ypqwa2lP1B5vD84aVbwbndURx00B/cjmFZGhwlh5PAwuSLAPCMl5yUA7zbT0DYv
 jkjV7/nMI6K4V8jWk2nsd/XXOxMYxmBzV+OiR9uFeWzMJgg+xXc8mfP00AYsuPuCMpOt
 tcFm3+x0p2i4YRn2kHklqoqzQDvE/hVIAWxc8rwMROWrgHv9QYDxf66UTdTUgw6wzRzG
 RjEH3B8NPYMx0uiX77inTWYYI4y0PW/MwkrIN5z1ubWaOxD23Wlcmebctwa/0cJ6r9Ph
 Ciiw==
X-Forwarded-Encrypted: i=1;
 AL+hErFgL3Pxe0vpS0ZED2InOQpyLlvdG/xEcDyA9v0mpJj74l4nsyFUSb4cE6SlcnIk7G237eqZQl2n/iM=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z99fSYh9XjdpTxP/zC7TfKOZ3dXPAxln0xZR9UlziO3chPXkJ+k
 aw+Q961XwRAviIeZyNBXe89KcBnrgCUDBYEwRgY4BIpZfp8SYCjXyAXhsc43jl0D81LUwTzEf7e
 PsgFUsK5lrti86mDP3wJJkwzYvY9Ird6KcW+nVoX2zruYE0Ab6MNvMjWerw2lC+M=
X-Gm-Gg: AZFdTZdBTN/8/ThALtTLfEBw1XKQ8oETZ4OddT9i3JCwVJ0GDCTDCJyUY/zHx6HpFup
 R/8LT0O1YeyvPCm0B9YiA+tYxD2Rbgf5a/duCj75iX+/iE8QgsICmjnf5/RQuYt/uiZzqJApOyH
 1pe8/D22t5o/jb5GmZ6HnLW76MaGT0Pk3k2O3c2H2ow8DRYjDaDHToZT8by9/fZ9uS3bBVfSvLO
 Zoseo3tSdLRBVYLYTHgBsHOgAyaaQzw7mJXAczxam1kEuRVcugPNqmlcKArSsiM0VoohVvF/Oiz
 N7RsdoQo5YeGwzGlCyWEd7EzZVB3wXOTILiHhWHv2dxQvszD9BizmVMW2SawON6UMVQhmvo4Edp
 x+sPiXcrDvlgrCVFcaBi3NPO5lEhqD3Vh1ZOVFt0jnO3YTxbkDE5fi7hIWNGYXFJoRR3Rp9+av7
 zSDYJZQswYCZSqO8Bs+JznTbr44vL/9tijJ1eRA1V3rZbGBU/Obnv8Z9YG3A+IY/da9fw3oUokO
 GfKb48ALU89TlEYYN+2SWy1GNPDG03co8fYXBSYK7Yy7R/jdnOkNtm7GWOqoi5n0JAG47Rdfzry
 Zb0Ti0SRxxyn0+CtyKjaRSnqVB00tp+BFq6hqsQb/RVFJf3SYAIvMM2oJ3ZxVw==
X-Received: by 2002:adf:e010:0:20b0:492:b221:ac38 with SMTP id
 ffacd0b85a97d-4abb2ce4bb5mr54483631f8f.26.1796130756317; 
 Tue, 01 Dec 2026 05:12:36 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c61e53asm77939587f8f.59.2026.12.01.05.12.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 05:12:36 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Riccardo Mereu <r.mereu@arduino.cc>
Subject: [PATCH 6/6] arm64: dts: qcom: qrb2210-arduino-imola: add DP audio
 playback
Date: Tue,  1 Dec 2026 14:12:09 +0100
Message-ID: <20261201131212.161224-7-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
References: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"
X-Mailman-Approved-At: Wed, 02 Dec 2026 09:30:25 +0000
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
---
 arch/arm64/boot/dts/qcom/Makefile             |  1 +
 .../boot/dts/qcom/qrb2210-arduino-imola.dts   | 43 +++++++++++++++++++
 2 files changed, 44 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 19310879349d..21248c7525c9 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -277,6 +277,7 @@ qcs9100-ride-r3-el2-dtbs := qcs9100-ride-r3.dtb lemans-el2.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= qcs9100-ride-el2.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= qcs9100-ride-r3-el2.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= qdu1000-idp.dtb
+DTC_FLAGS_qrb2210-arduino-imola := -@
 dtb-$(CONFIG_ARCH_QCOM)	+= qrb2210-arduino-imola.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= qrb2210-rb1.dtb
 
diff --git a/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts b/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts
index e99d2a56dc28..0754f3271496 100644
--- a/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts
+++ b/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts
@@ -112,6 +112,8 @@ multi-led {
 
 	sound {
 		compatible = "qcom,qrb2210-sndcard";
+		pinctrl-0 = <&lpi_i2s2_active>;
+		pinctrl-names = "default";
 		model = "Arduino-Imola-HPH-LOUT";
 		audio-routing =	"IN1_HPHL", "HPHL_OUT",
 				"IN2_HPHR", "HPHR_OUT",
@@ -133,6 +135,23 @@ platform {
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
 
@@ -204,6 +223,14 @@ cpu {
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
@@ -256,6 +283,7 @@ anx7625: encoder@58 {
 		vdd10-supply = <&pm4125_l11>;
 		vdd18-supply = <&pm4125_l15>;
 		vdd33-supply = <&vreg_anx_30>;
+		#sound-dai-cells = <1>;
 		analogix,audio-enable;
 		analogix,lane0-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
 		analogix,lane1-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
@@ -337,6 +365,21 @@ &pm4125_vbus {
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
 	status = "okay";
 };
-- 
2.56.1


-- 





Privacy and Confidentiality Notice: This email and all attachments are 
confidential and for the designated recipient(s) only. They may also be 
privileged. If you are not the intended recipient or among the intended 
recipients, you may not use, read, retransmit, disseminate, store/copy the 
information in any medium or take any action in reliance upon it. Please 
notify the sender that you have received it in error and immediately delete 
the entire communication, including any attachments.
