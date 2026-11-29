Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D92E606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:15:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MShfOH3X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 63D6810F196;
	Mon, 30 Nov 2026 15:15:31 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8511B10E8CA
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 13:00:40 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4a9be758734so6028627f8f.1
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 05:00:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795957239; x=1796562039; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QjmI6zkE2j6NZoQuJ8UorM+LHfYGCs9vC5zNyRQtru0=;
 b=MShfOH3XEgwXAMwMucDJqdHmNVKdZ1PVnfRNZCSM61BjXQQ95hrl2NswCv5TK0qAsW
 7jEiYMtYNgabV1YLG3uhabs2sQ0na8ooBi0szxcEGL+RjLMfdNE1ZazLDDse/yew8Y7T
 QvmkYYFm3SPDbsS5yUvRKlEiKl0rTntebRQUSDORZRKavgiKxbkrGAC1/VzoXyTdECI/
 2HwNPzx5Sb3vQXujCDB7HojbCzWatzqvWdofBqsND6+uayg51amGVbk5gYAZH5sXOR8b
 OM3Sv7WcD/m+cooVfznpSbRA23lSzAAadstPZhBnHu5agoyOCjDNMbYTkqn1FpxEakOF
 FRTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795957239; x=1796562039;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=QjmI6zkE2j6NZoQuJ8UorM+LHfYGCs9vC5zNyRQtru0=;
 b=snm/vBock6rkTjEQxNkvZmtK96rVE8vQq1UFKrT5YqjgCGr7evrhI9ZXVLWBY/Ym6C
 ZaxwqiLslj+ry3zt0lSd7NkK/TZnTj273R/KcYWweawq0WfZR5Cp9D6Y/jQdK8+7HyJz
 xdvTIqnNcpbafxRUtJUb1/mqy29ZI/fPyTDk1frggDF2Lyaqpg7VgwY48Q0+WUI5VO3v
 k7KU2iUgZQL9RR3cjY64xXQA7uCDd2t5uZJYzvyDh5c3VNB1N+FCFGCHzRYhQi4EtD5z
 1tnEBJvkcBKaOAaxcqaIPVo4PDeKjmwjeIWPNVK+ra3qUPBcotmsvc4iRigGv72wFcgx
 9LHw==
X-Forwarded-Encrypted: i=1;
 AL+hErHb1hKxEROE6J30P3zIiIPauLQqhIKZ1xEgklTVqwAckPJVMubmHLKgmtx8wkxsT/+drvjz23XEhbc=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/I+jwhW5rv3Da0HZWkQc4B4lWeXfj6l57ImFyVx9J2BhvqQ6Az
 foqPatuKTUxy49v/nkHF84RgxIVwt1kPA31whwNNf4wW79kkczUztMGJ
X-Gm-Gg: AZFdTZeeh0uiJXA8SEYO7Z2ek7YYdYhU+pOSN/hBGYGPxHWDx6KTCO9N1zDO2ipU6ha
 HFXsB0U1Qsca2CLRasZblMi3OZ3EpqUlNMLLltOsCe3TmzUoePvjiTcrR+6TJn9yIBIyxXghQAP
 i1Z4wp9Hs2Hb8lhk7St1GgKePCQT6SxZQl2HzzZE3+ECEjkC9eqdaNuPpKod83cJBJKyiIj9eNE
 cvzHpah0EUzYgrW4FpgWxTWyfrRbMyMkDy1lR12qup96BHFSaFaP+kBB2X1H9IBK1EqLqdTvlsK
 abmjfb1dTzJMVyN+rXHQxAkXMdVqTLTnngq03tTzhxzB1RscHzE7ImAu0NCvIoS1ReQm4+b1aHn
 Huro8SD+A0NHzIH5apYehot1rSbzm6F681JsMO34UAO2wvr2xwi8o5EM1FUzJdvwajUUwSmScHS
 UXZoeBHT6ihNiBquizaoIVhoDyAZc92PFCfPkiZxt+v6FhFt9wa4qcX4aaHbJ++xRxLWCW00+2K
 iD7ZjXj6xTjf++LblA9Ct0eyrDamfaHtF6F9LS4Jxb9jXTLKMocveDVUEWHjVku1TN+bJKdR2S2
 F0urGqAhn1e6k+DmpuuB5WZmxfmp/PG7pR5OGf3HPLVjXvDWtAi+bksSofzAnFlZhGWXl1b6ozK
 L/x5RChiEDYkp6483DTbY
X-Received: by 2002:a05:6000:4b1e:b0:48c:7143:610c with SMTP id
 ffacd0b85a97d-4abb2910b8fmr57195243f8f.36.1795957238844; 
 Sun, 29 Nov 2026 05:00:38 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de.
 [188.245.103.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2e6dsm56442101f8f.6.2026.11.29.05.00.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 05:00:38 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Stephan Gerhold <stephan@gerhold.net>,
 Michael Srba <Michael.Srba@seznam.cz>, dri-devel@lists.freedesktop.org,
 linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH 3/5] drm/panel: s6e88a0-ams452ef01: set prepare_prev_first
Date: Sun, 29 Nov 2026 16:00:24 +0300
Message-ID: <20261129130026.581466-4-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129130026.581466-1-vlwwwwww@gmail.com>
References: <20261129130026.581466-1-vlwwwwww@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_LOCAL_NOVOWEL,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Stephan Gerhold <stephan@gerhold.net>

This is needed to be able to send DSI commands when DRM_PANEL_BRIDGE is
used, because otherwise the DSI host is powered up after the panel
pre_enable() hook is called.

Signed-off-by: Stephan Gerhold <stephan@gerhold.net>
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c b/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
index 2178e03e4..a4063a5af 100644
--- a/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
+++ b/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
@@ -195,6 +195,7 @@ static int s6e88a0_ams452ef01_probe(struct mipi_dsi_device *dsi)
 	dsi->lanes = 2;
 	dsi->format = MIPI_DSI_FMT_RGB888;
 	dsi->mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_BURST;
+	ctx->panel.prepare_prev_first = true;
 
 	ret = devm_drm_panel_add(dev, &ctx->panel);
 	if (ret)
-- 
2.43.0

