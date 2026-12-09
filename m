Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC9C4606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 09:28:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=TPHN035A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1AE4F112097;
	Wed,  9 Dec 2026 09:27:56 +0000 (UTC)
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com
 [209.85.215.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D6564112097
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 09:27:49 +0000 (UTC)
Received: by mail-pg1-f175.google.com with SMTP id
 41be03b00d2f7-ce17949ca90so136854a12.3
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 01:27:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=chromium.org; s=google; t=1796808469; x=1797413269;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=r346258JEf//ysnl9gboAIUY5qu3djonqNgLfer/syU=;
 b=TPHN035AIMqr+x0udXo47TUYf34o8GmPfhnN7S00BCqclcxfS8Ksz3o9lSZUIXJaX6
 P+xNWlOtoiN4xnG24yrOPjROmm768a6nC7FqKk5PKUZvNu5sF5l6yuKBKfCLCWx+bxY+
 eRv2BshGat2ZcocMPKK8NnL0Q/jb3/YX06w6Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796808469; x=1797413269;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=r346258JEf//ysnl9gboAIUY5qu3djonqNgLfer/syU=;
 b=QAYw2YDGMF9llSl29I5Wtj6SuwxekBne2Fog/TLtcLKS9fQgaKvdpHhH4kbpFyKW+R
 AZ+tmUrz7ToO0cFrl7OSsosrhM40VBgpFuja8pEukP27pB4WE0vKkPWvw1gQPXCCEXYN
 BLvr0KdX7z8lAutX4d7DJawNaM/uV3zFs/7GHCN/nYWDEnUks8/YHvTiO3X3n61oZ2LK
 xHIsUsw3gNSLrxqnkfSks+L8xyHM+kwVZDQwSLV/cSrVRaOV6dXCr1kSBEaV+Jn+JBaj
 wXdkbuMOo4252bTctSJ+nu5lma0zfh28ym1PZehuc4xjZw9joZnKOoVnlrCbDiUHgjTI
 /j6Q==
X-Forwarded-Encrypted: i=1;
 AL+hErG98gX0jOsdCx2TRdTS980w+Mh4cULT4zW6BDSyAhMiCZkjAMlA96MxqStQu81Mar/idmpGtoKBsG4=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/1HxTfbi9LPENRbWAeg4nyomgaaWn/FUsouBEGQ4tQoHh8rTto
 j+vJOvAY/J2f6eWAPfitoGXONjfCZAIVmqghR0H0duOLoucM5IONFpON0MEWv0+Quw==
X-Gm-Gg: AZFdTZeGHPg7nmf1UWsyu5dRu91E69AAhdYjuoQh4RQ5ZRCbw/JRrMezkoCzBnC8zcU
 5kp2nU4qEQF6q9phMsmoIHtrbFkzRAT+Gz39SIXYtyO/Y8K00HWyfiih9jihUXDqF/7grZOoMiF
 UoST7gPypiNkl65lMJlCT15pjw+h8eGX1j0meYYTcZA+sHuvBQXBGuoyobBaRWhHiCPVyAnKO27
 wtC7M0L5XaMntdtpH3CUTZ0ttQP0FaudxSSR1Rtlfb/zzSdWeCCVQJmg4+f2HnDLZd8LAI4NjbO
 98UKYxU3czXL+Q2L2sfcaFR+ewWdsGxg3+disgjNy67ONWvLgH3RuG3Bf6pTzAZmoY1FnHpisCJ
 04S3O6NQ8t1H1/l4q1LfmCqS4+Egexb14W+cW75aD8dYZFgZiB8FwAHKthF7iiuTaHIcmveDsum
 fQzf97kI/FW6V0GPTy/3TV5wBhZs4YoBsJOi9QcuNgKLdEE2MvNXcrpso5pTZ81dgDzsDLfjxAP
 q4sy3YIyK8UCmyDeIgpw+xhqVQso3QP4PpSTzRuIvmf+LUvENBBrJpMKx1ZGKZpRYlKR9qpi3kj
 +zRXPYxKSDuqEq7KJ98UW+owpw7pdbD803TvwsK7SSQ/6+IIBj77zLAPV4Sk99zlO1uNsnr+bBc
 gK48z3w==
X-Received: by 2002:a05:6a21:2d08:b0:41b:597b:1b15 with SMTP id
 adf61e73a8af0-41c5b3e44c6mr2210470637.45.1796808469273; 
 Wed, 09 Dec 2026 01:27:49 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:b39e:9926:75b0:82ad])
 by smtp.gmail.com with UTF8SMTPSA id
 41be03b00d2f7-ce1747951fasm1150648a12.7.2026.12.09.01.27.46
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 01:27:48 -0800 (PST)
From: Chen-Yu Tsai <wenst@chromium.org>
To: Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>,
 Kyungmin Park <kyungmin.park@samsung.com>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Chen-Yu Tsai <wenst@chromium.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] drm/exynos: Switch to drm_gem_fb_create()
