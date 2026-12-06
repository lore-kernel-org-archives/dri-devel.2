Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D11DA606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 05:24:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=THoQTrEL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 27E9F10E1EF;
	Sun,  6 Dec 2026 05:24:18 +0000 (UTC)
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com
 [209.85.214.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E40F810E547
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 05:24:11 +0000 (UTC)
Received: by mail-pl1-f175.google.com with SMTP id
 d9443c01a7336-2f0426a65e0so13146755ad.3
 for <dri-devel@lists.freedesktop.org>; Sat, 05 Dec 2026 21:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796534651; x=1797139451; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FfOr+kaW5PzC7JYVC8uXM7qHNY7zaldClTZDH1b5iQI=;
 b=THoQTrELu+xFqIa7gN/YrLEMdSkLYW6eeV3AHPtC7+adKwP3epqWfvDPnbKKja9fXC
 nT2yGkbAMw3HaaPMr1tdgytYRyrlJEWHb79Lmen2Cvu33Bdh3VMqZzizJmUI5m6sHUxc
 wun/gUNtXzcRfZyfbzbWDWs6XqhnQv2grCqBGYb2pg12gvU/0W1eFTN84uCcB5ffsEER
 JRl2vNV4/toSUACl9lIyQ0B4sf+z77o7Ln4s1WQO2O0C6AqlpDdui7qoGr6P4sQ1JsQf
 6SyvQ6mmSeytwx0jNYJoMqcI2d+KVOvlk1ensOemS3e3POS5dhSse7P+4D5gnxVe6N1F
 zrKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796534651; x=1797139451;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FfOr+kaW5PzC7JYVC8uXM7qHNY7zaldClTZDH1b5iQI=;
 b=grWcoCrZbuQ+Z7guRP2ORpnKIPHFuhdnPXYLAOW9LuJ9WlJ8K0HXw60l84mlHf2KDf
 3bPElJhReinWc1Zo10hIQQkzwPu3pstr8YjRnInTfKWABxBpTEVeGDVFpXqAVVX0wKJG
 x9We1OQDAgluGL+JLTYKYjTn29iT6hkzoyspchf5p+f3qoA5p1NRJ/3P4hju5l9Ku1sj
 bzbITE060KMRFZTfK54ylgnTa03pOVokyG5AlRr44Ho6oNVj2ymrooI9EYOIE4JLfmjy
 YzRjvnizDRf8FGaVKmTRr9109tX88uAjQaeJOHhZjK6QFf+8ltcVmLabVmXmyuVnsw4X
 hmuw==
X-Forwarded-Encrypted: i=1;
 AL+hErFf8+jWNVChkU27r8ms+FoSxoSuDHsevaFiXBblMwski2MNBBQ0zOaMtFQK7Gk/oRbCTGMFHfdOXJQ=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9YpiouWtKoV9BYaM6mEH4t29FIjGWn/sr86XwocJGYEJsaM7rg
 vne+kZAKeJqKPunMjUr7GemJy+tAhXeJL8Z+Zzez156DvrbG2hOEN/X/qjCfyRaz
X-Gm-Gg: AZFdTZf+q/pOc2jWiXWRel+A90OlWUXq/h0/ljy2hASN7LWHctIBXb3E/+6dw2tPkv9
 rHpuLjljPZwCNPjZuypAel+9cHrbhWClrGVzQxtoZPWU5t7/AoWVRYp9DSQ9TrioIb1rZhF/wTv
 5PGyyO0uQeRrNMFzqoBC6XBrDW13+Y1mTBi7/0tr+KjjmH0yMhiNuyESc3S6dqN7N+Slwnxq6zI
 DTSMaPu90r0x6n9zZPxokY2h662P/DO8imB9REYRMGJKkO0iCEUY07cffhWNJcATiSNiulXE/34
 nlJ4R0ltZi6F3pd5yF9BUJA5gd6/Zl1ufnfBN9tcssXPSc7ei/yESLS0vuMW/gQhYNxlY2hdBsf
 qiaAtb3zXmBks0TSzoxw383B85/ByHDfolhx4tvkbJ5ZqLWHMJGkggfn43rkeZgqF3RQgLMY1m+
 KLyIL0mN0CFykodAaZv7AlIrOLwpOAhA9533C40sSJw3fvTBC+UOznMK85p/ee8fsHjRbTtYXkG
 I+TEOyw3izJrLebnqOy6IYVWK51nIEwEX1qdEUm1iU3Wykux5a4mbdCnaY3JeNMrgCVTSA1lkzI
 90VkD8lsghJnM2jF4QnkxtfpxEaStdzCZgSbHX699RR0ffJgpFNlUMd0iaIootI216HSCDxVMCa
 HsnY90Am0VNsbLyTtT6m/q5xwmmJ3S2DRHsxyE2uZlWAJMPmYCNiDBCSnR/ArEZX/ydWtluMbMh
 Zn
X-Received: by 2002:a17:903:3503:b0:2ef:fb5c:36d8 with SMTP id
 d9443c01a7336-2f1ba101666mr56527895ad.29.1796534651348; 
 Sat, 05 Dec 2026 21:24:11 -0800 (PST)
Received: from NB150512.ADVANTECH.CORP
 (2001-b011-6c00-3d99-5949-ff2c-3381-93b7.dynamic-ip6.hinet.net.
 [2001:b011:6c00:3d99:5949:ff2c:3381:93b7])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b7941759sm33497645ad.51.2026.12.05.21.24.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 21:24:11 -0800 (PST)
From: Hsieh Hung-En <hungen3108@gmail.com>
To: neil.armstrong@linaro.org, jesszhan0024@gmail.com, dianders@chromium.org,
 akoskovich@pm.me, luca.weiss@fairphone.com
Cc: dmitry.baryshkov@oss.qualcomm.com, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Hsieh Hung-En <hungen3108@gmail.com>
Subject: [PATCH v2 3/3] drm/panel: raydium-rm69220: Use mipi_dsi_*_multi() in
 prepare()
Date: Sun,  6 Dec 2026 13:23:55 +0800
Message-ID: <20261206052355.259501-4-hungen3108@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206052355.259501-1-hungen3108@gmail.com>
References: <20261206052355.259501-1-hungen3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated mipi_dsi_picture_parameter_set() call in
raydium_rm69220_prepare() with mipi_dsi_picture_parameter_set_multi(),
as suggested in Documentation/gpu/todo.rst. Also convert the subsequent
mipi_dsi_compression_mode() and msleep(28) calls to
mipi_dsi_compression_mode_multi() and mipi_dsi_msleep() so the whole
DSC setup sequence shares one mipi_dsi_multi_context and a single
error check.

The _multi() helpers log transfer errors automatically, removing the
need for the manual dev_err() calls. As before, the 28ms delay is
skipped on failure. The command sequence and error cleanup path are
unchanged.

Signed-off-by: Hsieh Hung-En <hungen3108@gmail.com>
---
 drivers/gpu/drm/panel/panel-raydium-rm69220.c | 21 +++++++------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-raydium-rm69220.c b/drivers/gpu/drm/panel/panel-raydium-rm69220.c
index 3030f8b89760..9ea621d6fb92 100644
--- a/drivers/gpu/drm/panel/panel-raydium-rm69220.c
+++ b/drivers/gpu/drm/panel/panel-raydium-rm69220.c
@@ -218,6 +218,7 @@ static int raydium_rm69220_off(struct raydium_rm69220 *ctx)
 static int raydium_rm69220_prepare(struct drm_panel *panel)
 {
 	struct raydium_rm69220 *ctx = to_raydium_rm69220(panel);
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
 	struct device *dev = &ctx->dsi->dev;
 	struct drm_dsc_picture_parameter_set pps;
 	int ret;
@@ -237,22 +238,14 @@ static int raydium_rm69220_prepare(struct drm_panel *panel)
 	}
 
 	drm_dsc_pps_payload_pack(&pps, &ctx->dsc);
+	mipi_dsi_picture_parameter_set_multi(&dsi_ctx, &pps);
+	mipi_dsi_compression_mode_multi(&dsi_ctx, true);
+	mipi_dsi_msleep(&dsi_ctx, 28);
 
-	ret = mipi_dsi_picture_parameter_set(ctx->dsi, &pps);
-	if (ret < 0) {
-		dev_err(dev, "failed to transmit PPS: %d\n", ret);
-		goto err;
-	}
-
-	ret = mipi_dsi_compression_mode(ctx->dsi, true);
-	if (ret < 0) {
-		dev_err(dev, "failed to enable compression mode: %d\n", ret);
-		goto err;
-	}
+	if (!dsi_ctx.accum_err)
+		return 0;
 
-	msleep(28);
-
-	return 0;
+	ret = dsi_ctx.accum_err;
 
 err:
 	gpiod_set_value_cansleep(ctx->reset_gpio, 1);
-- 
2.43.0

