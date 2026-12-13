Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51270606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:23:44 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B9E1E10F878;
	Mon, 14 Dec 2026 17:23:41 +0000 (UTC)
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com
 [209.85.128.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 086B410E2E6
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:04:38 +0000 (UTC)
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4a9a8d6cea8so20151005e9.1
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 02:04:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797156276; x=1797761076;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=zB/HNAwbf/vm5jbPgOqQxc6EotB7zRtI2lcFKxoKMpE=;
 b=aPXx1BjLbzvkJz27m8HdoqgyL4XU8rBX+NNuzXuHT1ITTOYhnpQ3LlXmsB3Hr2hn5u
 tRsaOWuyXJPtllaJwvSDzH8ITcAzPAoPVxQj7QCPsNh3k+LRDArjhcWa54Ga9P9yAnSU
 hFPSl+l1JKOyiTEUe9CG2JiAbFYnAIUcWw9nKtW/UfJfKCGnA697y94eEm5jDan8di9D
 Z/uOGe65yAxfMxSdcOViWyataYbSDUeCt7MeskXENzsoFXoyKPku1FPZ/f9CArIprPSJ
 C8N0X1mDU5YeUveFp6qhjQc4CNgub1+y61EsXVNTW4GLMiplPLH77aMZutdwCZ1DHG6G
 nIIw==
X-Forwarded-Encrypted: i=1;
 AL+hErGPlK/up0OS7yBEjLqWKyxVXBCzO6IWokQDcdbDODFdgU9e2unPSAlfSsrL9ffnzd6wmCa70wiKrQE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+209AN7wjiZ/mqR4ZwIohlCl1sBGq0Sqv85MCj7S/GjrlYdxD+
 JfvKpLD/VwBwJBsNgrUWxhxWVqlcdFpLehnmngx6qbq15cIAxw+aUTix
X-Gm-Gg: AZFdTZdP+qWcUThzU0F0FB1zSSJfh6SPpsn91bVlBHhYETs/zMls4MYaCypZGe1bKLq
 xyP7yWKRX3ssKpnVR8fJRtrvDkaRIS3BhNJMt3EphcNs903/MvUJ1U4R5roaSNjcmhGqReAgxOR
 XXGAqZPf3H7z+sT5ZfRrFujoWkX5L1A0t6qgibq6Tk7NtrO7nLFrcX72GUeqx/vUtsuSM3J3/Da
 R0XJwwlNkhTQ7oOK2dkIOuCKwFUy1K6Q6JLly1gApWqADSWw7UoglsesjEX0lhtfKerCZ9qqKcQ
 moG8J69aJhU0E3mOWcl6hIVl/kpK1fIGYrNFfPFG50R1VsYaHhz70fdbYaxbU7jJm7pOOo3qY1B
 wCPxuFOJ87Q6f7KAgL1CibSuEaTEmjGmKrAGE5XM2CVyjJgnSynKQ9fxY4XGYHChHHHEhiR9ONC
 +hx3rqJqoNHxycY8+WUhti5MZjTtQu/1/sypy1dr5OjNsmNfmn7JJT0RudywDxK7RunNySKBi+7
 v063jOSnXK8zghMxRts1x1HaIYw99sticmOgBviLWJY31fOvmNL6GjxFUAW890baCmVkiv6TopO
 DCevPid8ta1VeIX/4ESEYphskDTfGUl+D5RWv3J5X6fOwAYqUJxhryQ+Q9U+uuVFrO2ntN3Crn0
 ISLymvrq7lJ2GaNcR8gq+XmCL
X-Received: by 2002:a05:600c:540e:b0:4bb:9457:3c93 with SMTP id
 5b1f17b1804b1-4bc31c1a524mr85458505e9.2.1797156276360; 
 Sun, 13 Dec 2026 02:04:36 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 02:04:35 -0800 (PST)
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
Subject: [RFC PATCH 10/22] dt-bindings: clock: amlogic,
 t7-peripherals-clkc: add the video and HDMI TX clocks
Date: Sun, 13 Dec 2026 10:04:09 +0000
Message-ID: <20261213100421.907799-11-tanure@linux.com>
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

The T7 peripheral clock controller holds the video clock tree, the VPU
and VAPB clocks and the HDMI transmitter clocks, but the binding has no
IDs for them, and no input for the HDMI PLL that feeds the video clock
tree. A display driver then has to write these clock registers behind
the clock driver that owns them.

Add the clock IDs and the optional HDMI PLL input.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../clock/amlogic,t7-peripherals-clkc.yaml    |  2 +
 .../clock/amlogic,t7-peripherals-clkc.h       | 61 +++++++++++++++++++
 2 files changed, 63 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/amlogic,t7-peripherals-clkc.yaml b/Documentation/devicetree/bindings/clock/amlogic,t7-peripherals-clkc.yaml
index a4b214a941ea..71c0094f7d7a 100644
--- a/Documentation/devicetree/bindings/clock/amlogic,t7-peripherals-clkc.yaml
+++ b/Documentation/devicetree/bindings/clock/amlogic,t7-peripherals-clkc.yaml
@@ -44,6 +44,7 @@ properties:
       - description: external input rmii oscillator (optional)
       - description: input video pll0 (optional)
       - description: external pad input for rtc (optional)
+      - description: input HDMI pll (optional)
 
   clock-names:
     minItems: 15
@@ -66,6 +67,7 @@ properties:
       - const: ext_rmii
       - const: vid_pll0
       - const: ext_rtc
+      - const: hdmi_pll
 
 required:
   - compatible
diff --git a/include/dt-bindings/clock/amlogic,t7-peripherals-clkc.h b/include/dt-bindings/clock/amlogic,t7-peripherals-clkc.h
index 32c4b62037de..b88eabc5f35d 100644
--- a/include/dt-bindings/clock/amlogic,t7-peripherals-clkc.h
+++ b/include/dt-bindings/clock/amlogic,t7-peripherals-clkc.h
@@ -224,5 +224,66 @@
 #define CLKID_SYS_PWM_AO_CD		215
 #define CLKID_SYS_PWM_AO_EF		216
 #define CLKID_SYS_PWM_AO_GH		217
+#define CLKID_HDMI_VID_PLL_DIV		218
+#define CLKID_HDMI_VID_PLL_SEL		219
+#define CLKID_HDMI_VID_PLL		220
+#define CLKID_VID_PLL_SEL		221
+#define CLKID_VCLK_SEL			222
+#define CLKID_VCLK_DIV			223
+#define CLKID_VCLK			224
+#define CLKID_VCLK_DIV1			225
+#define CLKID_VCLK_DIV2_EN		226
+#define CLKID_VCLK_DIV4_EN		227
+#define CLKID_VCLK_DIV6_EN		228
+#define CLKID_VCLK_DIV12_EN		229
+#define CLKID_VCLK_DIV2			230
+#define CLKID_VCLK_DIV4			231
+#define CLKID_VCLK_DIV6			232
+#define CLKID_VCLK_DIV12		233
+#define CLKID_CTS_ENCP_SEL		234
+#define CLKID_CTS_ENCP			235
+#define CLKID_HDMI_TX_SEL		236
+#define CLKID_HDMI_TX			237
+#define CLKID_HDMI_TX_FE_SEL		238
+#define CLKID_HDMI_TX_FE		239
+#define CLKID_HDMITX_SYS_SEL		240
+#define CLKID_HDMITX_SYS_DIV		241
+#define CLKID_HDMITX_SYS		242
+#define CLKID_HDMITX_PRIF_SEL		243
+#define CLKID_HDMITX_PRIF_DIV		244
+#define CLKID_HDMITX_PRIF		245
+#define CLKID_HDMITX_200M_SEL		246
+#define CLKID_HDMITX_200M_DIV		247
+#define CLKID_HDMITX_200M		248
+#define CLKID_HDMITX_AUD_SEL		249
+#define CLKID_HDMITX_AUD_DIV		250
+#define CLKID_HDMITX_AUD		251
+#define CLKID_VPU_0_SEL			252
+#define CLKID_VPU_0_DIV			253
+#define CLKID_VPU_0			254
+#define CLKID_VPU_1_SEL			255
+#define CLKID_VPU_1_DIV			256
+#define CLKID_VPU_1			257
+#define CLKID_VPU			258
+#define CLKID_VAPB_0_SEL		259
+#define CLKID_VAPB_0_DIV		260
+#define CLKID_VAPB_0			261
+#define CLKID_VAPB_1_SEL		262
+#define CLKID_VAPB_1_DIV		263
+#define CLKID_VAPB_1			264
+#define CLKID_VAPB			265
+#define CLKID_CTS_ENCL_SEL		266
+#define CLKID_CTS_ENCL			267
+#define CLKID_HDMI_TX_PNX_SEL		268
+#define CLKID_HDMI_TX_PNX		269
+#define CLKID_HDMITX_PIXEL_SEL		270
+#define CLKID_HDMITX_PIXEL_DIV		271
+#define CLKID_HDMITX_PIXEL		272
+#define CLKID_HDMITX_FE_SEL		273
+#define CLKID_HDMITX_FE_DIV		274
+#define CLKID_HDMITX_FE			275
+#define CLKID_HDMITX_PNX_SEL		276
+#define CLKID_HDMITX_PNX_DIV		277
+#define CLKID_HDMITX_PNX		278
 
 #endif /* __T7_PERIPHERALS_CLKC_H */
-- 
2.56.1

