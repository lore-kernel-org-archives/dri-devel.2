Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B14A3606A33B
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:24:08 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E8B910F898;
	Mon, 14 Dec 2026 17:24:07 +0000 (UTC)
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com
 [209.85.128.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A4CC510E2E6
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:04:46 +0000 (UTC)
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bc2a925194so18006395e9.3
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 02:04:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797156285; x=1797761085;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=v+kR2qnNxLT1aoW0eongongq3PsthQbYu/MNujujT48=;
 b=UmuTbAekEvy1HyxLCoeVKllAwVUu6lDnVbYn0LvkspP/D5LDjofuUi3QGRwMhKc8mF
 Z2BiNK2B5uiEu7mBAOWTB9Ol/Ijqq9SyNsHFMK5OWO/HQmAVRk/wLhxIkUbOe8S6KEfR
 EIpzudqyKOOPE/jnmaHSBzhv44BqtHohE8Uo5YNqw5Xr6WzOWWNdJvro22l+P4Eg4Eoy
 EDtQ4NMfknNVHriOG0I6UDpdt62D7pk4WyXy7/9E+AwUepOsxyPosBZhzBdN5R/rG03z
 BkGEQbAY5vEtcnB0xZVlKXxVl+tamsSljcRGoEQpwAZEKtjFxc1EB0gqn8/WPom57MhR
 Wv+g==
X-Forwarded-Encrypted: i=1;
 AL+hErFQyJCR8VYG0HEWQZ6PIUtoLM9dTRLfoyeCGWlpwl7NiqiaDU3LMiCM4xo7VH5ikZEbDsqkspdgRxM=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+F0SQMUHUXFbGIv7z3s5L+sxmLKNgjSnG0g6ZBYlUV/oOYVrVj
 cfEtvmT7ndk8G7092/ewBuQO/02JuUPVJ0aXVORm9hYTg54uyE9MnewP
X-Gm-Gg: AZFdTZd3U6Pxx4OSkq7mc8F1jS6J2aHLwjC+GyET/R70b3C1zBkNvJV1ahT9gIJ2kdI
 pksyOPpYCTJetq7RIHuI0+l0b8uBDD0sPYOT94Zgpt7Hg/6TA47jzKJf+B4pebWdOQZv2Re4+Ad
 pdZ0gXJheLJWwfN+nPbT1o3+cxIz2l9we92iz9/7Xda7378PYcqlL7BKwUyAT76VoyhCKtB9WY4
 noACcLwMHTZbv36k08Jma34zIguxh5dGxcsyJoIETCMhTCTnJA7Wjo3OENp4a/tdMg2eDrC7pkK
 967XHwc+vm0lqL4BHSS312Cww9uQyAapUO3APBTcOjUw/aHUQq5onubt4b54ohiA4gdeJP1JBaM
 Adb96dRvf6tqd09CBTlJGY7Ghyy97KLdCNDbj9wOH228zB/r6mBDaUGka3n+saLq7t/JaDVi8yt
 fyiuHp4k9scgnz/Mra3CX5sR44YJ89DCAGdwqKVGP58q6dwUlimkKJtPmkkjHiah6FvHrHfF0lb
 4grxLPim3MlbGmZLJTjWj0nH+X2r+t2ULQBfl3dU/1hysbpSA4WDD++yVuA2BrV2VvqV4iFvflZ
 aaIifaZ/OfWT4x0FUZVe6z13kV2qCQBEXwUS5neLJiZRiS7OSceR6/9Zx0Xeoo0HLY23tQTMgCF
 6V4RonCK3bCouWs6ErdDI8eMu
X-Received: by 2002:a05:600c:3b09:b0:4a6:eca1:7d5c with SMTP id
 5b1f17b1804b1-4bc368d1299mr57301385e9.32.1797156284932; 
 Sun, 13 Dec 2026 02:04:44 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 02:04:44 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Lee Jones <lee@kernel.org>,
 Kevin Hilman <khilman@baylibre.com>, Vinod Koul <vkoul@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Xianwei Zhao <xianwei.zhao@amlogic.com>, Jian Hu <jian.hu@amlogic.com>,
 Jianxin Pan <jianxin.pan@amlogic.com>, linux-amlogic@lists.infradead.org,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, mfd@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
Subject: [RFC PATCH 18/22] arm64: dts: amlogic: t7: khadas-vim4: enable HDMI
Date: Sun, 13 Dec 2026 10:04:17 +0000
Message-ID: <20261213100421.907799-19-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the HDMI output. The display allocates its buffers from CMA,
and the default 32 MB is not enough for a desktop, so reserve 256 MB.
Keep the pool below 4 GB, where the default CMA area also is, so that
devices with 32-bit DMA masks can still use it.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts   | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..7409f3b51d89 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -43,6 +43,15 @@ secmon_reserved_bl32: secmon@5300000 {
 			reg = <0x0 0x05300000 0x0 0x2000000>;
 			no-map;
 		};
+
+		linux,cma {
+			compatible = "shared-dma-pool";
+			reusable;
+			size = <0x0 0x10000000>;
+			alignment = <0x0 0x400000>;
+			alloc-ranges = <0x0 0x0 0x0 0xe0000000>;
+			linux,cma-default;
+		};
 	};
 
 	dc_in: regulator-dc-in {
@@ -475,6 +484,10 @@ &uart_a {
 	clock-names = "xtal", "pclk", "baud";
 };
 
+&vpu_hdmi {
+	status = "okay";
+};
+
 &vpu_thermal {
 	trips {
 		vpu_active: vpu-active {
-- 
2.56.1

