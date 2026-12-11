Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2579606A690
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WvIzImj0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BEF281133DC;
	Fri, 11 Dec 2026 13:41:43 +0000 (UTC)
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com
 [209.85.218.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CDC7A1133F2
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 13:41:37 +0000 (UTC)
Received: by mail-ej1-f50.google.com with SMTP id
 a640c23a62f3a-c5588e01920so105748966b.0
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 05:41:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796996496; x=1797601296; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=I1BkrDs+HovYsgHM3nZ2gQpbCc0PGvvE+im9VACCnKE=;
 b=WvIzImj05+KyWx82ft/FgmVST31Yy8nzx0Z4DJWy7XfxckxhaqRx35L2ZALuEsYTc2
 3/pOHqwF2WRV41fncNAQy1Mxdzx2BToXX2r8XAgzkFIS39SgisO0v7tmxwYqEQYOCvvU
 TliMbnENDtCA0VON6hVJe/+pIwaawABoZaMGkFl6BbWfbU5wD+xjiIyN4LXd+BpBT40e
 jes+QwTYGh+qYZ9v1stFOnFqcqTx1mBgsXDEBtnGEAbMHYfzrVn5LqGgjJMXtLO2x68Q
 N+ujFW3CQXvZFXx+si/YZh/hgKXUxLShkjzpzNnxYgk8lfxkeB4CKSvB8HtXpmMA55Mk
 gNjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796996496; x=1797601296;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=I1BkrDs+HovYsgHM3nZ2gQpbCc0PGvvE+im9VACCnKE=;
 b=iyD6ivemjANFJ0U2ErzzWdqqG3WqBx/j/NwO/vFtwRbZjWNOieqMtyCemn/CJda1L5
 6YjLxN/Jh+N94ZAK+OJRFwCmeKAEAF4LeIeiu6mDQLxXs94Mbf7pUtsMEfwgNOzGkp1P
 /2FN2igvggt+tUr00XLqAPYbEA9EXUKlksVtxA43zuMa/I4JgHj4F1Yeo3FSWbiYmIOP
 2Nz8ZGLSsaP2A+snNjTTU/cSpyKh0p89M4oODBdRDaIVKwMHynD90A2NjPvOEfhgekN/
 FPE3e7ZUP9rBqdCzmLfCIROyivXDnInzg+RuCCnZL4VwyaKiJx4D9NMtxAHqeMHkuTHu
 GFOA==
X-Gm-Message-State: AB4q+uGGwg8NScBTnYujMaDp5yJZUY/pY6FyD/7HExjuWPBNHNv2rlhU
 OoNknZnP2gnOcw8xLQUduD7hNNRKiNCxD7TR5dzop6ghB5VBGeLnNLXv
X-Gm-Gg: AZFdTZd8bFC86x9RwEslpJg/8nVtwVFKAr3XaNzd878hNWJn2IvZ/ciyVkXperV/5Uc
 kjVCdloQzUPDK3NT3LMFNT8TvlRR2ygRXrb0fs7q5ohTdfZsPZ7gtbxvqHKvGOiGOOLjoppjQoX
 j1h74ldrDZ7o7iHpbgBfWWmDq4OZ2MSHhidvXcB/qJY5B/H1oCB/xxvODhNu+NFMFy9HT5s8TJV
 WDi+v4JBGZw3KVtueg63s8/KqHxmqVmHKAgqaQg9Bakl/+AAD0Bgoe8Ozecxkqrmi5UYq4N2R2u
 DAIAvdUfO5NftW9mpd/HMGYH+Vz4y1DiU2JLoXqknGySVQ4AwepPdTb5+WbpcYqENaf9wIQWPEy
 02+Gm4kl9J3qm8tEnk/xflhsAkOLmN9l6fyXYRMnwi6eOJNIROJ3Wi+JgdX6fq3QjwLSzCw48/u
 8fBevrVw2h43Sw+m2/Uw8yxAI1UdBmx//xl4QfNim/u9ZLOGrvJL9X+yMhNJDLyJsq3CLvhJj58
 m9FWdxW3ukvNZA+DSczvXXBTixfiltDaXIS1hi38ducACAXclQnqF1LTGoNfjOK7aLBMgFOXtjQ
 XN4BPneGSvE0XxFtSPTKBKUsTJ4floDhHhZ0NZ3dRMq8I1C90MXe8yucAtQqeITQHDTOLYcc/A3
 NYww5moRoBoHZlzWYx5lM63+r8XaQoXpS
X-Received: by 2002:a17:907:7b8a:b0:c55:45b4:e7b1 with SMTP id
 a640c23a62f3a-c55d6cfcda3mr131488666b.1.1796996495929; 
 Fri, 11 Dec 2026 05:41:35 -0800 (PST)
Received: from xeon ([188.163.112.48]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55d099315csm81613166b.47.2026.12.11.05.41.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 05:41:35 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 RESEND] drm/panel: panel-lg-ld070wx3: Add support for
 get_orientation() op
Date: Fri, 11 Dec 2026 15:41:26 +0200
Message-ID: <20261211134127.167532-1-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Implement the get_orientation() operation using a standard helper. The
Nvidia Tegra Note 7, which uses this panel, has it mounted with a
180-degree rotation, making this change essential for the device correct
work.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/gpu/drm/panel/panel-lg-ld070wx3.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-lg-ld070wx3.c b/drivers/gpu/drm/panel/panel-lg-ld070wx3.c
index 0280addb6500d..eed1dc1e1bc31 100644
--- a/drivers/gpu/drm/panel/panel-lg-ld070wx3.c
+++ b/drivers/gpu/drm/panel/panel-lg-ld070wx3.c
@@ -11,6 +11,7 @@
 #include <video/mipi_display.h>
 
 #include <drm/drm_mipi_dsi.h>
+#include <drm/drm_of.h>
 #include <drm/drm_modes.h>
 #include <drm/drm_panel.h>
 #include <drm/drm_probe_helper.h>
@@ -24,6 +25,7 @@ struct lg_ld070wx3 {
 	struct mipi_dsi_device *dsi;
 
 	struct regulator_bulk_data *supplies;
+	enum drm_panel_orientation orientation;
 };
 
 static inline struct lg_ld070wx3 *to_lg_ld070wx3(struct drm_panel *panel)
@@ -110,10 +112,18 @@ static int lg_ld070wx3_get_modes(struct drm_panel *panel,
 	return drm_connector_helper_get_modes_fixed(connector, &lg_ld070wx3_mode);
 }
 
+static enum drm_panel_orientation lg_ld070wx3_get_orientation(struct drm_panel *panel)
+{
+	struct lg_ld070wx3 *priv = to_lg_ld070wx3(panel);
+
+	return priv->orientation;
+}
+
 static const struct drm_panel_funcs lg_ld070wx3_panel_funcs = {
 	.prepare = lg_ld070wx3_prepare,
 	.unprepare = lg_ld070wx3_unprepare,
 	.get_modes = lg_ld070wx3_get_modes,
+	.get_orientation = lg_ld070wx3_get_orientation,
 };
 
 static int lg_ld070wx3_probe(struct mipi_dsi_device *dsi)
@@ -133,6 +143,10 @@ static int lg_ld070wx3_probe(struct mipi_dsi_device *dsi)
 	if (ret < 0)
 		return dev_err_probe(dev, ret, "failed to get supplies\n");
 
+	ret = drm_of_get_panel_orientation(dev->of_node, &priv->orientation);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to get orientation\n");
+
 	priv->dsi = dsi;
 	mipi_dsi_set_drvdata(dsi, priv);
 
-- 
2.53.0

