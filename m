Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5167A606A327
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 21:24:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=PSEPQ9tr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B961510E21E;
	Mon, 30 Nov 2026 21:24:48 +0000 (UTC)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com
 [209.85.128.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 652D610E21E
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 21:24:42 +0000 (UTC)
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so65024935e9.1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 13:24:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796073881; x=1796678681;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=BzkcxYbpKzkWcETKUwSNaFiBp8xZ5kZALVg8xmJd5Po=;
 b=PSEPQ9trsmXYdkM/WDV8yhUcJTrt8YEYAWq7ZRTvpYz2++QEvsb7n3Ky8rtL/YBKjr
 aNeaTmPPbSZUG1OWqG4SJjiEjFJwQ7MVbTOJH4J+3VFGOIq7c/YEp8TBDRIqQpc8Tq8G
 IClFLY40sP3kSB0XBlMazMw7ypg9Epuwbgc+DHYeoGHWaA0zr+ldhM64Rg4ZOJmA+iXp
 EOlv4kxxgbVuQSrVf979InbCoCuU1A6tuXYtmAR0eCPFhjp9s2dJQKAg6H28o8FmHi1j
 mxO7HY4UG73uD55TUXT/anoWPfY/OyvEQYfCMxzv+EBPHoPy3VeRgGdEkV6LBPYeLgzd
 EIqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796073881; x=1796678681;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=BzkcxYbpKzkWcETKUwSNaFiBp8xZ5kZALVg8xmJd5Po=;
 b=QpFT/7UiKg2ujbMnbgE3HIeb2Krao2hv7Ol6Vv76ODPz9Tv6mWY+sqUe4rPhx2VxBN
 xGPPl1evTVAqNjVQxB2KKlk0zR904SxVfFoTaK15Pk761+SJb8rEjVHQkflwMmgzixa/
 8wancbS9xdVNKoV4muWUF9SqTMbj8tgcwSbZcTykH7r0ByL/XCPRSolVnVt1jKNiSQzR
 x5/6/mbDCTxcrKqonCidCjX27gVZN9fsLC1lBp69MMT8ORqpdDvXR9hK2CNWvORJbRFv
 PNh2oaOPReFIQIc3vl+hGoIdBEmsosjK5ltpp/LX+Yq0NoF5UGAVhEddXqqPU/8Nno/S
 4saw==
X-Gm-Message-State: APuU4Z/mUh7rQJ0onnRbnHQ8nF1/cn+pPUOlY86N8pCEBWTAsnQ8Ebmv
 zqG6yfuWnBPG9I9SJOZWShqicupDa06D53gT6TfRjxU8QLlb0Kpe6kfKOTGMyDRXPqA=
X-Gm-Gg: AZFdTZc2wxbWAwq+93UnlPhe6vhtDpPQ26ybd+RYEjMnuCzE7EuPOO5MIdkaOQ1phIt
 LURnrtNDYlMGF8wsW90RTrPmmu+Hu4fmSgCYYCutDRPWKmOWkFOBWMkSaeKDlReLP7ZkpiO1LN9
 kdwoMZMmsZ9pZ00cbYJuB42AkXdVgTW4ByTkXdXqnGv+0MlYIrk3r1gmNYKZZX9fTW1PB7JupVw
 vSzGRuNfkibWlpAjUYz42lbYVzEZO53dMHaJ7JOVqr3aysHnHpb+XcNWPrUxTc3Xntgx4r5//9m
 bHdt0k6+A0EFuHOywTIhK2otqQgR0xF5/GITsk/gzwbGm1uMeZjCRoLlUKiYTcKYkWhaZqReWkQ
 aVUL5CiVesPFRv+uRWfCu54JwcRa4xh7fN03q077Nffycu9MQBuP2rqmd7bjggPoDGbUsH/vaz6
 YZm8UI7bpnBBt7dffIrIw1Podqa81myvq8r1J/PmrgHD7Gl9NZk6EE08sPIEZDBlp9dyv/yrnHg
 DtA+rXONQVh4V6NagmL55sCrx+KtEuB99ZYhuG9d362OaXZuHBxEsPfUz8/PSfPfa4V4wO10bY5
 6cyGf/MnFy/Dx7G04jBYjfb0aifrKqhyOOo=
X-Received: by 2002:a05:600c:6298:b0:4bb:6375:aa41 with SMTP id
 5b1f17b1804b1-4bb88934652mr682828235e9.27.1796073880586; 
 Mon, 30 Nov 2026 13:24:40 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
 by smtp.gmail.com with UTF8SMTPSA id
 5b1f17b1804b1-4bb853c9170sm1014672625e9.14.2026.11.30.13.24.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:24:39 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Chen-Yu Tsai <wens@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>
Cc: dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev
Subject: [PATCH] drm/sun4i: Don't include <linux/mod_devicetable.h>
Date: Mon, 30 Nov 2026 22:24:29 +0100
Message-ID: <ca82e40c0da8aeb4ca8cbd5f9fe0fb8a8724c4c4.1796073822.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=2520;
 i=u.kleine-koenig@baylibre.com; h=from:subject:message-id;
 bh=/pnBtdiB8FjuUMn++zYHkwbuNCsbAxiUuUbzcRZUc8Q=;
 b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrDemNaXQ4TdYtdVNdr3K09+m8NgpCBflQpvOZG
 x4sxvh6dzSJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaw3pjQAKCRCPgPtYfRL+
 TqSTB/9V9ryOHV7F25uN/OMXDVH7W3VvK8fJmkmbpuEDDE6Rsv7Ti2pm6+bSeRFZGwgF5Clt1VS
 v6plNRAjwhuMzEpibbH4PIzRo+jpgJ5WsXimg8dIkWaJGUyPE2HSHb9BQ9ywOBLWmuct78Qx6tg
 I4AB/MtxHhFnGbELoBGV3vVyCTurIn6Df2X7NO1RwKfZCxeDHsFlMYqCHDoBwdz0tRdgA7kfSlj
 T489LQ608V6FStf80nEGxKgk54KrTaV90jHakafLYXjLp84Duc8lWMvoMa1pR5NGt3b+ZKqUf1K
 +S+vAHabrmLb3wMs64fsqMtrzqshIqAvtzzQR1P86RQVvyGQ
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp;
 fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

<linux/mod_devicetable.h> provides many *_device_id structs, the sun4i
drm driver only uses struct of_device_id. (See

	git grep -oE "\<(acpi_device_id|amba_id|ap_device_id|apr_device_id|auxiliary_device_id|bcma_device_id|ccw_device_id|cdx_device_id|coreboot_device_id|css_device_id|dfl_device_id|dmi_(device|system)_id|eisa_device_id|fsl_mc_device_id|hda_device_id|hid_device_id|hv_vmbus_device_id|i2c_device_id|i3c_device_id|ieee1394_device_id|input_device_id|ipack_device_id|isapnp_device_id|ishtp_device_id|mcb_device_id|mdio_device_id|mei_cl_device_id|mhi_device_id|mips_cdmm_device_id|of_device_id|parisc_device_id|pci_device_id|pci_epf_device_id|pcmcia_device_id|platform_device_id|pnp_(card_)?device_id|rio_device_id|rpmsg_device_id|sdio_device_id|sdw_device_id|serio_device_id|slim_device_id|spi_device_id|spmi_device_id|ssam_device_id|ssb_device_id|tb_service_id|tee_client_device_id|typec_device_id|ulpi_device_id|usb_device_id|vchiq_device_id|vio_device_id|virtio_device_id|wmi_device_id|x86_(cpu|device)_id|zorro_device_id|cpu_feature)\>" drivers/gpu/drm/sun4i/

.)

So only include <linux/device-id/of.h> which is enough to provide
struct of_device_id and doesn't introduce all the other structs and thus
reduces the build dependencies.

With the goal to remove <linux/mod_devicetable.h> this brings us one
step further.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/gpu/drm/sun4i/sun4i_frontend.h | 2 +-
 drivers/gpu/drm/sun4i/sun4i_tcon.h     | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/sun4i/sun4i_frontend.h b/drivers/gpu/drm/sun4i/sun4i_frontend.h
index 61c24088772c..760590f67862 100644
--- a/drivers/gpu/drm/sun4i/sun4i_frontend.h
+++ b/drivers/gpu/drm/sun4i/sun4i_frontend.h
@@ -8,7 +8,7 @@
 #define _SUN4I_FRONTEND_H_
 
 #include <linux/list.h>
-#include <linux/mod_devicetable.h>
+#include <linux/device-id/of.h>
 
 #define SUN4I_FRONTEND_EN_REG			0x000
 #define SUN4I_FRONTEND_EN_EN				BIT(0)
diff --git a/drivers/gpu/drm/sun4i/sun4i_tcon.h b/drivers/gpu/drm/sun4i/sun4i_tcon.h
index fa23aa23fe4a..ee2c9927a941 100644
--- a/drivers/gpu/drm/sun4i/sun4i_tcon.h
+++ b/drivers/gpu/drm/sun4i/sun4i_tcon.h
@@ -14,7 +14,7 @@
 
 #include <linux/kernel.h>
 #include <linux/list.h>
-#include <linux/mod_devicetable.h>
+#include <linux/device-id/of.h>
 #include <linux/reset.h>
 
 #define SUN4I_TCON_GCTL_REG			0x0

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
-- 
2.47.3