Date: Wed,  9 Dec 2026 17:27:40 +0800
Message-ID: <20261209092741.3169037-1-wenst@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

check_fb_gem_memory_type() in exynos_drm_fb.c is dead code: both
exynos_drm_gem_create() and exynos_drm_gem_prime_import_sg_table()
already forbid EXYNOS_BO_NONCONTIG when IOMMU support is unavailable.

With the planes now declaring their supported modifiers during plane
init, drm_gem_fb_create() handles format and modifier validation as well
as framebuffer creation using the same drm_gem_fb_destroy() and
drm_gem_fb_create_handle() callbacks. Switch exynos_drm_mode_config_funcs
to drm_gem_fb_create() and drop the custom framebuffer creation helpers
along with the now-unused IS_NONCONTIG_BUFFER().

This cleanup and commit message were identified and drafted with an AI
coding assistant (Antigravity / Gemini 4 Neon) after manual verification
of the dead-code check; not runtime-tested on Exynos hardware.

Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---
Hi Inki,

It would be great if you could include this with my other patches. This
makes my planned conversion to GEM DMA cleaner.

Depends on "[PATCH v2] drm/exynos: Set supported modifiers during plane
init":
https://lore.kernel.org/all/20261123072455.2221408-1-wenst@chromium.org/
---
 drivers/gpu/drm/exynos/exynos_drm_fb.c  | 131 +-----------------------
 drivers/gpu/drm/exynos/exynos_drm_gem.h |   2 -
 2 files changed, 3 insertions(+), 130 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_fb.c b/drivers/gpu/drm/exynos/exynos_drm_fb.c
index 4cff2b2b630f..e73bf05e68a2 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_fb.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_fb.c
@@ -8,140 +8,15 @@
  *	Seung-Woo Kim <sw0312.kim@samsung.com>
  */
 
-#include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
-#include <drm/drm_crtc.h>
-#include <drm/drm_framebuffer.h>
+#include <drm/drm_device.h>
 #include <drm/drm_fourcc.h>
+#include <drm/drm_framebuffer.h>
 #include <drm/drm_gem_framebuffer_helper.h>
-#include <drm/drm_print.h>
-#include <drm/drm_probe_helper.h>
-#include <drm/exynos_drm.h>
 
-#include "exynos_drm_crtc.h"
-#include "exynos_drm_drv.h"
 #include "exynos_drm_fb.h"
-#include "exynos_drm_fbdev.h"
 #include "exynos_drm_gem.h"
 
