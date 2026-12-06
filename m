Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B878B606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 05:24:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tqewIqAl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1DF2C10E45E;
	Sun,  6 Dec 2026 05:24:14 +0000 (UTC)
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com
 [209.85.214.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9DFB410E45E
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 05:24:08 +0000 (UTC)
Received: by mail-pl1-f171.google.com with SMTP id
 d9443c01a7336-2f05bc71e01so14403885ad.0
 for <dri-devel@lists.freedesktop.org>; Sat, 05 Dec 2026 21:24:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796534648; x=1797139448; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MVBp3AY1/OcbMPk1/R/q21Glok648Dfa22/zpXDxV0Y=;
 b=tqewIqAllmua73CAa7BZleyQwn7Xm6oBCl/YNHLvjuQ4z9A62egySHtZVywVFU7zTa
 ybMNsRVjk+/xjgo7UckvDFfdCYUYBEhNkk+vgqPFT53hd370jQk+apngZRVxZ+aep00m
 w2dntuqeOzKfjGm2RR71Z4rpKpNle2uVhgMDpBSeZ/iNW2bq8xgzyNRofDdHNK10TSYd
 Xw0/60G/o76/RcHAwn/ovWi7Xuxq7KzJFYOKOngjJMJoP7u0jwySmqvdW8uitzNYXDVq
 mExRxthnJWUiB5IqOrlXaAnYMTTOp6aRCP04AG/OtTKpjGe+jRXrpgPiDd58vkJf7Y6v
 vRYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796534648; x=1797139448;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=MVBp3AY1/OcbMPk1/R/q21Glok648Dfa22/zpXDxV0Y=;
 b=IC3og2arsyjiS+9/cNcrPd4UrERhS+yn7VXp6jqcS7oqH16TdjAaW9SsKqI2z4BNUP
 vgzVV4wi5GOG951eYdJqYTPhY0NJzG/IKYsLGIPLk68MoXkwxDj9Ve1UANce1yLFwRQZ
 fNDpN3wO0bjj6TItTsTHvsd21UsCsmTA6Fb3/lW+Yxx9/nihOwNIsndw5NuhIUI4rpKW
 YVn2nCNTNjlBEB502a45FBa3UaFrjo8y7daXGYE4hktBgJtFnpSn3QAeCRvmpNUR+W1J
 PaZHKJwR9tdlZZRM/PSPtcFfiNuQ5DSkbLxQ4NitT0Ji8QcNehnNYlRxGRNnLc5pkfq7
 E5ew==
X-Forwarded-Encrypted: i=1;
 AL+hErGJ8+pxJHLw+Az2pQ4XSDzAGL+qocdDPdEoN4A6cV73+qQ4KH9gaHx5adollmA9GrpvNW/mg/CtSCc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGvhQ7VxTTUcOJ9RR/sCrOvAeh3rzveBwIHnNJ/WEm3nBIQgkOm
 JjAkLjyMrcaufND3iGmXwUGBgjHvu68uqsLJXB06KeggslVZno/SHulu
X-Gm-Gg: AZFdTZcX6T4Qm3pCYy9lKr2JHtqztxVq7jYVllLMaLyn08xciIpRmJy21MzIhefPQF1
 yxQN4q9AxaWe9224aojeVdX4hrWZShpy8SdhySUS299efXzbMjNVYnxaXhIIlOEkuq+9qqOU8+O
 fRstwlytNualm4BdSkPcveUnQYlob4qvk/qp6cpqNKrq67knAJ0W/pmONcB6FAyYWRe1mVrCpLR
 ZeRL6QbhkyopMrdVAx+92bL+jLFKQyLeaAt7I7/nwwFDZPH3p1WuInv0zdnHOjE0/Cy11GsVJbW
 NU+5gXz9JTYU4ngzZQG1bFvUGVWAGygc0bLovGIlAtKQ3PVVdX6EJvwCVjat9tsyPJmZGOtlKDB
 bLubd0qxW2G1Ks9VipwERf6vpbx5qRdaegI67b49UqACPMeiOqITqSze3FzIfOXdKy3UstbP1+c
 r2C2H/Pj/ALkbO39mtiBy3d0Ass1+w8Glsu+nyyBHrsY7l18+5lhVPiCFAJTdA8zz2dpoUEefby
 qgO+IWhzPqw2gep2BPpm5fXNrDPhRa48IabgCBei5LmRvomRshNASfzHZlId2Y6uKQ8MLmqzr8c
 qiMP3GFtTEZyb/W2UcAN303SKO68XYb2N+QyUkKe5oKNkAgjkYKTnF/5yurRoh5TpI0hVerG9Pp
 dk4AvIJc0wOwb1gJlLwKke3UOZa0g3avVuhy3QCDV7iopnPNzBTZeZsoFPRA1+Pj/gQ5YkZMsUP
 Lr
X-Received: by 2002:a17:902:e946:b0:2e9:5175:2eb with SMTP id
 d9443c01a7336-2f1b9ffeb57mr64965415ad.1.1796534648027; 
 Sat, 05 Dec 2026 21:24:08 -0800 (PST)
Received: from NB150512.ADVANTECH.CORP
 (2001-b011-6c00-3d99-5949-ff2c-3381-93b7.dynamic-ip6.hinet.net.
 [2001:b011:6c00:3d99:5949:ff2c:3381:93b7])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b7941759sm33497645ad.51.2026.12.05.21.24.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 21:24:07 -0800 (PST)
From: Hsieh Hung-En <hungen3108@gmail.com>
To: neil.armstrong@linaro.org, jesszhan0024@gmail.com, dianders@chromium.org,
 akoskovich@pm.me, luca.weiss@fairphone.com
Cc: dmitry.baryshkov@oss.qualcomm.com, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Hsieh Hung-En <hungen3108@gmail.com>
Subject: [PATCH v2 2/3] drm/panel: novatek-nt37705: Use mipi_dsi_*_multi() in
 prepare()
Date: Sun,  6 Dec 2026 13:23:54 +0800
Message-ID: <20261206052355.259501-3-hungen3108@gmail.com>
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
nt37705_prepare() with mipi_dsi_picture_parameter_set_multi(), as
suggested in Documentation/gpu/todo.rst. Also convert the subsequent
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
 drivers/gpu/drm/panel/panel-novatek-nt37705.c | 21 +++++++------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-novatek-nt37705.c b/drivers/gpu/drm/panel/panel-novatek-nt37705.c
index a37bbd569ee5..bff1955581d9 100644
--- a/drivers/gpu/drm/panel/panel-novatek-nt37705.c
+++ b/drivers/gpu/drm/panel/panel-novatek-nt37705.c
@@ -194,6 +194,7 @@ static int nt37705_off(struct nt37705_panel *ctx)
 static int nt37705_prepare(struct drm_panel *panel)
 {
 	struct nt37705_panel *ctx = to_nt37705_panel(panel);
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
 	struct device *dev = &ctx->dsi->dev;
 	struct drm_dsc_picture_parameter_set pps;
 	int ret;
@@ -213,22 +214,14 @@ static int nt37705_prepare(struct drm_panel *panel)
 	}
 
 	drm_dsc_pps_payload_pack(&pps, &ctx->dsc);
+	mipi_dsi_picture_parameter_set_multi(&dsi_ctx, &pps);
+	mipi_dsi_compression_mode_multi(&dsi_ctx, true);
+	mipi_dsi_msleep(&dsi_ctx, 28); /* TODO: Is this panel-dependent? */
 
-	ret = mipi_dsi_picture_parameter_set(ctx->dsi, &pps);
-	if (ret < 0) {
-		dev_err(panel->dev, "failed to transmit PPS: %d\n", ret);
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
 
-	msleep(28); /* TODO: Is this panel-dependent? */
-
-	return 0;
+	ret = dsi_ctx.accum_err;
 
 err:
 	gpiod_set_value_cansleep(ctx->reset_gpio, 1);
-- 
2.43.0

