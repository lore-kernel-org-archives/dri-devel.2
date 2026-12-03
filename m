Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E49A4606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 05:10:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qWz/52/6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 559C310E195;
	Thu,  3 Dec 2026 05:10:32 +0000 (UTC)
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com
 [209.85.210.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8249F10E195
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 05:10:26 +0000 (UTC)
Received: by mail-pf1-f179.google.com with SMTP id
 d2e1a72fcca58-8b68e59ab33so10105523b3a.2
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 21:10:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796274626; x=1796879426; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YP2vyUqAkfLl9Sf294hNZeEN886zp7BDnFDh59ofuF0=;
 b=qWz/52/6bXOhJ8na2fAdrnKn2sLhrByM52mzS9No1S4KfOai8AGRQGel9vmjOY6U4q
 /c9r2HyK6gx/YbFV4YXGofe8BwmQpJoYW0PRGQJPFcP1dq46Z9lZIee2zYccYSxyANhJ
 AQuE4rZMMGmEvkZOutbQu0eMvpCvyCvkJVNxiH18T06+A+3Y4Bn5OwfoQ3U+MIoF4ols
 YRzMrszT2MOdDOyagpz21Ipva/7YKlSfBwaT4joB3MDAkONxi3n1EVkRSAn90h4mOnWB
 WofyYblSHUhhOCLSoBkIfP0N9oBWHFDNIeArGoeJYlaR+tknG3J12RFHRAdWOuQ/uPbx
 TjwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796274626; x=1796879426;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YP2vyUqAkfLl9Sf294hNZeEN886zp7BDnFDh59ofuF0=;
 b=QLG/L4aKhzy/0G9ILb6KBjeSaTtXvyQHADbSzoomqUEToMFckMu8iedE94YosUUr7r
 J7I17FvBqs5fSRkTxv25l0ENsIL1J4DGw4Nn28ZDrvAV2sQ73f6euyDzKJCqQHwTDz+1
 Uet/9CDZgKdHcF4+aGEXMAOTNNhN71REAgQdoyX/codDrFz/HiSuliDN6mODkPswdTXV
 iHHTEaAemwxgzdqEiFKlsj5eGeHy3FLRGP1CWhJfkkpJ214tkbG/2rudcnqxhuLye8bG
 kdVaYrECsV9i4D9JRH5L97/vrF39johLMGKz9cNpaGOFLxFMGVo31TT7FsLTwHduQLtw
 bo7Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHV1RRgauYjsnaYfdMpZjjwFZJvvjRksIRVNKT3ynNKPTrvM5X2n/d5ASLQ/De3F2hV7wr10H95a3M=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8hS4PTWZ5iMbUgvOpn2dAvWnQGZv30Xm6tya+Nmeh/gWaRCmUL
 wda7BAosyH++0DRns/m1WvfdjwOyCSRhM9i0op+RjZFDe+aaUAosV+ib
X-Gm-Gg: AZFdTZdxTHjGaBX3QDSPbGm2W9E4TG0ZvNTNMOU8WAu13A8JPJ2xKKfdc8HiW9tKEe9
 07AAbSpmBEyLavnAqssmdRbzGTC7nLv4sZEi8pSNfPpGiF+QShTyvYM/8nQr1GuzBsMKUBGI14h
 e5cQWhoTfk5yA4Kv5ooPoZv9q1v8YY3Pq9p88K9ojd6Ebe2AYapcsxdDFWOCcgmg2CtN2WYz1Ms
 0K0oMEGhyjPftPYPjCGtyew2ooAYgKSiIezHHEeQRWBR7Oy1pJelsVh4BFRgjTotiulyOj2HheB
 JJs1ZHwolQ3hFB41jtdTw2slJRaTldiPNH3uIPsEtdKSWxb6GYgEgHlbvoDqSXAqBWbLz73q4Ja
 kWTWA4SzXxdIstaW42nHbPpNEAruSnOKkHqM5Sq2K9CetqnoLb+/cGy0c2hXYi6wePQRSt0sYt2
 EerUXXPzenOT6kLrCO6JULS9DC+B5cIn1/hHLHkW/C4vXlwZ9zOkYNnlsPJv9xGse0mcDTHEYOM
 MnoUDkY1qld/lgD0GwXchwiKulEI5HWWuwqsujeTv+6czSFH7j5/hg+24ddqiJwbsZXkfVUxfqi
 9HHdRjljAq+eO3WY6kM8mfNfCxUxYlULjs9K9N1G82GzZ5RXMX7e66D2uHj8Vzcmwkk7CSDnCaC
 z2t4nsCVxMyDkG0MGHOIL90FtjL0Rn97e0O/9TYjr9Q==
X-Received: by 2002:a05:6a00:414e:b0:8bd:281a:5cb0 with SMTP id
 d2e1a72fcca58-8c8796a7bb0mr40531108b3a.6.1796274625970; 
 Wed, 02 Dec 2026 21:10:25 -0800 (PST)
Received: from NB150512.ADVANTECH.CORP (180-177-145-62.dynamic.kbronet.com.tw.
 [180.177.145.62]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c87077fe3fsm23721870b3a.4.2026.12.02.21.10.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:10:25 -0800 (PST)
From: Hsieh Hung-En <hungen3108@gmail.com>
To: neil.armstrong@linaro.org, jesszhan0024@gmail.com, dianders@chromium.org,
 akoskovich@pm.me, luca.weiss@fairphone.com
Cc: dmitry.baryshkov@oss.qualcomm.com, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com,
 simona@ffwll.ch, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Hsieh Hung-En <hungen3108@gmail.com>
Subject: [PATCH 2/3] drm/panel: novatek-nt37705: Use mipi_dsi_*_multi() in
 prepare()
Date: Thu,  3 Dec 2026 13:10:10 +0800
Message-ID: <20261203051011.447841-3-hungen3108@gmail.com>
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
 drivers/gpu/drm/panel/panel-novatek-nt37705.c | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-novatek-nt37705.c b/drivers/gpu/drm/panel/panel-novatek-nt37705.c
index a37bbd569ee5..55abc4034823 100644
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
@@ -213,20 +214,13 @@ static int nt37705_prepare(struct drm_panel *panel)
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
+	ret = dsi_ctx.accum_err;
+	if (ret)
 		goto err;
-	}
-
-	msleep(28); /* TODO: Is this panel-dependent? */
 
 	return 0;
 
-- 
2.43.0

