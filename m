Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65DC5606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:43:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Y/9mchKP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B87B410FBA7;
	Tue,  8 Dec 2026 15:43:17 +0000 (UTC)
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com
 [209.85.221.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E3E410E4AD
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 09:28:16 +0000 (UTC)
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so2312898f8f.1
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 01:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796635695; x=1797240495;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Qk+qNf+sfd42Ue8D9ZPng6XeItWvZkGToEFyTrvQzMw=;
 b=Y/9mchKPJBiDP2c+2SJilLd04j0HMxUU7MmtRosHwVdzLJ9i6gMLtK+lFZv3Isb7K3
 2PnmEEmpvkta3N+Gxy6lkROsoQ2V7Wcu4BzwhC5wgzfNnPnWyhEw09qvysUle8deLulX
 YMtOC0k+0a5jz7Are8JfGBKzCjWr6KYgHkbS3WzOAUPe50UKfT+LpYQworrnMoXImhE1
 hnTIYy462FZ4VxXfGSG8W7o5oETqTIuPSGW1FAuUE2nmhC3fa1r/8KIFbutnkFUEzj+A
 b0JGdaJBphn6HR8zyaM8TRWeE7FPs6d5Z1FTL0sqkMlwLiAAu1ZcnEb+BAXaadYFwmWc
 IcWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796635695; x=1797240495;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Qk+qNf+sfd42Ue8D9ZPng6XeItWvZkGToEFyTrvQzMw=;
 b=bOsMMrZvU3TryXyjVaOQhDWGtUCtnZtzhIjBf3tbHyt/Ki+7mXkZL8pwRECrIfp+lX
 bqBkmpx8yQUb/EKM58WB1dBA3vr3dh1iHfQWwewNJ+V7ykwWk6C90e/PqmM0HyAsVzPj
 I6UrWB9xGMC1PGVbjgvZ/K/WmShpkAphG3Oe5/VipFP7Nor5W2IUTUkiwuSD9yiWdrhP
 3tTnnJA0KERCPGuEKB14TBTOgP333iU+HbNm/ofdGtXfGjC2rhhe0YsAdtu9XGdjFJyZ
 8ekx/EtHVWAivfyaikKDDRrX2oTR55/1l0U5Ps8XvY3OELUzMTCwXPgJHN0MQ1WBPVBJ
 yI1Q==
X-Gm-Message-State: AB4q+uGDA/AdM9v7sNeH8EW4ODbcnOS6RowtIRlA/+aDhFquKbOFAEh7
 LAcsIoJE7Lcs4jZLHJLC9vx90Ul6UEcGw0QReG6ZSWNcqLyCDQPxSFVwOxxbob4kqeM=
X-Gm-Gg: AZFdTZeEBR3t16jtGTnOS2XrjbFE11lZTyIZH4hSTvV9YZuc6x2b33McHX72+s5/D1n
 o/b2g+o19+z/RVYGMLW25K8Qz2pbuMNYSVaKG4Fhe4etghO7Ce0xEQ0WzERkOYclOclzAtJX2P1
 G9GIviKyM00+0DlL3TMh2iPsb5WwROpx2gkP1iEVj9GdrzWP987xNP9FPoaCjd+N35nbM9JojUq
 +q9kTRIJDPO5fsnQ9/3u8A438himORnpM3gh6aQtEPmqguRiejUyr1v/RsgAnh0Xk9nUUTceswX
 DVRHw6hSTtEKLSHyJfmcqvbKhDudBFYMGknZuuMRdKq5RTwYL0hm4unmDpCqZXV4SBT1ABS9ZMM
 HFex3QrfZIox9x85nMeh8rqS2IcDSzxF7olg5+52ap8W6/iemh603GfM8+pOGDtyzv1mESqKKWr
 DLDw89h2cr5QbZzThEvHEMyeVLBpuHISA4wXMRSRTG2TVHChv8LuFHDrr5MXdFh0/EcWxbARsrT
 Ra4fH8Rl5wO6XTBtDeMuZFVyxb58CH4fOeeCFOjTha2oIHNZPx+n2klJp6vlRnGncPmdArglNNq
 oL5jU7vxofYOieQpvqholZvAMR06cUBeAc9/aiXo+gTh8uP95qsWu+cyzozlIZtB3ugIdYyug75
 hyb8RLtbV8Ap+SzzpMmbrz0eCjFtLaAA=
X-Received: by 2002:a05:6000:480f:b0:48e:5550:c64c with SMTP id
 ffacd0b85a97d-4d1e8db799bmr20845843f8f.14.1796635694847; 
 Mon, 07 Dec 2026 01:28:14 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net.
 [83.150.40.162]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d172e41e27sm21632310f8f.21.2026.12.07.01.28.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 01:28:14 -0800 (PST)
From: Frank Obergfell <frank.obergfell@bytesatwork.ch>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 =?UTF-8?q?Stephan=20D=C3=BCnner?= <stephan.duenner@bytesatwork.ch>,
 Frank Obergfell <frank.obergfell@bytesatwork.ch>
Subject: [PATCH v2 2/2] drm/panel: simple: Add Youritech ET050WV05 panel
Date: Mon,  7 Dec 2026 10:27:56 +0100
Message-ID: <20261207092756.415080-3-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207092756.415080-1-frank.obergfell@bytesatwork.ch>
References: <Message-ID-deines-v1-0/2-Cover-Letters>
 <20261207092756.415080-1-frank.obergfell@bytesatwork.ch>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:14 +0000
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Stephan Dünner <stephan.duenner@bytesatwork.ch>

Add Youritech ET050WV05 5" WVGA (800x480) LVDS TFT LCD panel.

Signed-off-by: Stephan Dünner <stephan.duenner@bytesatwork.ch>
Signed-off-by: Frank Obergfell <frank.obergfell@bytesatwork.ch>
---
 drivers/gpu/drm/panel/panel-simple.c | 31 ++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-simple.c b/drivers/gpu/drm/panel/panel-simple.c
index fe93f59c1d8e..8eae8bb65e49 100644
--- a/drivers/gpu/drm/panel/panel-simple.c
+++ b/drivers/gpu/drm/panel/panel-simple.c
@@ -5695,6 +5695,34 @@ static const struct panel_desc arm_rtsm = {
 	.bus_format = MEDIA_BUS_FMT_RGB888_1X24,
 };
 
+static const struct drm_display_mode youritech_et050wv05_ct_mode = {
+	.clock = 25000,
+	.hdisplay = 800,
+	.hsync_start = 800 + 8,
+	.hsync_end = 800 + 8 + 8,
+	.htotal = 800 + 8 + 8 + 4,
+	.vdisplay = 480,
+	.vsync_start = 480 + 8,
+	.vsync_end = 480 + 8 + 8,
+	.vtotal = 480 + 8 + 8 + 4,
+};
+
+static const struct panel_desc youritech_et050wv05_ct = {
+	.modes = &youritech_et050wv05_ct_mode,
+	.bpc = 8,
+	.num_modes = 1,
+	.size = {
+		.width = 108,
+		.height = 64,
+	},
+	.delay = {
+		.prepare = 50,
+		.disable = 50,
+	},
+	.bus_format = MEDIA_BUS_FMT_RGB888_1X7X4_SPWG,
+	.connector_type = DRM_MODE_CONNECTOR_LVDS,
+};
+
 static const struct of_device_id platform_of_match[] = {
 	{
 		.compatible = "ampire,am-1280800n3tzqw-t00h",
@@ -6284,6 +6312,9 @@ static const struct of_device_id platform_of_match[] = {
 	}, {
 		.compatible = "microchip,ac69t88a",
 		.data = &mchp_ac69t88a,
+	}, {
+		.compatible = "youritech,et050wv05",
+		.data = &youritech_et050wv05_ct,
 	}, {
 		/* Must be the last entry */
 		.compatible = "panel-dpi",
-- 
2.47.3

