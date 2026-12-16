Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 382F5606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 19:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DDOFr4Qb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7DD22112BBD;
	Wed, 16 Dec 2026 19:11:32 +0000 (UTC)
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com
 [209.85.214.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD6B1112BBD
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 19:11:25 +0000 (UTC)
Received: by mail-pl1-f181.google.com with SMTP id
 d9443c01a7336-2f53e3f1f92so1191245ad.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 11:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797448285; x=1798053085; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=WYA3OSJ6YLveMsfrftr6suysjsB+KfLUSRoo6U61yPk=;
 b=DDOFr4Qbd5Fvuuxv7Ja8928rPjH11Fe7VKfTjP2FQXe2RXxUS4bQHRC5guUl5PRKMO
 xziWSsS+kJkIZsZOS3L8171KhMahYVX+ExUqRkKxb/ZYJ64/7AEFSd7bnD5juT0CDHDA
 uaD90II81F3OT4T99nBJjbQVOZxawPFu5sGPXxFWz+WUTk/R3nhYUqyxgiiD30CUG0ao
 X564KpkwG1F848iKGxtv6jd+9SAI12KbFXa5l5loYAjj30FSbX65BGGRKIuqTCagqV7B
 U7aW5dV8O2DRsH1+OU0ptSYpMmxaiRYvSQCZxDA4AvhaS3Z3UXISv8oYQL+RbaZsp8nd
 upvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797448285; x=1798053085;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WYA3OSJ6YLveMsfrftr6suysjsB+KfLUSRoo6U61yPk=;
 b=vyOzcNAF/ih9ZgJtBTC/wIecuLl6lR6O1uW0F1t+rkYfRmnigUZcJVMb0p41erXwN1
 TjGBZfHDDH95BjRDdAHbPwAy0twt0TeXeItItBucW1leKYGtLdFeRCSE+51xXBnszTGK
 YDpsMtNx3w6T55El4dwF4Bkb339uQ3FW63wJ7pvCSo+rrJvUT1L2SmxBn8dLSvYn77HD
 7e5y+btMbbV3pAcfbbJ9zuH6CdgFe4E8GO1hf6AdcwRPGEpVzgcGg4Nvznvo1h+4HjMo
 s7uqA6clxQjO1BQNqSeXJWBVdnzRnwFeNj9CxfkO5r2inqQwcABLi/dMiYBqNSkbSkL8
 5pCw==
X-Forwarded-Encrypted: i=1;
 AL+hErFvS4YtrRXOiHl02/EW+pn1yTViOp+H9SY0pjvR7X26m5FnCUek/eRdd/IOB+QRprQzuOlDafq2cYU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHyJFG4oBasseIC8t2KtwiR/Y8cd4Ql63SV2z76svB5ghXHuqjD
 e3/CChusX8+IiNoQLypT91/7RniFY78jxkIMxeBZ2oIo2J/SRO7wo3Y=
X-Gm-Gg: AZFdTZf3FIyw/NFn3IEPSMfH1m3FIuuZtJjllxLdBMFsUjFuBU74NNLOLag+LFJH2oF
 nyJWTyKmom3+ee3LO04M+KBMkgfmH0mxIi05242GrE6ECPHp2Uqp/ynqsinR6nvOZRMlYAcpwS9
 s3ggcyIm9DiQoGQRQb29fxuT9jwfKXQIK7TLfxOFRDbEWPcDTpA8i2BRZQXfEXbpEceXf/8lGQa
 4aJRIgKdp10ZSraR6L046QpoPlyKh52Hb4q7tNVGZbhvBWawb+fLzwnGFsKZPkGRujmJqoS8ZE0
 AbBelNVuZEkIJiQmc1i/S/BZJ6TPrI7eoETehAjNPFciHtUfdIAwePtoykV4ijea7VsxL7uikh5
 isNZusDQKKj3taKfHS0KacMOrYCZbl5AMhLw7d7p3WOehGcoPTloqLSHW/nb0dzrQ+0SRno4Old
 2KgMvEi09uZCPB5pRV6bq7rphYno7HEOYuDXdDRJCBD7PSHdgwguNKLqL89VUpSUMXtNegWOCBv
 mEO5LHu2Mv72iiXfbwD0/9bJG4CS9Yno4I1+I/JXSwOf5Pwm9c3yGyQM+qcpsNcKzdMQHamFTme
 vuBmJ6T09zroOY3wT5UGGpXCBcgryxRZ1pasRkLgcn0K2fs2t1Vr5NjtE0YqpYTzC2ljm7GlwEh
 zO9XTA9vDOp8rMxfL3Y33QaMMzu220pAK/lk=
X-Received: by 2002:a17:902:f645:b0:2ed:edf:4e7b with SMTP id
 d9443c01a7336-2f51ff8d21fmr36677525ad.38.1797448285063; 
 Wed, 16 Dec 2026 11:11:25 -0800 (PST)
Received: from localhost.localdomain
 ([2406:3003:2002:639c:f436:49d7:b03e:eb57])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f5095e3e88sm55784375ad.9.2026.12.16.11.11.21
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 11:11:24 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>,
 Kyungmin Park <kyungmin.park@samsung.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>
Cc: Yige Jiang <yigejiang86@gmail.com>, Alim Akhtar <alim.akhtar@samsung.com>,
 dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH] drm/exynos: g2d: fix GEM object leak on repeated buffer
 register
