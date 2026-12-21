Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 815C1606A339
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 16:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7mHNirm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA7EC10F786;
	Mon, 21 Dec 2026 16:38:29 +0000 (UTC)
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com
 [209.85.216.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CFFCC10E9E0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 16:38:15 +0000 (UTC)
Received: by mail-pj1-f45.google.com with SMTP id
 98e67ed59e1d1-3b9619b0d0bso2400056a91.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 08:38:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797871095; x=1798475895; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cryVvbTeLqvmoNI5iYZ81U2LiExSJu9LLqggTCIgcbk=;
 b=B7mHNirmn8D0hIRocccL0FS2MQ6wnQbs7fJkn8vshVvaKBcKzlvjePP5UETiMk6PJO
 PkItwNCB+GdDuVOwxk+XlCLJBUnDQhYt8czO8lbmkhn7xBWuVK9KYkxynTgdCEvU599f
 XjVP1uZ/8kDZ3L2XibAk++AeBpv1Fw+YLK+/oMGHEw1H8NNWnMaszXkhDrMc2jrwmcML
 RJ0CxDwlm4uH+ZUS45Lp5bx8PXiLFQUppOOdYwo4ot2JHaTaTM/odS7Z4ajOvsg8GP++
 RoIFZ/SsZSZ136YisNDNzAmXPj/wTxA7dVp6U6+yjuBGXbYbTFn4RF3JrclgUAP0IQ3D
 iuxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797871095; x=1798475895;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cryVvbTeLqvmoNI5iYZ81U2LiExSJu9LLqggTCIgcbk=;
 b=SjQWSXI/EnaKzBXTtj6RmHi/8uZKzwTOlurboGmPrGZ2Y/ZcRtLqB65EKcXQ3foAlh
 uKSjO/x+ueZ6rIAo65y6jhHflYgXx7IBhNcZPPGmhI4joxe0As2Qj89Iqty4TMb9M9aw
 nsA6SrYpO0Cgda/w2hr2NOpOJODZ2C1286dHE+uULJ7orOMIP4Mg87gg9OR6mD1zWnxE
 zhHt3Ilkm1iRVmzFH3CI8hi3f347YvTRw6fAsstrf2PBrSc/eR/A2xl/XgNUvjcTmJgj
 7OpziPXdntNXwUeF4BUr1jtua75/uvrm8iTr8j5TgX1+h03pVTaWhZ1VOpqExa5o/K3U
 lHow==
X-Forwarded-Encrypted: i=1;
 AL+hErHMfxhYNzgs8UjXbKwyST5FJffbagQ95xVD+XWpqro3bCQEirkva4z2QRZeqfD0yMs/i5BhZG+6In8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFAKbrJUq6ZrkzOtf+RL/z1lmdebNP9mQT9HcgL4LDu22Vk/ph7
 gMAVNKqYN8U5+962c0T5QI8oRhH/vdKNN8lgIyKCqtWD5Nkf1mF47DDQ
X-Gm-Gg: AZFdTZfu+3o6g7HY4v08uQahma+zAyrTH98gCCX3UebTOXMKO1py3CuQL9RdYzjglKe
 ENgarZwq6/Q/LxLw3ODYlgvzwP39wInbN4SH34MELZzndHTbTRjAXl2DQdYoiESAoVVhDZeZXTI
 P/Xr/mME9qleYYee+9PE4xAhFBjvuN1ttxcaDrlV9dLSQ713QO+sDvSUrBR3is2Fx6t9KQLDaVg
 fMysg5JqljAXmvIy0bJozgm4kQ8OIQnApdwFSRNaBkfkPgNj8ZFf/uKULHI9MHwGgJ8GvYHLkqt
 yDrVQ1ieBs8UnnU1jDvw1MXaemUDVt05ihJqRbwocOr94SUyEb6Yxy2QCP9YjEMz/ilCdHppWYv
 ghxpbhzhgci/vz1vekFISZCMcyALSs0QfV4QoDuxlIuGLtwnTospIyGz1YcDqhY1mGfvMpGQKDE
 rlu4CaoSAGqsEXhlZFUl9JRXv7WKz+UW8nfUqveyWIVHcX0FU0zZqp3sOQltOZQIgDI8Ou9NgkX
 j4M1D0IziNcpq/LMojva6gCfJH5lrbuNF9bYRUOEa7hvv3jB6r8cQz+byxhOhxSXHFq2m1QHYwY
 iIPSqLAoa8tx9rYxI49/1P+4QiNTL70DI3T0H8aMcCTzctKmaF3X9Md0D6+JDKd7dgTwtLlCD4Q
 pZ6XhOveOagGCoW+vYTr0vXKs1CyCRvXi+/YhLZa+O6BJyM9tPuDIwcbm7up1Le0B
X-Received: by 2002:a17:90b:3d8e:b0:3b9:a4c7:4d4b with SMTP id
 98e67ed59e1d1-3b9b3d6bb54mr5898830a91.62.1797871095179; 
 Mon, 21 Dec 2026 08:38:15 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com
 (2001-b011-2019-f1ff-b52f-fe05-2019-2640.dynamic-ip6.hinet.net.
 [2001:b011:2019:f1ff:b52f:fe05:2019:2640])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm8249663a91.8.2026.12.21.08.38.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 08:38:14 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>,
 Kyungmin Park <kyungmin.park@samsung.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>,
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Maxime Ripard <mripard@kernel.org>,
 Douglas Anderson <dianders@chromium.org>,
 Kaustabh Chakraborty <kauschluss@disroot.org>,
 dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-samsung-soc@vger.kernel.org
Subject: [PATCH 2/2] drm/exynos: decon: Fix double disable on unbind
Date: Tue, 22 Dec 2026 00:38:00 +0800
Message-Id: <20261221163800.14863-3-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261221163800.14863-1-s921975628@gmail.com>
References: <20261221163800.14863-1-s921975628@gmail.com>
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

exynos_drm_unbind() disables all CRTCs with drm_atomic_helper_shutdown()
before it unbinds the components, yet decon_unbind() calls
decon_atomic_disable() once more. The second call drops a runtime PM
reference that is no longer held and underflows the usage counter.

Drop the redundant call from both DECON drivers.

Fixes: 16ac5b21b31b ("drm/exynos: Call drm_atomic_helper_shutdown() at shutdown/unbind time")
Fixes: e1361a4f1be9 ("drm/exynos: exynos7_drm_decon: remove ctx->suspended")
Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
 drivers/gpu/drm/exynos/exynos5433_drm_decon.c | 2 --
 drivers/gpu/drm/exynos/exynos7_drm_decon.c    | 2 --
 2 files changed, 4 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos5433_drm_decon.c b/drivers/gpu/drm/exynos/exynos5433_drm_decon.c
index 4393ed768996c..b7f23eb53de4c 100644
--- a/drivers/gpu/drm/exynos/exynos5433_drm_decon.c
+++ b/drivers/gpu/drm/exynos/exynos5433_drm_decon.c
@@ -659,8 +659,6 @@ static void decon_unbind(struct device *dev, struct device *master, void *data)
 {
 	struct decon_context *ctx = dev_get_drvdata(dev);
 
-	decon_atomic_disable(ctx->crtc);
-
 	/* detach this sub driver from iommu mapping if supported. */
 	exynos_drm_unregister_dma(ctx->drm_dev, ctx->dev, &ctx->dma_priv);
 }
diff --git a/drivers/gpu/drm/exynos/exynos7_drm_decon.c b/drivers/gpu/drm/exynos/exynos7_drm_decon.c
index 3ab5d35867923..265847fd0aa3b 100644
--- a/drivers/gpu/drm/exynos/exynos7_drm_decon.c
+++ b/drivers/gpu/drm/exynos/exynos7_drm_decon.c
@@ -665,8 +665,6 @@ static void decon_unbind(struct device *dev, struct device *master,
 {
 	struct decon_context *ctx = dev_get_drvdata(dev);
 
-	decon_atomic_disable(ctx->crtc);
-
 	if (ctx->encoder)
 		exynos_dpi_remove(ctx->encoder);
 
-- 
2.34.1

