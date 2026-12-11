Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B410C606A327
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 16:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=nEgY4/QS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0835311351D;
	Fri, 11 Dec 2026 16:12:56 +0000 (UTC)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com
 [209.85.221.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 09A4711351E
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 16:12:49 +0000 (UTC)
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-48dee593f18so792013f8f.3
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 08:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1797005567; x=1797610367;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WDoJXBfzQDRzpNikvrTlz2m7wkRpTjCSiQKxUm/6BsE=;
 b=nEgY4/QSz8LyjAwS9mjoJNxl4f8Y+VW/BRQ2VLjnh7ENTcE5+DMDUfmewnRMMCnHc5
 YDg8ev5MFZj3S1nH/eJRP9+6/m2bTchH1TCVn4AB2iOpUBy5V1oW91xPRx4gMnOOq0Pm
 k4crFdcLKmsBUzsHFrgAXHwzg6aSRQp4je3w8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797005567; x=1797610367;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=WDoJXBfzQDRzpNikvrTlz2m7wkRpTjCSiQKxUm/6BsE=;
 b=oGaaxFrO7XRo98i8DkyY0yyHjwoHUuO2A6RwrWDeHvBtlB3p0V9EQp3CnjQuWmaADy
 KjSQHIvV6FqX8KXbVKc7m50uKXlx596JBSpaZl5e3wEjPxKWe5IsGdywFK//i4vP+okv
 kAXJVge07Ao6uueSNRU/9l6axWELmpRByF7fMO5Ka6KtfqB2DWFnruM/+127ipx1exuf
 x30cXnrkszlryihbaBTmQTT5SElwjSqfUjXg92evi0IRNulguMpMKOyEzqsj9/HZozLW
 OEl5sbhs84eaZm3F9V7vdbEpx456WDww6DnHT/FibYaK3liXOSnsd5+o0Q1uFPtgdf4/
 2h9g==
X-Forwarded-Encrypted: i=1;
 AL+hErFQT4q87/AFa/AtuS3ayOyjxMrn1OU5UA4XYufSLFIlivKhPXkEBEutVmpxL12cpLpGnDN5s5/Kl8E=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHU6z9qHBqfLiQegIWUkN/anCHNpjX10A69wQF53qtlU8uaWOVi
 PU+fL0nZakLwD8fWG44u/vD8yIrE34Tmb3H2iGZ4By0iNmrIecjQjG2Nq6xFJVVd57s=
X-Gm-Gg: AZFdTZe5VWxX0VCjvj9FEqJXU0aBBySrzZSQBkwUbjE6U/XomChP2dZoAQtmCNWDrZ8
 E9r8hzRKegOb/o8L0nQkqqNAiGR0QVhnbtYVZ1yntp7Me3faGxpor5LBwOBbrCss6aE1fPDqRyK
 Qjs0j9oqLhpJiQpFLoOukS9jvlYQuQcBXlclZt0d5LBKS/S3t+DxQ9flfoTCvk6uC8Vt+OrnO1r
 T/l7O/+anu2v5ZZyvyPS0TLkJHzMJl7QivXMCsHOmgREFrqmdh3690fW+cHQiy0F5yOrkZj2f86
 AVgvv/othuw/MkmQ9IkNEdXlwvCi1ScB2POIJCAHx2YxeX02x5FLi/EzVr0+XvdNaHPYlcTANjd
 zGcTzU07uz6HMcWWP1RmrtehPJoy/n6LL51ZfG2zgfcB/M6wWx+p0V8UQQiypr5l2mCXfBpVi+B
 nBTBDAZcGhayFe9XIjwgmuZIDNUpGoYHP01aUWrRTaT9zyrPg46XK42DcK+GN2IYVvR6NJ3eo67
 xPnfTS3gefIa60RKJcOrW3Aa5LcEiOMfca6Hr4PYox//pMZe6L/Bu7nEnQV4nxOg7eJWR2TbXvX
 7lCI0uCl68cq4rlJDbNA1tXZj54oyaxqPQZYOb35fb6qeLkktkJzWLiANczxQM9cXSwQBgaD9Ls
 qGUHTiY4nwXV7tgsRfpVanK6+GtJNYZ2yvR5jPtR8eJJVlrf1GZSHZwp8YLAt44rQ43Qm1XGfwN
 /3noLnvz3ZTjSm5HWpIEb+
X-Received: by 2002:a05:6000:2d12:b0:48e:60ed:b012 with SMTP id
 ffacd0b85a97d-4e33ffa05ddmr3986908f8f.57.1797005567239; 
 Fri, 11 Dec 2026 08:12:47 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-50-146.pool8288.interbusiness.it. [82.88.50.146])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e342348818sm6568922f8f.33.2026.12.11.08.12.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 08:12:46 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Yannick Fertre <yannick.fertre@foss.st.com>
