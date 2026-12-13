Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10DC7606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:24:04 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 542DA10F88B;
	Mon, 14 Dec 2026 17:23:54 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6674510E2E6
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:04:28 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-48e09aa5264so1236573f8f.2
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 02:04:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797156267; x=1797761067;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ev8aKZ1+BmtZjh//Ay5jgqu2QkLr/Ka7xMgrWdwT0Uc=;
 b=1TP2Aw0htjmg5iQmYs7EKfUkqW7YDrN3ClKLuHkpBbdRTibExCSSxzQjNIxARz60A3
 F247Qjz1onOTrGcHBmOp11Kw3V5A6JMPLNbpR1NWyRbLDJKtYy+HC/lZmGesS4QNEDLz
 XvOPUdeR5GKyEFeM3hXJP7em9+HYdNt+jhIIni7OBz8XatA9vbzci+vMo5LX+aqiXJQ3
 ZD0mWublheVaS8oPL6HmXS0N/8spfqI6tAm7kyFEErv8E55LMfE8R3V1QfDz/YTXGWWm
 4gAQYOXRcPk6QVamMwMFmoIc82BWP2fZXN4EzoMwxl4UAgcSfSNfNe5cvW4uQgcWlx55
 UlRQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEaGpsKYwLfR9ICaRygvGx3+LuGTiEeRib53OURNiNDM3lH6l0upIUwmXXL8O/gvnvmYO+Pw0oEmh0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9o33ixWCnXivCACyTMg/+FNWYVk2hnVzn7m/mw/6JTdiMbKQ9b
 1Pld6S7xrZNcocl0OpoHtswUNQva3lFLC1F4lANFer+LN6wKK8nPhbm5
X-Gm-Gg: AZFdTZegilSjAiO8W8QG9yxbsShzw5TOQs3YAUUfGXoeIm9DqN+Bju6qMHlJeNjtRX8
 /wRNGyGEP8tZyCLi1ZcRGgpxU46EGZLInJ2tT46jfVstcxJb/0WVxttuo0pXIMsiJqKky9kP0Vh
 mCJETQRxXen66osEcKOCgK7e/mzrex9ZdkBuFe4v+ctphwziTXnlByxQ8ILE7ksehgQ9vIbPzoH
 wD18ZYQSBQXRPR5c0ajB0WGFY1mXgeG6k7tVZgakjWVaV1sff5+PacD3L1M+/+taJxH6r/dahua
 kakO4jNBGToNNnshnLgHTt8IQgdWf8Py1dtHuoxVKtI60ayswa5hqPfjFER/AqWDaFCup3EyXql
 Dm9QM2vd6eNthjhS1B8Oe3vY/DK3Lmy4E15J3eiJeUPFs4Lj4M7WHfq44k3GSoc44N7itvwhZY8
 /YjHLbr05QlCTwsMTKhP9u3TNAHpZjT3J87KVZ4rXYtsugqSg0qXYLhXVp5sSuyar8Uf9mOugH4
 2qeLcj2NRroZjcqWtHVLjW+PSNE3PXl70XNhuk+991ego0Q/5Snwicvt4RYqfBp6pwy3KHTM1yv
 ki2lWSLZaEs39OdFqvyk5GGRWDbgnLTCT5bFeSs6Rj/AmF4wTTJI1G8laB7p9GXa3kojKlzTHtB
 wu6G8y4/XeDxLtXQd4yiq5aq9
X-Received: by 2002:a05:600c:b90:b0:4bc:29f5:f2b9 with SMTP id
 5b1f17b1804b1-4bc368a49a1mr52692125e9.15.1797156266632; 
 Sun, 13 Dec 2026 02:04:26 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 02:04:26 -0800 (PST)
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
Subject: [RFC PATCH 01/22] firmware: meson_sm: add the HDMI TX encoder routing
 command
Date: Sun, 13 Dec 2026 10:04:00 +0000
Message-ID: <20261213100421.907799-2-tanure@linux.com>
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

On the T7, the selection of the video encoder that feeds the HDMI
transmitter is made by a secure monitor call; the Amlogic vendor
kernel does it this way. The firmware names the call for HDCP. Add it
to the GXBB command table, which the T7 also uses, so display drivers
reach it through meson_sm_call() rather than with a raw SMC call.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/firmware/meson/meson_sm.c       | 1 +
 include/linux/firmware/meson/meson_sm.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/firmware/meson/meson_sm.c b/drivers/firmware/meson/meson_sm.c
index 36ef089f7146..c47918ae1495 100644
--- a/drivers/firmware/meson/meson_sm.c
+++ b/drivers/firmware/meson/meson_sm.c
@@ -49,6 +49,7 @@ static const struct meson_sm_chip gxbb_chip = {
 		CMD(SM_A1_PWRC_SET,		0x82000093),
 		CMD(SM_A1_PWRC_GET,		0x82000095),
 		CMD(SM_LOAD_VIDEO_FW,		0xb200000f),
+		CMD(SM_HDCPTX_IOOPR,		0x820000ab),
 		{ /* sentinel */ },
 	},
 };
diff --git a/include/linux/firmware/meson/meson_sm.h b/include/linux/firmware/meson/meson_sm.h
index 3b90b49d0552..cf48453a1bb0 100644
--- a/include/linux/firmware/meson/meson_sm.h
+++ b/include/linux/firmware/meson/meson_sm.h
@@ -16,6 +16,7 @@ enum {
 	SM_A1_PWRC_SET,
 	SM_A1_PWRC_GET,
 	SM_LOAD_VIDEO_FW,
+	SM_HDCPTX_IOOPR,
 };
 
 struct meson_sm_firmware;
-- 
2.56.1

