Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA8D7606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 05:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=roURFabx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5700A10E1AF;
	Thu,  3 Dec 2026 05:10:30 +0000 (UTC)
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com
 [209.85.210.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 53B0E10E16E
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 05:10:23 +0000 (UTC)
Received: by mail-pf1-f172.google.com with SMTP id
 d2e1a72fcca58-8b600fae14dso5457729b3a.2
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 21:10:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796274623; x=1796879423; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QpLvF1oMPbv8CLzGri4YAYlelp/GH3oosgnyA4HfTwM=;
 b=roURFabxwrVnEPJuXPUSFyor+5rk59Xr+0AV8E+m6as+BxloXWr/TJFZwoaJugpM3S
 iV/roIEeJHuVEd2BmFvvUS0flmdEz8lPYw4NM81SZax6bTwj06jAEDhYnvX1AZmSGYM6
 HHl4l7eDiAdJrGofmnd7umQrqXm5K4DVs/lAjhBWmDc79fRW/Y0mqrdA87MLYN1MS6ie
 jpL1UBqLs/zqyHSzdLnpgcqUe+Eq7DOQFNluizLvVl5fWI7uNypqxegTUbvQiI2dOJI0
 H285sNIiaVaW+h/HBzHaHOuMNYWkIKF7raTHpbAxb9eBNET/gUs2/LcQOcYOCJDuRRtQ
 tGxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796274623; x=1796879423;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=QpLvF1oMPbv8CLzGri4YAYlelp/GH3oosgnyA4HfTwM=;
 b=ROzO3x0AU7Z8Ko+76/0mK/9jhns7CzcAFBzFCxxzXBVkdEB//R43meTpdXAXycctSt
 LOR/TygPuExvtdUnFw+tWiMc0piSmoRoi3mfbhL5UQYOsVXXihLBlp4rDsZl9XXjRvVp
 F6loohBjAEKOxdw/HdFFTr0O7/lAZW9YwnpK96BXC73qo83CCTwyxOgBifm0i04MES4B
 8i/tgQnWyodg580df8lv9wm9yBiGE4u5/cQBi5SPil6AxdkzEtOd+Qquhd3Y6opbai8J
 X4CFbHLZKJIMwc4hjiYzVRhLwByIX8BmQVF14h27bvJlZM26Ks8xZonNQLAsZdrThlkP
 g9lw==
X-Forwarded-Encrypted: i=1;
 AL+hErHzgBTEBpjKi92hxZJYoKY6Fgo0GzyFTWYIDi+1lSNKSmAxY6uJWn//FtfFSyiRL2dSeY6VIDcBfws=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+WQ7LdGiWHCv38dQIBqzdUxFnJJpSyyIpJcbgoP3l1MfMaRymY
 kez3l4PRoTlqRhZzb2Yq2Kh1xw5WIVoh0XluwrYTfnUoVX0x0jSrHCQ4
X-Gm-Gg: AZFdTZcoA5xpi2AkdsRQ2BI3A8Gt/YcrFZ9BNcjZrMlBxib8L/dBCQGyYBasVxjDHda
 QXmsty43f5UAsPFPUJbvJgPNPKPSrtPYKIewT4XogLL14MkGsDLlDn/Nmbw4sj+15upyuCXeg1C
 815aV+mAykYRYuaQw0c1yqh8zlZk5u4VbmHK5OMcKfcwD/aipq2nmL928X8fOCyHf94BW+1XPHK
 c5qYWteuZrApu85IxM86yaoUXRVUe2orYlNb1oAzQzzwl8xwwtnJZVT+IRRBPVl0E5uoN86/4hS
 cLlDCo7vcIoJxWzjfYiOJKIyEklEan73SK7oF5hVFk4SrE8oHgmOlM72US/SEFhj+6nkh3bB++f
 22Z8y4OcAMLOMt5zxIWIlPobuettkvPbSprvJgmUfTF3ZenZD9LTlNLivWD9bz4uk4mRLd2Lgrs
 G5cAXKNmQjqVMAL0aAdg1M0xN6xrgTAaJh0rZZJHPZQJoW9Qs1pnMxm8WTL35xpS+FOGW2d33yh
 wnRRuJ58o60x6PErOr1jLVG7jnuUuSwQsoIlTNuYsKMU5z5ZD8g0VsnYBMV+VdGtTdWGfQfSOOM
 cookpzK4AJErNg048GHN6iO9uKcCzFai2jMfW7gvPqiSJUzeJ6tNLbaCN63fjmnQmu+RLwckJuw
 reTXa5vOOo0SbY87zCMzP6H3f8TMWoSkMLfbrpHbLFA==
X-Received: by 2002:a05:6a00:14d6:b0:89e:71df:d6d5 with SMTP id
 d2e1a72fcca58-8c87bcbdc8emr40234049b3a.10.1796274622666; 
 Wed, 02 Dec 2026 21:10:22 -0800 (PST)
Received: from NB150512.ADVANTECH.CORP (180-177-145-62.dynamic.kbronet.com.tw.
 [180.177.145.62]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c87077fe3fsm23721870b3a.4.2026.12.02.21.10.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:10:22 -0800 (PST)
From: Hsieh Hung-En <hungen3108@gmail.com>
To: neil.armstrong@linaro.org, jesszhan0024@gmail.com, dianders@chromium.org,
 akoskovich@pm.me, luca.weiss@fairphone.com
Cc: dmitry.baryshkov@oss.qualcomm.com, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Hsieh Hung-En <hungen3108@gmail.com>,
 Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH 1/3] drm/panel: novatek-nt37705: Fix prepare error cleanup
Date: Thu,  3 Dec 2026 13:10:09 +0800
Message-ID: <20261203051011.447841-2-hungen3108@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203051011.447841-1-hungen3108@gmail.com>
References: <20261203051011.447841-1-hungen3108@gmail.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If mipi_dsi_picture_parameter_set() or mipi_dsi_compression_mode() fails
in nt37705_prepare(), the error is returned directly without asserting
reset_gpio or disabling the regulators. Because drm_panel_prepare() does
not mark the panel as prepared on failure, nt37705_unprepare() will not
be called, leaving reset deasserted and leaking the enable count on all
three supplies (vddio, dvdd, vci) so they can no longer be powered off.

Route all failure paths after nt37705_reset() through a shared error
cleanup path that asserts reset_gpio and disables the supplies.

Fixes: 9ffe0df0262b ("drm/panel: Add driver for Novatek NT37705 panel")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-165407@kernel.org
Signed-off-by: Hsieh Hung-En <hungen3108@gmail.com>
---
 drivers/gpu/drm/panel/panel-novatek-nt37705.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-novatek-nt37705.c b/drivers/gpu/drm/panel/panel-novatek-nt37705.c
index 342e58591bab..a37bbd569ee5 100644
--- a/drivers/gpu/drm/panel/panel-novatek-nt37705.c
+++ b/drivers/gpu/drm/panel/panel-novatek-nt37705.c
@@ -209,9 +209,7 @@ static int nt37705_prepare(struct drm_panel *panel)
 	ret = nt37705_on(ctx);
 	if (ret < 0) {
 		dev_err(dev, "Failed to initialize panel: %d\n", ret);
-		gpiod_set_value_cansleep(ctx->reset_gpio, 1);
-		regulator_bulk_disable(ARRAY_SIZE(nt37705_supplies), ctx->supplies);
-		return ret;
+		goto err;
 	}
 
 	drm_dsc_pps_payload_pack(&pps, &ctx->dsc);
@@ -219,18 +217,23 @@ static int nt37705_prepare(struct drm_panel *panel)
 	ret = mipi_dsi_picture_parameter_set(ctx->dsi, &pps);
 	if (ret < 0) {
 		dev_err(panel->dev, "failed to transmit PPS: %d\n", ret);
-		return ret;
+		goto err;
 	}
 
 	ret = mipi_dsi_compression_mode(ctx->dsi, true);
 	if (ret < 0) {
 		dev_err(dev, "failed to enable compression mode: %d\n", ret);
-		return ret;
+		goto err;
 	}
 
 	msleep(28); /* TODO: Is this panel-dependent? */
 
 	return 0;
+
+err:
+	gpiod_set_value_cansleep(ctx->reset_gpio, 1);
+	regulator_bulk_disable(ARRAY_SIZE(nt37705_supplies), ctx->supplies);
+	return ret;
 }
 
 static int nt37705_unprepare(struct drm_panel *panel)
-- 
2.43.0

