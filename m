Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8AD5606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 17:15:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AGV3zXNd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6854210E764;
	Thu,  3 Dec 2026 17:15:54 +0000 (UTC)
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B3BB10E764
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 17:15:48 +0000 (UTC)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-386c3309469so13048189eec.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 09:15:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796318147; x=1796922947;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=w45c5m7XJ9W4DMhvMTlc/pibphl4+SBryw8cOxtMD5w=;
 b=AGV3zXNdAMES1eAXXiSKfZc34Wt0paxXaviHXiQB7fexyt0DnWXXr8EOG1sbg856Gr
 BO9jZi3JZjvvUvoPzb3u/J6KMhGr6U3Yh0FMMYW1cqnJ1h5lQFOvjjLlCAcROtmlnUnK
 GZFNEOoQkdykeQiLTQWlpk9wmhljTEKpoCtvnNNzWfx9N8FxfyKCQ4b0synB9EKbnET3
 cMCZRHRXL6k/3dJPjySGTY+LiAPMhirNTmApHi9jPCGdJFZgooFqwNHCYI9XS9UTPekh
 OyPl744YjSqNNgHdCQo2Sz5JkOVpWRX8dkiZ+licFKoZ1yPZxNO1iZkGWpnzd2z7nkLv
 +5yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318147; x=1796922947;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=w45c5m7XJ9W4DMhvMTlc/pibphl4+SBryw8cOxtMD5w=;
 b=YWcb/ZxudaUaCrN5JnCkatJ2iCzSOXwZEgFv4wez2uXbGFyPGubfYDSDW/tnqLhIxV
 nicbcI8XmBMZR3Z6mK9gMAvh2ccyDCAHErmBJhYRMcalSJK9Jzi6yMXjPo2AoR9Ppqtq
 YbIwDblg0327pHcZhjq5Gc0RS1mH/0HyIq+d3MFrr193PxyOxZz74Ct92ET2hruXwa0e
 FEzfVjtmqejs3E4rLJPjJEqUVxSggI52vw9rGeKCpRnYUYY5CyXU3VnPfYSD3CnsGC6U
 vIZjBoR36+2LDiIJC9PPHh2butHEjcrUYqw0eGlhFT0szULhMgP2eQHJtUkRZvOlCaTj
 Cg/w==
X-Forwarded-Encrypted: i=1;
 AL+hErF5b4EOoBkZcvi3FOXtnASWE5UiyTLbsHcY6CZzLdORs4fF8KXGm9ElIkNhhQ9NUcBOZIIjaE9uHyw=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z90HUA6wFst2xvubDElee3idCBGzONXG5fSFczZ+laSUFUZmLE/
 QAfucps2xdlEK7QREcCoVi6BxHaGL53R+5JJqRoQpwhTTJCcPmXPKsSvK/Ga+mFm182LCsaIx1I
 Sevy++ZifIw==
X-Received: from dycnr11-n2.prod.google.com
 ([2002:a05:7300:e9cb:20b0:387:46b7:3e71])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:6908:b0:382:f0d4:1e77
 with SMTP id 5a478bee46e88-38571219f03mr43062138eec.36.1796318147079; Thu, 03
 Dec 2026 09:15:47 -0800 (PST)
Date: Thu,  3 Dec 2026 09:15:03 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203171504.437153-1-irogers@google.com>
Subject: [PATCH] drm/rockchip: dsi: Set .owner = THIS_MODULE in
 dw_mipi_dsi_dphy_ops
From: Ian Rogers <irogers@google.com>
To: Sandy Huang <hjc@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>,
 Andy Yan <andyshrk@163.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Nathan Chancellor <nathan@kernel.org>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 llvm@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

phy_get() and of_phy_get() call try_module_get(phy->ops->owner) to pin
the PHY provider module while the PHY is in use, and of_phy_put() calls
module_put(phy->ops->owner). When CONFIG_DRM_ROCKCHIP=m and
CONFIG_ROCKCHIP_DW_MIPI_DSI=y, dw-mipi-dsi-rockchip.o is linked into
rockchipdrm.ko, so omitting .owner leaves phy->ops->owner NULL and does
not pin the module when used as a standalone D-PHY provider.

Set .owner = THIS_MODULE in dw_mipi_dsi_dphy_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: 71f68fe7f121 ("drm/rockchip: dsi: add ability to work as a phy instead of full dsi")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Note: Found using Clang's require_explicit_initialization attribute;
an AI coding assistant helped audit call sites, verify Fixes commits,
and draft the changelog.

 drivers/gpu/drm/rockchip/dw-mipi-dsi-rockchip.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/rockchip/dw-mipi-dsi-rockchip.c b/drivers/gpu/drm/rockchip/dw-mipi-dsi-rockchip.c
index 30d6f83cd5da..d0e2c8338d87 100644
--- a/drivers/gpu/drm/rockchip/dw-mipi-dsi-rockchip.c
+++ b/drivers/gpu/drm/rockchip/dw-mipi-dsi-rockchip.c
@@ -1366,6 +1366,7 @@ static const struct phy_ops dw_mipi_dsi_dphy_ops = {
 	.power_off	= dw_mipi_dsi_dphy_power_off,
 	.init		= dw_mipi_dsi_dphy_init,
 	.exit		= dw_mipi_dsi_dphy_exit,
+	.owner		= THIS_MODULE,
 };
 
 static int __maybe_unused dw_mipi_dsi_rockchip_resume(struct device *dev)

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.839.g22a8290db9-goog

