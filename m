Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B96BE606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 02:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=airkyi.com header.i=@airkyi.com header.a=rsa-sha256 header.s=altu2504 header.b=kVHvGf5k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1359310E1CB;
	Thu, 10 Dec 2026 02:19:10 +0000 (UTC)
Received: from bg1.exmail.qq.com (bg1.exmail.qq.com [114.132.67.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1477310E1CB
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 02:19:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=airkyi.com;
 s=altu2504; t=1796868436;
 bh=tjbF2C59jVZQ8n4nT16x0yM6tuahBbBrdlJ35QiJdME=;
 h=From:To:Subject:Date:Message-Id;
 b=kVHvGf5kHbPOVhIqFn1ilu52ceWgLdqmhkcntEJN6uNOL+NO71d3CLdbpFw0Trd/s
 hsTqB3Y1JFZfk9XR0KzSm5qhLbPlRy2UhsY9WrarqqpilH2+nEqo+8XNnmpyM3dCXQ
 2UPfh1KXkevFJ1sZm2bGM753IDNgKTnTwrt3K/fQ=
X-QQ-mid: zesmtpgz7t1796868434t8f7aefc0
X-QQ-Originating-IP: oi1qyuzY7FERIeNGXfyArncuZY6GWJmw9pPFWk96pPg=
Received: from DESKTOP-8BT1A2O.localdomain ( [61.154.14.86])
 by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 10 Dec 2026 10:07:04 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 7823255666568310734
From: Chaoyi Chen <kernel@airkyi.com>
To: Sandy Huang <hjc@rock-chips.com>,
 =?UTF-8?q?Heiko=20St=C3=BCbner?= <heiko@sntech.de>,
 Andy Yan <andyshrk@163.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: Chen-Yu Tsai <wenst@chromium.org>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Simon Xue <xxm@rock-chips.com>, Tim Surber <me@timsurber.de>,
 Francesco Saverio Pavone <pavone.lawyer@gmail.com>,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>
Subject: [RFC PATCH 2/3] drm/rockchip: vop: Drop
 rockchip_drm_dma_attach/detach_device()
Date: Thu, 10 Dec 2026 10:06:50 +0800
Message-Id: <20261210020651.167-3-kernel@airkyi.com>
X-Mailer: git-send-email 2.17.1
In-Reply-To: <20261210020651.167-1-kernel@airkyi.com>
References: <20261210020651.167-1-kernel@airkyi.com>
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:airkyi.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: NBUSIVIw0bNzoXrMk7VlLzlyNdxg5DpSUwgGE+MN6R+90Sbk8AQsCAdE
 l9AJSHSs9vPASp36mJwypqgenyn620+6HVBcd33gELgH/gnQ8gNPmjIhT4SaNgCFs/AyKTA
 8u5zuYIR79rKIox+oTxVmQmHqQARqi7XZut+NQ0+CT3wmRRwYduWuwFNx2hMKSXtzQf39pu
 4PmbL9UVJxnSTPut8c0Iu1a7eFj9pmm7kzctcN/5MbOaZQjIFHgn4a3vOsAkhRGg3DyIEdi
 Sm+ZmZfKTW94PJnvIEDGWNK7xOSmNE/HLTsTmhKYnUt04cs8nY2rTihxE2+G/eOlp7CKmsQ
 btTZcTEZiQ/FcxFBgL5c3S5qyQ7q6PGJzv4S+vESFaZnzibTRivmTUoGGzkCPlbSExRIoH0
 mIH4IdsVpmmB7qzn4bkEWW8cWi2LJVDIG6krd3WDbXHIqlL6r1qtASKiiLqnY3ylohJaHNP
 byGrQPK9XFCLNkjhf0+oqpIq0s5mSzmfZPPzHBR/m9eSSJ71kjr0syJJ88gZ2YDQryctTld
 rIPlIhH33IPUxB1fF43JYuUz4xBGw9DvCCmbJBzyIiGvhWNMqysHAQ6r6tDvmT+mM0Vx4+Z
 eGnItwuWgfuD9soIVWMFRMP5v54eiV3ENfYESGYAnuAQSJStuVMmNVIJNf+z5SX2cRbDmDA
 ddG3jzsLPDHYu2CzmMg7GDBrbHK1n5y5TrZ6M0Z8kzWHsSPBQPORDeQlXxDoV+9+GpKvRs9
 H4nBA6bvYQUICLt5dLbEw8dIUsySa3jLHsE892jdAHXcHLZziI/kF3polBululSZo42iT4X
 KpAnTzYufzm7g2TNFznnkZPFb93foSl8q0T9rdDr7vCFu8q/LHwD9Z+O3MxpPAwEdnQiiWS
 Td/CGTo8rX1tRUIkr18bWQD+B2LMVcUewLAo1Cn4UGvJppDydWAnqekVIQkcBnEW+93SENV
 ERK8fhEdkQep88Vaj5j6hTqe6EY4GfipB3uNSgOuj+7myNyIUI9iEYfw879ksMIXqX/VH27
 wjsqNViF66swFIiUDDKcrmG20M8XEstSHf4t4tNA==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-RECHKSPAM: 0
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
X-Archived-By: <archiver.kernel.org>

From: Chaoyi Chen <chaoyi.chen@rock-chips.com>

Attaching the IOMMU at CRTC enable time, after the VOP driver has
enabled the clock shared with the MMU, dates back to when the VOP MMU
DT node had no clocks and power domain of its own.

The rockchip-iommu driver now handles the MMU clocks and power domain
itself through runtime PM and re-enables iommu on resume, so we no
longer need to explicitly manage whether the IOMMU is enabled via
rockchip_drm_dma_attach/detach_device().

Drop these things.

Signed-off-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
---
 drivers/gpu/drm/rockchip/rockchip_drm_vop.c | 20 --------------------
 1 file changed, 20 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/rockchip_drm_vop.c b/drivers/gpu/drm/rockchip/rockchip_drm_vop.c
index b418545adcf2..033ca366f436 100644
--- a/drivers/gpu/drm/rockchip/rockchip_drm_vop.c
+++ b/drivers/gpu/drm/rockchip/rockchip_drm_vop.c
@@ -636,19 +636,6 @@ static int vop_enable(struct drm_crtc *crtc, struct drm_crtc_state *old_state)
 	if (WARN_ON(ret < 0))
 		goto err_disable_core;
 
-	/*
-	 * Slave iommu shares power, irq and clock with vop.  It was associated
-	 * automatically with this master device via common driver code.
-	 * Now that we have enabled the clock we attach it to the shared drm
-	 * mapping.
-	 */
-	ret = rockchip_drm_dma_attach_device(vop->drm_dev, vop->dev);
-	if (ret) {
-		DRM_DEV_ERROR(vop->dev,
-			      "failed to attach dma mapping, %d\n", ret);
-		goto err_disable_dclk;
-	}
-
 	spin_lock(&vop->reg_lock);
 	for (i = 0; i < vop->len; i += 4)
 		writel_relaxed(vop->regsbak[i / 4], vop->regs + i);
@@ -699,8 +686,6 @@ static int vop_enable(struct drm_crtc *crtc, struct drm_crtc_state *old_state)
 
 	return 0;
 
-err_disable_dclk:
-	clk_disable(vop->dclk);
 err_disable_core:
 	vop_core_clks_disable(vop);
 err_put_pm_runtime:
@@ -767,11 +752,6 @@ static void vop_crtc_atomic_disable(struct drm_crtc *crtc,
 
 	vop->is_enabled = false;
 
-	/*
-	 * vop standby complete, so iommu detach is safe.
-	 */
-	rockchip_drm_dma_detach_device(vop->drm_dev, vop->dev);
-
 	clk_disable(vop->dclk);
 	vop_core_clks_disable(vop);
 	pm_runtime_put(vop->dev);
-- 
2.53.0

