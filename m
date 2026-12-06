Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE8E9606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 05:24:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nsBYtXES
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3BA6D10E6D7;
	Sun,  6 Dec 2026 05:24:11 +0000 (UTC)
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com
 [209.85.214.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3863510E1EF
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 05:24:05 +0000 (UTC)
Received: by mail-pl1-f169.google.com with SMTP id
 d9443c01a7336-2f04f61282dso13579015ad.1
 for <dri-devel@lists.freedesktop.org>; Sat, 05 Dec 2026 21:24:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796534645; x=1797139445; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fRJTjzhvzhYT4CYnjtpbaKqeXmnraPjETPNnbtr9Q24=;
 b=nsBYtXESTkS+HI+0qwkHQ8Dbr4yYkE9Eqr/Moboctz9UuyA4PspNIgtnsyLmZ2xwJ7
 WLpgAof+6Clc4PCAtYaJj3B8ZTE8+oHtqpENnVY8rUhgF8vg1q3lDxG8mR3PcT5qKEhn
 ICbOloS1IOV37O60llPS2fYWPg/CX+G6VPGtTpkcyBNb8ZDJFS4oqQeGIO/WRbG0VD5q
 YsuJRzsp0At/vO2hARplOsbWw1/byQTgAzoZlwVLwya6z5Q5DWi9YT/SLhgwQMUe7Ahl
 tFy0mfiz2yBGpAd40olG8WIegvMgM4fJChi5rJR4ld7sMJ/++l4AfC0atHck2eG7rdKq
 +cYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796534645; x=1797139445;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=fRJTjzhvzhYT4CYnjtpbaKqeXmnraPjETPNnbtr9Q24=;
 b=CsiT7m+dv8OfqBk7D5fSseSQNBDpve/G4KczDKkrnDEa/RURrIZvO0B4WIYjAesJn2
 Mfin77bMGkYdm/HHFGuX3LldFKKeKBpCSQRAhzpwu4nc4ci6bWVoSAgs9Fuledbwq9Oh
 j4ST3D0ApXh+15y7wmHiC+Gr3xCxTPIZMRj51oep5G0p/k0XBAeKwpN7EW0GJcpGq6I8
 NGZYSycbOo12yUoegVT8a2r/CwFxTlIJA+StZtWhDBqKxb6rhP4Xp4mjO4Pd+j5Tg2HY
 0SqnRcy1B2l3JBxTExX/kUZYOwKJ21MIJnTwz5VOOF4yMrIHlvnJkT9lcR9OpnJBrsJ3
 z+Fw==
X-Forwarded-Encrypted: i=1;
 AL+hErFA1nmSaGWWmJKT7G5M5StBjqFRmQxBmZNLQe0ZxMm5g+qYJnSMqStGnyzTdaxe+wl3C/s0gJFtMw4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEmFwh/VsBoDZkV8lC2lM3VhB+BO3fA3/9yh2sV4cF902umIHZE
 PczhTk9s4y1F+TmXKXi6jcRn7S9BmTK4xaBECfd7SmVm1PlecKjVQ9GQ
X-Gm-Gg: AZFdTZeLcIAuP0EZM1W8N27qePlHGd8Sr224Tj3xW1pzvOZJQyGSKhvW+BoIxDEZV5A
 NVKFhiQ4RjK5B3Kngq7dcFDvWVvIMSU0c07lyiSZJJS3JWOXdyD5DXutyb/dcdT4LjHQXsudo/t
 tsd8hgLnow9tFkHTtl8dMZy5sU95vZt4wysEE9pUQc1ZTfTM632joH50bPrao5atEcXsgobOcWw
 +RBzr+ISY8TGYS6V96keuecgEqYDPfkMqlBo/u+7EKt/UTgpR/TJsh2s2gNyXX5+wDNrAogG7L1
 UTUwGqLh1SkdDpXV9MsMYIGh4yDqyPJ3rJ4dOqks70/vJ+ycSMJzHsaHpSYB+Y3Xh+AesCSkpgU
 Xxr2WyIL/X/bWNk0xnKcFSMdP9IwgaKp6xiYBhSfxSYvdfBm7dia2g1qXnDYK8hfSSv+Q90Kri5
 zPCpL+rr7M2d5/wcVtN1UfHt3yiwjNAb0cioZyMPhmLpvASSuN9ZssAFusEbdvlwUf6CaXRsEsk
 6cQuK9aRgTn5QEAKxvv8OHqHd8fhIOlHYRhWGvE1NivlemGSb89Zrc95ViUgJMeWwvUgMXzWYaz
 f9ut9VgS+I2rc/4gvs3Xe9pjngN9DcwdFzc6D3uVhscGZa51oRamhSvU8J+SrAddz6IJGQEWZO0
 iTJFbjr2yrZCQutULMN6vxN1Wot0PZTuV6Cc2uRLCce9wrzC5I3Vne4wk3n5Sdofypqdg/FTqV5
 WEdPpl8WCxiPHPzvc5ZF2aTg==
X-Received: by 2002:a17:902:fc8e:b0:2f0:3e48:8ce9 with SMTP id
 d9443c01a7336-2f1ba24fe83mr65887805ad.61.1796534644685; 
 Sat, 05 Dec 2026 21:24:04 -0800 (PST)
Received: from NB150512.ADVANTECH.CORP
 (2001-b011-6c00-3d99-5949-ff2c-3381-93b7.dynamic-ip6.hinet.net.
 [2001:b011:6c00:3d99:5949:ff2c:3381:93b7])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b7941759sm33497645ad.51.2026.12.05.21.24.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 21:24:04 -0800 (PST)
From: Hsieh Hung-En <hungen3108@gmail.com>
To: neil.armstrong@linaro.org, jesszhan0024@gmail.com, dianders@chromium.org,
 akoskovich@pm.me, luca.weiss@fairphone.com
Cc: dmitry.baryshkov@oss.qualcomm.com, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Hsieh Hung-En <hungen3108@gmail.com>,
 Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v2 1/3] drm/panel: novatek-nt37705: Fix prepare error cleanup
Date: Sun,  6 Dec 2026 13:23:53 +0800
Message-ID: <20261206052355.259501-2-hungen3108@gmail.com>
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
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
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