Date: Thu, 17 Dec 2026 03:11:17 +0800
Message-ID: <rc-300c-20261202-vc-245-ee4c8ef8d715@gmail.com>
X-Mailer: git-send-email 2.50.1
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

g2d_check_reg_offset() lets a cmdlist set the same buffer register,
e.g. G2D_PAT_BASE_ADDR, more than once. g2d_map_cmdlist_gem() takes a
GEM reference for each entry but stores it in buf_info->obj[reg_type],
so each repeat overwrites the reference stored before it, and
g2d_unmap_cmdlist_gem() puts only the one stored last. The overwritten
objects keep their reference and are never freed, even after their
handles and the DRM file are closed. Any user who can open the render
node can repeat this with DRM_IOCTL_EXYNOS_G2D_SET_CMDLIST and leak GEM
buffers without bound. The Sashiko AI review bot reported this leak in
July 2026, in reply to Pengpeng Hou's patch that bounds cmd_buf_nr by
MAX_REG_TYPE_NR; that bound alone still accepts repeated entries.

Reject a buffer register that is already set in the same cmdlist,
before any reference is taken. The kernel appends the only
G2D_BITBLT_START after all buffer entries, so a repeated buffer
register has no use. This also limits the buffer entries to
MAX_REG_TYPE_NR, which keeps buf_info->reg_types[] in bounds.

Fixes: 9963cb6ef9e6 ("drm/exynos: Deal with g2d buffer info more efficiently")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/20260722040832.80135-1-pengpeng@iscas.ac.cn/
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y CONFIG_DRM=y CONFIG_DRM_EXYNOS=y CONFIG_DRM_EXYNOS_G2D=y (object only, no new warnings).
Not runtime-tested.
Trigger: any process that can open the Exynos DRM render node (kernel built with CONFIG_DRM_EXYNOS_G2D=y, on a board whose G2D is bound, e.g. Exynos4412) calls DRM_IOCTL_EXYNOS_G2D_SET_CMDLIST with the same buffer register twice, e.g. two G2D_PAT_BASE_ADDR entries.
Found by our LLM-integrated static analysis tool under development.

 drivers/gpu/drm/exynos/exynos_drm_g2d.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_g2d.c b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
index 280c1a41342a..df7081597260 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_g2d.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
@@ -1026,6 +1026,7 @@ static int g2d_check_reg_offset(struct g2d_data *g2d,
 				int nr, bool for_addr)
 {
 	struct g2d_cmdlist *cmdlist = node->cmdlist;
+	unsigned long buf_mask = 0;
 	int reg_offset;
 	int index;
 	int i;
@@ -1056,6 +1057,11 @@ static int g2d_check_reg_offset(struct g2d_data *g2d,
 
 			reg_type = g2d_get_reg_type(g2d, reg_offset);
 
+			/* each buffer register can be set only once */
+			if (buf_mask & BIT(reg_type))
+				goto err;
+			buf_mask |= BIT(reg_type);
+
 			/* check userptr buffer type. */
 			if ((cmdlist->data[index] & ~0x7fffffff) >> 31) {
 				buf_info->types[reg_type] = BUF_TYPE_USERPTR;

base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
