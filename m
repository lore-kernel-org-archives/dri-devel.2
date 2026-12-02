Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED9D606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 07:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YCYUVgEb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1BA17112CFC;
	Fri,  4 Dec 2026 07:59:47 +0000 (UTC)
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com
 [74.125.82.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 735DD11244F
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 19:15:43 +0000 (UTC)
Received: by mail-dy1-f181.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso9821980eec.0
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 11:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796238943; x=1796843743; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=fplwoqaT+PMdQ99FCT3i/BX6jFfDZKqxA/L387NstCM=;
 b=YCYUVgEb1dvscY4p4uHa9aJ/Qv0IT6RTeVi5gQKaYsrN0A2SvCpXG7KmRMFmtAuuWB
 b0/mNZ0qF/CH3bAsqP/gr/ZM3XQPgGV6q9KsaIqyynrBlrAm0VcVNdxAU8WnRys/GBM2
 UfOCe+6dht0sFHd8z/n62zFITg4iEe5LSr+HbjYwx2Cn7NI966Xg1yQHgNZ1FTKLeQr6
 Jy9wTrXRF00yRl6BV43kp3MV/gB9uxE2vAxR8X/RDxk05OKxZsPcCZ1zDPvE5c4wD+LE
 344epRBpV2sNUH5KDtJ+UIkry9SywOFWLCsvCGoZtKHBZ554QLW//nnrecCRoSyBrgrD
 FoXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796238943; x=1796843743;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fplwoqaT+PMdQ99FCT3i/BX6jFfDZKqxA/L387NstCM=;
 b=fH9Z8HIUx7UrXaf7JJHEMR3NeFiG1Evuxg45/O2zogCUA1wu8aTzZIvUqbo0heuXBO
 7FwAVLfJO8JudKP3nJMGznDRnhTs2sfkM9AsXDZRsN3qqzmiqOfhCDuaAy0C62uRiow+
 QKp62br9fw0PzMUB0n67BmWL08wac99p5RXQgfrSH37GTLwgoMreqdXVN45trKPe3al3
 72UDLq3mwHh0ZfYvFafEUw3O8jz4D/rSbaIrYRp8ChDV6aVs+ePlmhhx0f3M7s9dJbI1
 TPbfsP9RArxjrym9B754oENuzu4JaiRd0eBlbAuEBii8GwoyGf8kghdr4LOXyj3rKB3s
 I6IQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGP1HJTdMjBk2AE8dIDMsjAW6SvnMmFrkdLmUVjHk07dXNxdaqCMMugXLOKhCxIUR7fPW9EMixMQBg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z80i8RqC7nP1i05zsdcoNe9oXmPubGkv3yXxTVUD7WJSBsxerwG
 bCrUXAHejTebgqPRDkWpHyvCI5LO8LvZQDpTFyZfZ7h7iQtdA3e9cDw=
X-Gm-Gg: AZFdTZcn0xVGmqOzCEcYqv2lssZQO9RA+HduA/GH7ReMTYmQTO9gz7g881XcHlMbmSc
 ZYkTs5VIuF3aBXsygBU6nW5+2fMX8Cdcm3YDbgv8tK/Gr+hxzFLaajsjN/7LXQ4xJ3Nk1REoWsj
 jZNE1bUNHD1jKUevi2T7bObm006+JAkUbaKmxNCPaErm7FVNBMqcXNRy2ysrpoijC65yEkdoslf
 q32rQIIC9dz1xEkxlOInA8kw3Ae9wVzMPnOOF4tYNz63JIlzarLwP+jX+aeDK9sq6xH9gYwi6fE
 1HD7UwuQrHTW2+5hdGFCD3/cibBUe8o2k/k7CstiMTSDCRxvaIuFpXkLeZdUfHQmqPXMQy6wL2H
 Vsi+sPn2dwovNTI5DYiFV16xD2Jme51+u6ahngtPYCJDM2Eg+622M5SFM8VQ78dB5u/TNZzZHcn
 rvyRxANZva7CYJb4+Yby0AScbZm/TqC9EZCU3Rxdd1P/yscHUKZK/WSME612WryS0wvHW3C+xfW
 zUDTpsNthMYWVezodhpJD6/v/HkxXMc0lJ6tNtWO2Ifq56XBH44TFXanWxBHgr+5E0IbarZ0iPN
 lSIvvtrnQRtYXc5RpGH5Y7KBdrpxSYnb0dtk9gFJVHJPMNpqsMx0/iqJzWyUIkwiPYyZ
X-Received: by 2002:a05:7300:f483:b0:384:e31e:3c58 with SMTP id
 5a478bee46e88-385714160f6mr39569718eec.33.1796238942422; 
 Wed, 02 Dec 2026 11:15:42 -0800 (PST)
Received: from localhost.localdomain
 ([2406:3003:2002:639c:f013:a857:4ef9:f8ab])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386f676c3ccsm43986270eec.12.2026.12.02.11.15.39
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 02 Dec 2026 11:15:42 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Cc: Yige Jiang <yigejiang86@gmail.com>, Jessica Zhang <jesszhan0024@gmail.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Sam Ravnborg <sam@ravnborg.org>,
 Tomi Valkeinen <tomi.valkeinen@ti.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] drm/panel: panel-dsi-cm: Fix double put of external backlight
Date: Thu,  3 Dec 2026 03:15:33 +0800
Message-ID: <20261202230210.3dd14d92d006.panel-dsi-cm@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 04 Dec 2026 07:59:46 +0000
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

dsicm_probe_of() obtains the external backlight with
devm_of_find_backlight(). The returned reference is released by
devm_backlight_release() when the panel driver detaches.

The probe error path and dsicm_remove() still call put_device() on
the external backlight as well. These calls survived the conversion
from of_find_backlight_by_node() and cause the same reference to be
dropped twice. This can free the backlight while its provider still
uses it, including during backlight_device_unregister().

Remove both explicit puts and leave the release to devres.

Fixes: 1efa9eff7b94 ("drm/omap: display: use devm_of_find_backlight")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Based on drm-misc-fixes-2026-11-27.
Compile-tested on next-20261104: arm64, GCC 14.2.0, W=1;
baseline and patched panel-dsi-cm.o built without warnings.
The driver source and code diff are unchanged from that build.
No hardware or runtime test was performed.

 drivers/gpu/drm/panel/panel-dsi-cm.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-dsi-cm.c b/drivers/gpu/drm/panel/panel-dsi-cm.c
index ae6e9ffc46cb49ddb53981815ad248953bb37fbb..499ee6a43d8eaa68358d6a9a59745e5b893f7240 100644
--- a/drivers/gpu/drm/panel/panel-dsi-cm.c
+++ b/drivers/gpu/drm/panel/panel-dsi-cm.c
@@ -571,9 +571,6 @@ err_dsi_attach:
 	drm_panel_remove(&ddata->panel);
 	sysfs_remove_group(&dsi->dev.kobj, &dsicm_attr_group);
 err_bl:
-	if (ddata->extbldev)
-		put_device(&ddata->extbldev->dev);
-
 	return r;
 }
 
@@ -588,9 +585,6 @@ static void dsicm_remove(struct mipi_dsi_device *dsi)
 	drm_panel_remove(&ddata->panel);
 
 	sysfs_remove_group(&dsi->dev.kobj, &dsicm_attr_group);
-
-	if (ddata->extbldev)
-		put_device(&ddata->extbldev->dev);
 }
 
 static const struct dsic_panel_data taal_data = {

base-commit: bf57105b00e32d37b666c029c8c6b8708391da20
