Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C37B9606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:23:52 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 235D310F881;
	Mon, 14 Dec 2026 17:23:47 +0000 (UTC)
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com
 [209.85.128.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 78A7C10E2E6
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:04:47 +0000 (UTC)
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bc368896a1so7773225e9.0
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 02:04:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797156286; x=1797761086;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=r48xEZKkDA9Hc9FpyWW9a9tmbEcaNJgGropUxLn44mI=;
 b=QKvVFE4YNSSb4kENyx8T1GmhY/NMuWwAevE3TQkAKbooFt2Vacv4LoGUfJy2ilO+vl
 +gDh7nqTgj9AG5WstmmXBRSzi4gYQGhFjp01csd+7oqDTdP+zIVuZeekqlbLY6sdHNJi
 cUPjHy6VSYwDmsQj6G/KwiY1ddibnDVw/hxwnE9/rUpfPovftkqm7PhHHqvR5k0w6pmG
 prjBJf4e8bIE6UXVuT8Jt78LTSdkhHSFZ7TBERaI94KjGfmBrLtcK3+GOhn9CukG6ltz
 a0ZwKrNRe3GBbv8JGYuqypPcGGpCqQEMDUj8+KwJopiYT3IeeMqHNIg5R10NKP9Gq9Rz
 kIrA==
X-Forwarded-Encrypted: i=1;
 AL+hErErpRNgOUvNKaPqvteK/N22txxE+qXxIBBSGfvfx5GIfuMkRAClw2bsLvqJZEJ+dPJORZ8eqG9LU4U=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+k+3yvdpESX2TcXP83RTYgYRUR+N9h6qzsl2k9Fv7rsAe8YA00
 ZJnXXl8MOcT/GNePuqgjeL5y4mflJOUHxOT0hX4X/M+tYTTciND/NwLZ
X-Gm-Gg: AZFdTZf8TQElLRVnfDTN2aCCv6ZMx1v+iRqp5FaAtEsKSJ9LBRWUZPhuX/KRR9wUQ/o
 DM2bgdFz/AYzGGK1aw/Y81ap9PDLUBA1wAnJmQP+dJZoen4oLrB6Py9p9x74h5xGss9dzuMzMTc
 QxldpkSJDfpkvKZMcW70jxMZO8j3V8ADwgiR+2ws8gdH7zwq9pW9nKDgkihSR4LMEh63XvHhErA
 xgAajoW0J52kHtk77kJwpLVex4Cj+8U2aAmH2qd4yrunLW4GERGxZFWn+U6U5P7NuMd2rHexk7T
 3kv2kdaTiqyIUuq4G59H+Qn28oZQPfDBlTraT4dxhBLRjpLNdqv4sc8XT86oHCeYn7EGCfLWloN
 huSnkxtugVCmjyfNpDjiJahEt6JoPTYNRVAmlBbgYdNQlhuOD15hEK7Zs7pahQKuvyb59FwiGwj
 SUcnMWYdZrQnzFUWIFWBL4Y0EiSg20nYz8+HFC8kaiQY3VZ2IZsjRw56e7R/yF0xVag4NXYUqcI
 jKAq8M5deZI7hJnh1/wpbspoIT24Rc0C0I/6rukwM2ckuWKX96J5HedUwsedyuyljYyHiQKlGz9
 PuUB3ta1tNPkk0FcM/F2rSBom+XXyiDV/jBg/x4Dl+uZ3v5K8T87gDUKPGsUX2udkqrGffdbRL1
 uelp4YRdfEv9KWBYmUrPkJBGP
X-Received: by 2002:a05:600c:5397:b0:4bc:9068:fc5a with SMTP id
 5b1f17b1804b1-4bc9068fde4mr24910885e9.19.1797156285892; 
 Sun, 13 Dec 2026 02:04:45 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 02:04:45 -0800 (PST)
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
Subject: [RFC PATCH 19/22] arm64: defconfig: enable the Amlogic T7 display
 driver
Date: Sun, 13 Dec 2026 10:04:18 +0000
Message-ID: <20261213100421.907799-20-tanure@linux.com>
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

Build the T7 VPU and HDMI TX driver and its HDMI TX PHY driver as
modules, for the HDMI output of the Khadas VIM4.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/configs/defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 2b815cdf0b63..ab5d84911fd3 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1027,6 +1027,7 @@ CONFIG_DRM_MEDIATEK_DP=m
 CONFIG_DRM_MEDIATEK_HDMI=m
 CONFIG_DRM_MEDIATEK_HDMI_V2=m
 CONFIG_DRM_MESON=m
+CONFIG_DRM_MESON_T7=m
 CONFIG_DRM_MSM=m
 CONFIG_DRM_MXSFB=m
 CONFIG_DRM_IMX_LCDIF=m
@@ -1654,6 +1655,7 @@ CONFIG_PHY_NXP_PTN3222=m
 CONFIG_PHY_SNPS_EUSB2=m
 CONFIG_PHY_XGENE=y
 CONFIG_PHY_SUN4I_USB=y
+CONFIG_PHY_MESON_T7_HDMI_TX=m
 CONFIG_PHY_CADENCE_TORRENT=m
 CONFIG_PHY_CADENCE_DPHY=m
 CONFIG_PHY_CADENCE_DPHY_RX=m
-- 
2.56.1

