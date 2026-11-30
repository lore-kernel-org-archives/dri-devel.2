Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27275606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 07:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cCaheU12
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 45E0310F51E;
	Tue,  1 Dec 2026 07:59:48 +0000 (UTC)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com
 [209.85.128.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 07F1010E48F
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 21:58:54 +0000 (UTC)
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4a5177d78c7so113825645e9.2
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 13:58:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796075932; x=1796680732;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4lByjGfgGJD8TeXXQbaH/P7qjauJAm+FZj1WAAvzD/E=;
 b=cCaheU12AFHzyQo/por+lSt6WhcpDGCYLhh+5MCRKvYdrQLZSjtOzUZ6N6g5oe15Y2
 aY0aW0NUH+jzLftBNi5r0rYfxqxFXzhNeYml9iBRGpbRNDVeSrQyl3jPQBXOowINEcSG
 MGW4YsXFpNwe29RlAxf+sM67TioQBy7cPZmjLh5KTsePC+9EhPdSVVW4QUNlO6KkavrO
 6O8lnx1XNRS2sBEjTfzxsgOPKTN2GXXqgpxHz2/hZo/FTxmgutWu6jQi7CwhBl7CGTen
 cH6PHzqhG+VwWg7JUFtO9S5AyHhThURZrsdKjRyWt5EGX2xQEaio21wYL56MmkDrzJkn
 rGVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796075932; x=1796680732;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4lByjGfgGJD8TeXXQbaH/P7qjauJAm+FZj1WAAvzD/E=;
 b=YV8ncXhRP5/XUGnoZys2yajmbDfSNkQOfJTGYmjy66FqYcPIKeYZBga6uyEo2tEeCq
 0CFV/piBV4rx+9TfHjAprJcHsQhMCJ5WuQP257J6pv1fpIWIw4uvqAizjFaExjQ6CvHo
 R1pXXSEVrYjiMgL8UdDBMzLvV+lKp/oDe4kUtOvqORlhRyQK081xsmxeKrzAHlg3+6z8
 Wyo2vG28ytYPfCZXNBAyj/VDGRQ+PTuYm6kU0dAiwQZxuoHilDKyabC6BFUvOM6fApU+
 kdJpuTzSCDDwVRgAxRsFHt8aLQU2uRP/setfDypCkeLMApeU2+6TOrJ9ulsEryFsUhEa
 glRw==
X-Gm-Message-State: APuU4Z+OQMuTCASmMGa4yEMt+5aQiPBVOuo0F6/y+wc79hnQJrPOVCu1
 V4Xcz5VmNZGg/AEzHiXE964QUs+rs/vAZt8N8a6MUZKZszH5hA53jWng9/lrHP/NaFw=
X-Gm-Gg: AZFdTZeUjxxhpsCQ6XQRjSCnFKn14Dffzg5ENntwnqx9Er099EyBlJWVIg/1soLj73v
 oLOtJak2vQsr12x6Fdeg4o1QoF+1SOAn1fj0Kygwb4sVnt8ZF/XyRG7j1wkX71kecdHmN1ghmM1
 K0dYHMTEBMUpSkKwY5YvfURm2e2vMhwFRNWxTxQC6Lgd+ns2NPIya9mpB8cAxoWuMdaYHYVwlFv
 orTQuz05z8/GJxvNnyAK4rDdBuNFLhX3XKj8aF9FNPNDtb2ss9YIRroVhQf53zkmoAr2ISciIKL
 58mqjCekR5pOd0t27IH3bdq24ywaKMD+5PH/DpVKV4QLx9N2uBDNIzEJnIEZTgVMNg74xxZCLkj
 YD0T4VOGl/pEGk7KwMHewejnMnVm4rnmbuaVNKQwGYDaAzuJn3+1XHk6nNb6l4EreNGkeKKiO61
 mrVnLkCzTeZSljlVeQfDNnBZAwn6/H0y5oaj0tSsiuk/91FIRqUauN64x8eCOHtnWTK75N1Vs32
 eVMzpo5pzC1+rkrcznZau4iV8aACoR3tfgv3B8/BgyRbwFLIdq7NyhEJ9BEbUBmbZSpA/xLaPxV
 NtWLyd8bgZGNv6iKBN1lyg3O9ec7ox8lbHbPD9RViUQvuWmmIGE=
X-Received: by 2002:a05:600c:4f4a:b0:4bb:6752:8413 with SMTP id
 5b1f17b1804b1-4bb8880015bmr792592955e9.8.1796075932490; 
 Mon, 30 Nov 2026 13:58:52 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b9add26sm67416090f8f.44.2026.11.30.13.58.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 13:58:52 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 30 Nov 2026 22:57:53 +0100
Subject: [PATCH 4/8] drm/meson: parameterize the G12A OSD color matrix
 setup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-meson-g12a-osd2-v1-4-aa982300c20e@baylibre.com>
References: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
In-Reply-To: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796075927; l=3396;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=nP4XiTqkVowSUHM2M9PawbcojuKvnDGv356z1lqm8xY=;
 b=0bOhv6YCmH/SSCSdjmejcUxSrafaOWZzMhn6tAed4loGd8+mGKE78bjPjjcBiZTihxso3FuJf
 nK1ouWTEuqtBGmQvUyVSrqrQseL75XSYG5gJfMIBy/nyNZOWSCTOw4I
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-Mailman-Approved-At: Tue, 01 Dec 2026 07:59:46 +0000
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The OSD wrap matrices have the same register layout at different bases.
Select the base by OSD index so both RGB planes can share the CSC setup.

Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_viu.c | 32 ++++++++++++++++----------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_viu.c b/drivers/gpu/drm/meson/meson_viu.c
index 2716d970fe8c..eb6a6f44cb2d 100644
--- a/drivers/gpu/drm/meson/meson_viu.c
+++ b/drivers/gpu/drm/meson/meson_viu.c
@@ -78,32 +78,33 @@ static int eotf_bypass_coeff[EOTF_COEFF_SIZE] = {
 	EOTF_COEFF_RIGHTSHIFT /* right shift */
 };
 
-static void meson_viu_set_g12a_osd1_matrix(struct meson_drm *priv,
-					   int *m, bool csc_on)
+static void meson_viu_set_g12a_osd_matrix(struct meson_drm *priv,
+					  unsigned int index, int *m)
 {
-	/* VPP WRAP OSD1 matrix */
+	u32 offset = index * (VPP_WRAP_OSD2_MATRIX_COEF00_01 -
+			      VPP_WRAP_OSD1_MATRIX_COEF00_01);
 	writel(((m[0] & 0xfff) << 16) | (m[1] & 0xfff),
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET0_1));
+		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET0_1 + offset));
 	writel(m[2] & 0xfff,
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET2));
+		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET2 + offset));
 	writel(((m[3] & 0x1fff) << 16) | (m[4] & 0x1fff),
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF00_01));
+		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF00_01 + offset));
 	writel(((m[5] & 0x1fff) << 16) | (m[6] & 0x1fff),
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF02_10));
+		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF02_10 + offset));
 	writel(((m[7] & 0x1fff) << 16) | (m[8] & 0x1fff),
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF11_12));
+		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF11_12 + offset));
 	writel(((m[9] & 0x1fff) << 16) | (m[10] & 0x1fff),
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF20_21));
+		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF20_21 + offset));
 	writel((m[11] & 0x1fff),
-		priv->io_base +	_REG(VPP_WRAP_OSD1_MATRIX_COEF22));
+		priv->io_base +	_REG(VPP_WRAP_OSD1_MATRIX_COEF22 + offset));
 
 	writel(((m[18] & 0xfff) << 16) | (m[19] & 0xfff),
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET0_1));
+		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET0_1 + offset));
 	writel(m[20] & 0xfff,
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET2));
+		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET2 + offset));
 
-	writel_bits_relaxed(BIT(0), csc_on ? BIT(0) : 0,
-		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_EN_CTRL));
+	writel_bits_relaxed(BIT(0), BIT(0),
+			    priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_EN_CTRL + offset));
 }
 
 static void meson_viu_set_osd_matrix(struct meson_drm *priv,
@@ -426,8 +427,7 @@ void meson_viu_init(struct meson_drm *priv)
 	    meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXL))
 		meson_viu_load_matrix(priv);
 	else if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
-		meson_viu_set_g12a_osd1_matrix(priv, RGB709_to_YUV709l_coeff,
-					       true);
+		meson_viu_set_g12a_osd_matrix(priv, 0, RGB709_to_YUV709l_coeff);
 		/* fix green/pink color distortion from vendor u-boot */
 		writel_bits_relaxed(OSD1_HDR2_CTRL_REG_ONLY_MAT |
 				OSD1_HDR2_CTRL_VDIN0_HDR2_TOP_EN, 0,

-- 
2.34.1

