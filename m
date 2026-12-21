Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B446A606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 10:50:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=uQh8AsTd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD7EE10F54E;
	Mon, 21 Dec 2026 10:50:50 +0000 (UTC)
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com
 [209.85.208.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 68B3810F544
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 10:50:42 +0000 (UTC)
Received: by mail-ed1-f45.google.com with SMTP id
 4fb4d7f45d1cf-6b8a2518f7cso4217940a12.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 02:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1797850241; x=1798455041; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QrmCCkSuPIXpCXDIWMQ5d6kIYrTcaIsqlR2xaErlynA=;
 b=uQh8AsTdyPxyFpFm4f0ajDU8jGh0twrduP/GC/VYdTpZI1vxoTwLoqiqGd7ktR47Lx
 RUwE3tYVpgyBTm6iiuzRD43JWKzc7qK6SgoQToxV9rdpNR3vZrJfRcxKOA46zGsen5YW
 WTNUMWADnjHDtzUgsw7o8KCfAf7Gf7FGSDELLLwFiqUm2Lud26Jgo+tl+z/5V/RpQQgJ
 duiv8wtE54qWgr+JAgazyz1Ox58Pc+SgRE+na0DJOcYiDAr5yvozac6mbLGrF5l+Yowp
 DbSfPG6hoMn4ZoY/SzXWyL5xUVxqQj7GqJK5urWkoswtprnPMUupRkwNVz7sPdRuPTd2
 AnMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797850241; x=1798455041;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QrmCCkSuPIXpCXDIWMQ5d6kIYrTcaIsqlR2xaErlynA=;
 b=ZA8gM/6SgcFIJ6ABxBi4MKubG0/+ReD6RmRyxOKFlc8a0af6zvIVCtP5sl5/M6VjLG
 QBq46bBGkhP6PuCqsooOx48wXful3SQtfN/VByPc4reivYniRqC03iaIiNmunX8n65Vm
 8/LGsoOh0lXzm+hP+hTibDIlXjaQ68IdvfgkJrQgQRIJLj1d5tMMONOJlPY0+xJYS2Ig
 9Qbg1912Pef4KA5l0LZKwd1lG3tdf6SpWnQbMbXbZtETP8hM1b5/Xg7ySJnOJpJDVzcx
 PYa5vXmmWOug9YmdtZIzVJ3PsWIOQ1rfX2gnYzrYoGmCNqkDowlwAXylZnm2naaFhDIG
 DxPg==
X-Gm-Message-State: AB4q+uGGcqxkhRW0XE0AyAyylkdUWZAj6CMicgYk1Eo7qVvh++72HxkS
 Go8Y7PDS2QPC83yz6dqUVmvR5zexg5hXXspLYHI5TCv4YIxZXAkddxe2RZfzMgRnvj0=
X-Gm-Gg: AZFdTZc1YpSoxGhJn1ARxlKui9n+IYpEuvDPOgbcJHPkI1bIOstZpDK5WqPkwncqqwG
 j0gtdG46U1ZRGMCOo9OK4Wx6UlyILc3xOvF0NbTDvpPXDB6DsroQib7hINmTFtF67xhjM8rXVlR
 6q67J8cGWz7Rgx8MiHjOOEs/tM3YeSpeigYapqcjqo74JdsJ8HsWGf06I9zXzVbD+bkZzFTHi97
 yf32ko6zC2Uc8q8aYjZhY1IRpE7UQ472P9PK2s2KVdPCJh8pYcjAgPEgCtxp6pyyllnN1N4rW9h
 tWCDebjQK1g7ulh2TsEO522cHaW4nvxLAfGNQe9v2WLMjh6fwLDdB8EP8fHhsjCfYcYFp6W68Bq
 /7Xa2ReOWjC3t0chZxAu2eDULA5Zl0FvvRUAn30ruSlbS2pJrzCtQql5wgirVSaPOmIfZ8ifGh8
 CPSOLPaZ+piaW+8D0Jhm9WfZSkyO+COJuvNV0k8QMTyGZFEx/MKe1sOoMFWxA1SuXjgkKP1eTbn
 dXjec+LpB2fqMJ1akJumLrHUOkNK1BRHj8MyM7RaCXtF0pyfude15N/IMRS5hZpwY7fyzNRJNpt
 HrA+jTOPYHi1MzXjC1AmnAOp1fiX9xCJYZfPze/4bbjxWFEfWY/TDZ27vdfpypmQWe9OUSsFvkZ
 axiTeCocH2OKM4Hz5VMQ3vGDXZiuH9j4=
X-Received: by 2002:a05:6402:280d:b0:6bb:bf76:37a0 with SMTP id
 4fb4d7f45d1cf-6ce64e62053mr3505333a12.32.1797850240686; 
 Mon, 21 Dec 2026 02:50:40 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae.
 [86.98.194.229]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6d02e5279d1sm866941a12.25.2026.12.21.02.50.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 02:50:40 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 21 Dec 2026 14:50:25 +0400
Subject: [PATCH 2/3] drm/tests: edid: Add an EDID with 600MHz TMDS but no SCDC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-hdmi-scdc-max-rate-v1-2-d0c2a13cb690@flipper.net>
References: <20261221-hdmi-scdc-max-rate-v1-0-d0c2a13cb690@flipper.net>
In-Reply-To: <20261221-hdmi-scdc-max-rate-v1-0-d0c2a13cb690@flipper.net>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7619; i=alchark@flipper.net;
 h=from:subject:message-id; bh=j8/PdCO3iju7Lout2e07unzJm1v86RUDvXNa7jpq8ZE=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRrstRubV59Xe3Cl6INHUmlTVo9W5gNTvFyWORkf6xe7
 W/q/Sa0YyILgxgXg6WYIsvcb0tspxrxzdrl4fEVZg4rE8gQaZEGBiBgYeDLTcwrNdIx0jPVNtQz
 NNIx1jFi4OIUgKmWYWdkmLRiu6hBgnRxaJML06dZ3gF1+nILDF1//Ok4c+XAOcVFLYwMd5zk4y5
 F9yx+8oTN9E5K8+q8l0rrrrs4JHI/5KrhncXGBgA=
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some sinks advertise a Max_TMDS_Character_Rate above 340MHz in their
HDMI Forum VSDB while leaving SCDC_Present clear, so a source may not
set up the scrambling such rates require. Add an EDID with the VSDBs and
preferred mode of one of them, the Acer V277U, plus a 3840x2160@60Hz
mode, so the HDMI state helper tests can check that such rates are never
selected.

Its preferred 2560x1440@75Hz mode fits below 340MHz only at 8 bpc, so
the atomic check has to fall back from 10 bpc, and the 3840x2160@60Hz
mode needs 594MHz at any bpc, so mode validation has to drop it.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/gpu/drm/tests/drm_kunit_edid.c | 126 +++++++++++++++++++++++++++++++++
 drivers/gpu/drm/tests/drm_kunit_edid.h |   1 +
 2 files changed, 127 insertions(+)

diff --git a/drivers/gpu/drm/tests/drm_kunit_edid.c b/drivers/gpu/drm/tests/drm_kunit_edid.c
index c807ae0d9faa..d5bdd6132c33 100644
--- a/drivers/gpu/drm/tests/drm_kunit_edid.c
+++ b/drivers/gpu/drm/tests/drm_kunit_edid.c
@@ -990,6 +990,132 @@ const unsigned char test_edid_hdmi_4k_rgb_yuv420_dc_max_340mhz[] = {
 };
 EXPORT_SYMBOL(test_edid_hdmi_4k_rgb_yuv420_dc_max_340mhz);
 
+/*
+ * Preferred:      2560x1440@75Hz with RGB
+ * Max resolution: 3840x2160@60Hz with RGB
+ * Max BPC:        10
+ * Max TMDS clock: 300 MHz in the HDMI VSDB, 600 MHz in the HDMI Forum VSDB
+ *
+ * The HDMI Forum VSDB leaves SCDC_Present clear, so the source may not use
+ * SCDC, hence scrambling, which puts rates above 340 MHz out of reach. The
+ * VSDBs and the preferred mode follow the Acer V277U; the 3840x2160@60Hz
+ * mode is added as one that needs such a rate even at 8 bpc.
+ *
+ * edid-decode (hex):
+ *
+ * 00 ff ff ff ff ff ff 00 31 d8 35 00 00 00 00 00
+ * 00 23 01 03 80 3c 22 78 0f ee 91 a3 54 4c 99 26
+ * 0f 50 54 20 00 00 01 01 01 01 01 01 01 01 01 01
+ * 01 01 01 01 01 01 f0 73 00 a0 a0 a0 0f 50 30 20
+ * 35 00 58 54 21 00 00 1a 00 00 00 fc 00 54 65 73
+ * 74 20 45 44 49 44 0a 20 20 20 00 00 00 fd 00 18
+ * 55 18 87 3c 00 0a 20 20 20 20 20 20 00 00 00 10
+ * 00 00 00 00 00 00 00 00 00 00 00 00 00 00 01 6e
+ *
+ * 02 03 19 80 41 61 e2 00 ca 67 03 0c 00 10 00 10
+ * 3c 67 d8 5d c4 01 78 00 00 00 00 00 00 00 00 00
+ * 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
+ * 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
+ * 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
+ * 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
+ * 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
+ * 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 69
+ *
+ * ----------------
+ *
+ * Block 0, Base EDID:
+ *   EDID Structure Version & Revision: 1.3
+ *   Vendor & Product Identification:
+ *     Manufacturer: LNX
+ *     Model: 53
+ *     Made in: 2025
+ *   Basic Display Parameters & Features:
+ *     Digital display
+ *     Maximum image size: 60 cm x 34 cm
+ *     Gamma: 2.20
+ *     RGB color display
+ *     Default (sRGB) color space is primary color space
+ *     First detailed timing is the preferred timing
+ *     Supports GTF timings within operating range
+ *   Color Characteristics:
+ *     Red  : 0.6396, 0.3300
+ *     Green: 0.2998, 0.5996
+ *     Blue : 0.1503, 0.0595
+ *     White: 0.3125, 0.3291
+ *   Established Timings I & II:
+ *     DMT 0x04:   640x480    59.940476 Hz   4:3     31.469 kHz     25.175000 MHz
+ *   Standard Timings: none
+ *   Detailed Timing Descriptors:
+ *     DTD 1:  2560x1440   74.994946 Hz  16:9    109.118 kHz    296.800000 MHz (600 mm x 340 mm)
+ *                  Hfront   48 Hsync  32 Hback   80 Hpol P
+ *                  Vfront    3 Vsync   5 Vback    7 Vpol N
+ *     Display Product Name: 'Test EDID'
+ *     Display Range Limits:
+ *       Monitor ranges (GTF): 24-85 Hz V, 24-135 kHz H, max dotclock 600 MHz
+ *     Dummy Descriptor:
+ *   Extension blocks: 1
+ * Checksum: 0x6e
+ *
+ * ----------------
+ *
+ * Block 1, CTA-861 Extension Block:
+ *   Revision: 3
+ *   Underscans IT Video Formats by default
+ *   Native detailed modes: 0
+ *   Video Data Block:
+ *     VIC  97:  3840x2160   60.000000 Hz  16:9    135.000 kHz    594.000000 MHz
+ *   Video Capability Data Block:
+ *     YCbCr quantization: Selectable (via AVI YQ)
+ *     RGB quantization: Selectable (via AVI Q)
+ *     PT scan behavior: No Data
+ *     IT scan behavior: Always Underscanned
+ *     CE scan behavior: Always Underscanned
+ *   Vendor-Specific Data Block (HDMI), OUI 00-0C-03:
+ *     Source physical address: 1.0.0.0
+ *     DC_30bit
+ *     Maximum TMDS clock: 300 MHz
+ *   Vendor-Specific Data Block (HDMI Forum), OUI C4-5D-D8:
+ *     Version: 1
+ *     Maximum TMDS Character Rate: 600 MHz
+ * Checksum: 0x69  Unused space in Extension Block: 102 bytes
+ *
+ * ----------------
+ *
+ * edid-decode 1.32.0
+ *
+ * Warnings:
+ *
+ * Block 1, CTA-861 Extension Block:
+ *   Video Data Block: VIC 97 and the first DTD are not identical. Is this intended?
+ *
+ * EDID conformity: PASS
+ */
+const unsigned char test_edid_hdmi_4k_rgb_dc_max_600mhz_no_scdc[] = {
+	0x00, 0xff, 0xff, 0xff, 0xff, 0xff, 0xff, 0x00, 0x31, 0xd8, 0x35, 0x00,
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x23, 0x01, 0x03, 0x80, 0x3c, 0x22, 0x78,
+	0x0f, 0xee, 0x91, 0xa3, 0x54, 0x4c, 0x99, 0x26, 0x0f, 0x50, 0x54, 0x20,
+	0x00, 0x00, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0x01,
+	0x01, 0x01, 0x01, 0x01, 0x01, 0x01, 0xf0, 0x73, 0x00, 0xa0, 0xa0, 0xa0,
+	0x0f, 0x50, 0x30, 0x20, 0x35, 0x00, 0x58, 0x54, 0x21, 0x00, 0x00, 0x1a,
+	0x00, 0x00, 0x00, 0xfc, 0x00, 0x54, 0x65, 0x73, 0x74, 0x20, 0x45, 0x44,
+	0x49, 0x44, 0x0a, 0x20, 0x20, 0x20, 0x00, 0x00, 0x00, 0xfd, 0x00, 0x18,
+	0x55, 0x18, 0x87, 0x3c, 0x00, 0x0a, 0x20, 0x20, 0x20, 0x20, 0x20, 0x20,
+	0x00, 0x00, 0x00, 0x10, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x01, 0x6e, 0x02, 0x03, 0x19, 0x80,
+	0x41, 0x61, 0xe2, 0x00, 0xca, 0x67, 0x03, 0x0c, 0x00, 0x10, 0x00, 0x10,
+	0x3c, 0x67, 0xd8, 0x5d, 0xc4, 0x01, 0x78, 0x00, 0x00, 0x00, 0x00, 0x00,
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
+	0x00, 0x00, 0x00, 0x69
+};
+EXPORT_SYMBOL(test_edid_hdmi_4k_rgb_dc_max_600mhz_no_scdc);
+
 MODULE_AUTHOR("Maxime Ripard <mripard@kernel.org>");
 MODULE_DESCRIPTION("EDID Definitions for KUnit tests");
 MODULE_LICENSE("GPL");
diff --git a/drivers/gpu/drm/tests/drm_kunit_edid.h b/drivers/gpu/drm/tests/drm_kunit_edid.h
index 28b4df93a555..dac0d83c8b14 100644
--- a/drivers/gpu/drm/tests/drm_kunit_edid.h
+++ b/drivers/gpu/drm/tests/drm_kunit_edid.h
@@ -12,5 +12,6 @@ extern const unsigned char test_edid_hdmi_1080p_rgb_yuv_dc_max_200mhz[256];
 extern const unsigned char test_edid_hdmi_1080p_rgb_yuv_dc_max_340mhz[256];
 extern const unsigned char test_edid_hdmi_1080p_rgb_yuv_4k_yuv420_dc_max_200mhz[256];
 extern const unsigned char test_edid_hdmi_4k_rgb_yuv420_dc_max_340mhz[256];
+extern const unsigned char test_edid_hdmi_4k_rgb_dc_max_600mhz_no_scdc[256];
 
 #endif // DRM_KUNIT_EDID_H_

-- 
2.56.1