Cc: Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>,
 Gabriel Fernandez <gabriel.fernandez@foss.st.com>,
 michael@amarulasolutions.com, linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 David Airlie <airlied@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Maxime Ripard <mripard@kernel.org>,
 Philippe Cornu <philippe.cornu@foss.st.com>,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-stm32@st-md-mailman.stormreply.com
Subject: [PATCH 2/2] drm/stm: ltdc: select the pixel clock source
Date: Fri, 11 Dec 2026 17:12:34 +0100
Message-ID: <20261211161237.1651668-3-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211161237.1651668-1-dario.binacchi@amarulasolutions.com>
References: <20261211161237.1651668-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On STM32MP235 and STM32MP255 the pixel clock is selected by the SYSCFG
mux referenced by the "ref" clock, whose reset value is the LVDS PHY
clock.

Select the LVDS PHY clock when the LTDC feeds the LVDS encoder, and the
LTDC kernel clock otherwise.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

 drivers/gpu/drm/stm/ltdc.c | 21 +++++++++++++++++++++
 drivers/gpu/drm/stm/ltdc.h |  1 +
 2 files changed, 22 insertions(+)

diff --git a/drivers/gpu/drm/stm/ltdc.c b/drivers/gpu/drm/stm/ltdc.c
index 5311e0b3e8dc..8da0d5e2c7d5 100644
--- a/drivers/gpu/drm/stm/ltdc.c
+++ b/drivers/gpu/drm/stm/ltdc.c
@@ -942,6 +942,20 @@ static void ltdc_crtc_mode_set_nofb(struct drm_crtc *crtc)
 			bus_formats = connector->display_info.bus_formats[0];
 	}
 
+	if (ldev->ref_clk) {
+		struct clk *parent = ldev->pixel_clk;
+
+		if (encoder && encoder->encoder_type == DRM_MODE_ENCODER_LVDS &&
+		    ldev->lvds_clk)
+			parent = ldev->lvds_clk;
+
+		ret = clk_set_parent(ldev->ref_clk, parent);
+		if (ret) {
+			drm_err(ddev, "Cannot set the pixel clock source: %d\n", ret);
+			return;
+		}
+	}
+
 	if (!pm_runtime_active(ddev->dev)) {
 		ret = pm_runtime_get_sync(ddev->dev);
 		if (ret) {
@@ -2005,6 +2019,13 @@ int ltdc_load(struct drm_device *ddev)
 	if (IS_ERR(ldev->lvds_clk))
 		ldev->lvds_clk = NULL;
 
+	ldev->ref_clk = devm_clk_get_optional(dev, "ref");
+	if (IS_ERR(ldev->ref_clk)) {
+		ret = dev_err_probe(dev, PTR_ERR(ldev->ref_clk),
+				    "Unable to get ref clock\n");
+		goto err;
+	}
+
 	rstc = devm_reset_control_get_exclusive(dev, NULL);
 
 	mutex_init(&ldev->err_lock);
diff --git a/drivers/gpu/drm/stm/ltdc.h b/drivers/gpu/drm/stm/ltdc.h
index 452352e645d7..b518f2a69a30 100644
--- a/drivers/gpu/drm/stm/ltdc.h
+++ b/drivers/gpu/drm/stm/ltdc.h
@@ -49,6 +49,7 @@ struct ltdc_device {
 	struct regmap *regmap;
 	struct clk *pixel_clk;	/* lcd pixel clock */
 	struct clk *lvds_clk;	/* lvds pixel clock */
+	struct clk *ref_clk;	/* pixel clock mux */
 	struct clk *bus_clk;	/* bus clock */
 	struct mutex err_lock;	/* protecting error_status */
 	struct ltdc_caps caps;
-- 
2.43.0