-static int check_fb_gem_memory_type(struct drm_device *drm_dev,
-				    struct exynos_drm_gem *exynos_gem)
-{
-	unsigned int flags;
-
-	/*
-	 * if exynos drm driver supports iommu then framebuffer can use
-	 * all the buffer types.
-	 */
-	if (is_drm_iommu_supported(drm_dev))
-		return 0;
-
-	flags = exynos_gem->flags;
-
-	/*
-	 * Physically non-contiguous memory type for framebuffer is not
-	 * supported without IOMMU.
-	 */
-	if (IS_NONCONTIG_BUFFER(flags)) {
-		DRM_DEV_ERROR(drm_dev->dev,
-			      "Non-contiguous GEM memory is not supported.\n");
-		return -EINVAL;
-	}
-
-	return 0;
-}
-
-static const struct drm_framebuffer_funcs exynos_drm_fb_funcs = {
-	.destroy	= drm_gem_fb_destroy,
-	.create_handle	= drm_gem_fb_create_handle,
-};
-
-static struct drm_framebuffer *
-exynos_drm_framebuffer_init(struct drm_device *dev,
-			    const struct drm_format_info *info,
-			    const struct drm_mode_fb_cmd2 *mode_cmd,
-			    struct exynos_drm_gem **exynos_gem,
-			    int count)
-{
-	struct drm_framebuffer *fb;
-	int i;
-	int ret;
-
-	fb = kzalloc_obj(*fb);
-	if (!fb)
-		return ERR_PTR(-ENOMEM);
-
-	for (i = 0; i < count; i++) {
-		ret = check_fb_gem_memory_type(dev, exynos_gem[i]);
-		if (ret < 0)
-			goto err;
-
-		fb->obj[i] = &exynos_gem[i]->base;
-	}
-
-	drm_helper_mode_fill_fb_struct(dev, fb, info, mode_cmd);
-
-	ret = drm_framebuffer_init(dev, fb, &exynos_drm_fb_funcs);
-	if (ret < 0) {
-		DRM_DEV_ERROR(dev->dev,
-			      "failed to initialize framebuffer\n");
-		goto err;
-	}
-
-	return fb;
-
-err:
-	kfree(fb);
-	return ERR_PTR(ret);
-}
-
-static struct drm_framebuffer *
-exynos_user_fb_create(struct drm_device *dev, struct drm_file *file_priv,
-		      const struct drm_format_info *info,
-		      const struct drm_mode_fb_cmd2 *mode_cmd)
-{
-	struct exynos_drm_gem *exynos_gem[DRM_FORMAT_MAX_PLANES];
-	struct drm_framebuffer *fb;
-	int i;
-	int ret;
-
-	for (i = 0; i < info->num_planes; i++) {
-		unsigned int height = (i == 0) ? mode_cmd->height :
-				     DIV_ROUND_UP(mode_cmd->height, info->vsub);
-		unsigned long size = height * mode_cmd->pitches[i] +
-				     mode_cmd->offsets[i];
-
-		exynos_gem[i] = exynos_drm_gem_get(file_priv,
-						   mode_cmd->handles[i]);
-		if (!exynos_gem[i]) {
-			DRM_DEV_ERROR(dev->dev,
-				      "failed to lookup gem object\n");
-			ret = -ENOENT;
-			goto err;
-		}
-
-		if (size > exynos_gem[i]->base.size) {
-			i++;
-			ret = -EINVAL;
-			goto err;
-		}
-	}
-
-	fb = exynos_drm_framebuffer_init(dev, info, mode_cmd, exynos_gem, i);
-	if (IS_ERR(fb)) {
-		ret = PTR_ERR(fb);
-		goto err;
-	}
-
-	return fb;
-
-err:
-	while (i--)
-		exynos_drm_gem_put(exynos_gem[i]);
-
-	return ERR_PTR(ret);
-}
-
 dma_addr_t exynos_drm_fb_dma_addr(struct drm_framebuffer *fb, int index)
 {
 	struct exynos_drm_gem *exynos_gem;
@@ -158,7 +33,7 @@ static struct drm_mode_config_helper_funcs exynos_drm_mode_config_helpers = {
 };
 
 static const struct drm_mode_config_funcs exynos_drm_mode_config_funcs = {
-	.fb_create = exynos_user_fb_create,
+	.fb_create = drm_gem_fb_create,
 	.atomic_check = drm_atomic_helper_check,
 	.atomic_commit = drm_atomic_helper_commit,
 };
diff --git a/drivers/gpu/drm/exynos/exynos_drm_gem.h b/drivers/gpu/drm/exynos/exynos_drm_gem.h
index 3ff9fa9955ea..c4c6ebb24140 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_gem.h
+++ b/drivers/gpu/drm/exynos/exynos_drm_gem.h
@@ -13,8 +13,6 @@
 
 #define to_exynos_gem(x)	container_of(x, struct exynos_drm_gem, base)
 
-#define IS_NONCONTIG_BUFFER(f)		(f & EXYNOS_BO_NONCONTIG)
-
 /*
  * exynos drm buffer structure.
  *
-- 
2.56.1.987.g2ec0ab4260-goog

