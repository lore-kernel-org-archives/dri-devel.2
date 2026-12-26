Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6657606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 16:15:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aH5kWEfV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D5DCA10E126;
	Sat, 26 Dec 2026 16:15:14 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2748910E126;
 Sat, 26 Dec 2026 16:15:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 201E560091;
 Sat, 26 Dec 2026 16:15:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798301706;
 b=YEIKvZIcxXvzBmqPpqGgHWnsPf0Fs+t7rIflaooP7FH+ZhGRNaRr9MizYs5Vkmaa7RmE
 ulVsKHLtVl+aj2Ynm42No9fzdtXNrZDOUsgovaLdjCdLHy9GUB6Tri0uyZX0fFv+u9qx9
 EJ461zw2hoUNRG0Bhz1jgyF6AGyqdB9B8QD2oR3Onrfx16b5t6xo/olm7fWQCC3cOIL65
 UEX4C7p1PXvgmh+UCiqVdkY+gQb4zwGV6tDxRBlyi3XTrzQiPPotKZu0ANlwaNWKWmJc6
 TxfIWz1q7q8A2fEtmZiCHNxNMLEfoXWVZJa+DuAGVtBrQT/jinN60fgokcM7OQa+AGg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798301706;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=+gNwD/re11PXpcko/jTLJFM8aKxZetgI2leRSf1N0e0=;
 b=SUILcVuiHfY8ZWXQ/czDDbXEiQdZxz6FYNgS1MYqghHjr+zcD4bifKYJXJYAE6lVEgaB
 6ZjrvOeyyJHn2br4jtQtjfv56bDAtzL41Sh3hdMYqIp1syWddnNHg0IpZszcCCnjRTFf3
 ot8QFm0H0appmCUWPr/bU6jfi0g+ZbEJlFt060/1SVYiK9FHB7w0q1TQENx1WxuYKGmMN
 t2FAbORa7mnMxEFIFsT3RVjwgitGPo17xCIpbJ69bfVJRmhktQ7ueMMvl8b+tifDAMEm4
 jCrtg4EpcZdeXp3xPm6yN4WmHy0VXUz2cxebzgsKESXV7mPY4PNAF9cUXcVZAm50B7A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 1B4BF1F000D9;
 Sat, 26 Dec 2026 16:15:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798301706;
 bh=+gNwD/re11PXpcko/jTLJFM8aKxZetgI2leRSf1N0e0=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=aH5kWEfV/sv+Th3QfoLwyWzRXn3HurABSRFu2IncoiGLlWUdfCBzpQWzeyStjFYR+
 E8atj2OlxvBnjWWNn8B443VxMJa55sTmT5/OP2CGQ8SlvjPvYvaKT6VCoa+JnKzp2K
 WG0mpzS1xtP2dwHzX3BuaA/uUB+ef/+VlLC+1aEgQfiD+LXhPzu6GBeDmgWH8e1mvI
 vNAId3rlXxElcDV+eMFtL5UhJ5xc2zcfJsNpuY99CnQQ7JhKnqCRvTH+SDkpSEr4be
 I3tys7WKEUw63AtLC7g3trLQftMGd+6Mhh0iHsunVFPvLC4IYdlxga1DefDlPyid1M
 tqGer2ZwNCaJA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 6E08957D71;
 Sat, 26 Dec 2026 16:15:05 +0000 (UTC)
From: Aaron Kling via B4 Relay <devnull+webgeek1234.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 10:14:36 -0600
Subject: [PATCH] drm/nouveau: Support reclocking on gv11b
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-gv11b-devfreq-v1-1-ba291b05db47@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf23AySJorlK6aJKvzkbbBEJBv
 LvgO8A70ViNDVFOVHZrduyIooMgb599pbOCKPCjD+p9cGtXTa6wL5U/V5QhpzmRecIg+FYu9n+
 +1/u6bnw4v0ZfAAAA
X-Change-ID: 20261226-gv11b-devfreq-d1e6cb9beec8
To: Lyude Paul <lyude.paul@maintainer.cc>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 nouveau@lists.freedesktop.org, Mikko Perttunen <mperttunen@nvidia.com>, 
 Aaron Kling <webgeek1234@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798301705; l=8806;
 i=webgeek1234@gmail.com; s=20250217; h=from:subject:message-id;
 bh=NYx2DMHEOND6fXDlGs/mOHsW3cwk8WMiXqJNq0uvnXs=;
 b=V06s8wR+/dd2pnKlnhYbHdX3CoGg136Ka0ZH90O/IjAnMfC+VaWgLlrD6RyTBe/KPv6JdOmE2
 wmPoKXNWDiPCzInPrKgHSgbz7O8Y0+vnV1ZGjeJzJmq8V81FGeLN+qf
X-Developer-Key: i=webgeek1234@gmail.com; a=ed25519;
 pk=TQwd6q26txw7bkK7B8qtI/kcAohZc7bHHGSD7domdrU=
X-Endpoint-Received: by B4 Relay for webgeek1234@gmail.com/20250217 with
 auth_id=342
X-Original-From: Aaron Kling <webgeek1234@gmail.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: webgeek1234@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Aaron Kling <webgeek1234@gmail.com>

This is functionally the same as gp10b, but with a different pstate
table. There are also multiple skus with different max frequencies. This
is handled by reading the gpu clock, which defaults to max frequency,
and selecting the appropriate table from that.

Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
---
 drivers/gpu/drm/nouveau/include/nvkm/subdev/clk.h  |   1 +
 drivers/gpu/drm/nouveau/nvkm/engine/device/base.c  |   1 +
 drivers/gpu/drm/nouveau/nvkm/subdev/clk/Kbuild     |   1 +
 .../drm/nouveau/nvkm/subdev/clk/gk20a_devfreq.c    |   1 +
 drivers/gpu/drm/nouveau/nvkm/subdev/clk/gp10b.c    |   8 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/clk/gp10b.h    |   5 +
 drivers/gpu/drm/nouveau/nvkm/subdev/clk/gv11b.c    | 173 +++++++++++++++++++++
 7 files changed, 186 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/include/nvkm/subdev/clk.h b/drivers/gpu/drm/nouveau/include/nvkm/subdev/clk.h
index 6a09d397c651a..0e4d466f3b241 100644
--- a/drivers/gpu/drm/nouveau/include/nvkm/subdev/clk.h
+++ b/drivers/gpu/drm/nouveau/include/nvkm/subdev/clk.h
@@ -135,4 +135,5 @@ int gk104_clk_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct
 int gk20a_clk_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_clk **);
 int gm20b_clk_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_clk **);
 int gp10b_clk_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_clk **);
+int gv11b_clk_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_clk **);
 #endif
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c b/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c
index da274a0a46574..a3955bedd8b7b 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c
@@ -2341,6 +2341,7 @@ nv15b_chipset = {
 	.acr      = { 0x00000001, gv11b_acr_new },
 	.bar      = { 0x00000001, gv11b_bar_new },
 	.bus      = { 0x00000001, gf100_bus_new },
+	.clk      = { 0x00000001, gv11b_clk_new },
 	.fault    = { 0x00000001, gv100_fault_new },
 	.fb       = { 0x00000001, gp10b_fb_new },
 	.fuse     = { 0x00000001, gm107_fuse_new },
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/clk/Kbuild b/drivers/gpu/drm/nouveau/nvkm/subdev/clk/Kbuild
index be8f3283ee16f..6e3803ed4d2ef 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/clk/Kbuild
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/clk/Kbuild
@@ -11,6 +11,7 @@ nvkm-y += nvkm/subdev/clk/gk104.o
 nvkm-y += nvkm/subdev/clk/gk20a.o
 nvkm-y += nvkm/subdev/clk/gm20b.o
 nvkm-y += nvkm/subdev/clk/gp10b.o
+nvkm-y += nvkm/subdev/clk/gv11b.o
 nvkm-$(CONFIG_PM_DEVFREQ) += nvkm/subdev/clk/gk20a_devfreq.o
 
 nvkm-y += nvkm/subdev/clk/pllnv04.o
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/clk/gk20a_devfreq.c b/drivers/gpu/drm/nouveau/nvkm/subdev/clk/gk20a_devfreq.c
index 94deb699bedcc..b5b7f9df67356 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/clk/gk20a_devfreq.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/clk/gk20a_devfreq.c
@@ -82,6 +82,7 @@ static struct gk20a_devfreq *dev_to_gk20a_devfreq(struct device *dev)
 	case 0x12b: /* GM20B */
 		return gk20a_clk(clk)->devfreq;
 	case 0x13b: /* GP10B */
+	case 0x15b: /* GV11B */
 		return gp10b_clk(clk)->devfreq;
 	default:
 		return NULL;
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/clk/gp10b.c b/drivers/gpu/drm/nouveau/nvkm/subdev/clk/gp10b.c
index 7fa8beb951806..4ba8fb4c1e840 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/clk/gp10b.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/clk/gp10b.c
@@ -9,7 +9,7 @@
 #include "gk20a.h"
 #include "gp10b.h"
 
-static int
+int
 gp10b_clk_init(struct nvkm_clk *base)
 {
 	struct gp10b_clk *clk = gp10b_clk(base);
@@ -31,7 +31,7 @@ gp10b_clk_init(struct nvkm_clk *base)
 	return 0;
 }
 
-static int
+int
 gp10b_clk_read(struct nvkm_clk *base, enum nv_clk_src src)
 {
 	struct gp10b_clk *clk = gp10b_clk(base);
@@ -46,7 +46,7 @@ gp10b_clk_read(struct nvkm_clk *base, enum nv_clk_src src)
 	}
 }
 
-static int
+int
 gp10b_clk_calc(struct nvkm_clk *base, struct nvkm_cstate *cstate)
 {
 	struct gp10b_clk *clk = gp10b_clk(base);
@@ -57,7 +57,7 @@ gp10b_clk_calc(struct nvkm_clk *base, struct nvkm_cstate *cstate)
 	return 0;
 }
 
-static int
+int
 gp10b_clk_prog(struct nvkm_clk *base)
 {
 	struct gp10b_clk *clk = gp10b_clk(base);
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/clk/gp10b.h b/drivers/gpu/drm/nouveau/nvkm/subdev/clk/gp10b.h
index 178e3bcdbbf75..7c4184b356d87 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/clk/gp10b.h
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/clk/gp10b.h
@@ -15,4 +15,9 @@ struct gp10b_clk {
 
 #define gp10b_clk(p) container_of((p), struct gp10b_clk, base)
 
+int gp10b_clk_init(struct nvkm_clk *);
+int gp10b_clk_read(struct nvkm_clk *, enum nv_clk_src);
+int gp10b_clk_calc(struct nvkm_clk *, struct nvkm_cstate *);
+int gp10b_clk_prog(struct nvkm_clk *);
+
 #endif
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/clk/gv11b.c b/drivers/gpu/drm/nouveau/nvkm/subdev/clk/gv11b.c
new file mode 100644
index 0000000000000..c07a2ef5b7f36
--- /dev/null
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/clk/gv11b.c
@@ -0,0 +1,173 @@
+// SPDX-License-Identifier: MIT
+#include <subdev/clk.h>
+#include <subdev/timer.h>
+#include <core/device.h>
+#include <core/tegra.h>
+
+#include "priv.h"
+#include "gk20a_devfreq.h"
+#include "gk20a.h"
+#include "gp10b.h"
+
+static struct nvkm_pstate
+gv11b_pstates[] = {
+	{
+		.base = {
+			.domain[nv_clk_src_gpc] = 114750,
+		},
+	},
+	{
+		.base = {
+			.domain[nv_clk_src_gpc] = 204000,
+		},
+	},
+	{
+		.base = {
+			.domain[nv_clk_src_gpc] = 306000,
+		},
+	},
+	{
+		.base = {
+			.domain[nv_clk_src_gpc] = 408000,
+		},
+	},
+	{
+		.base = {
+			.domain[nv_clk_src_gpc] = 510000,
+		},
+	},
+	{
+		.base = {
+			.domain[nv_clk_src_gpc] = 599250,
+		},
+	},
+	{
+		.base = {
+			.domain[nv_clk_src_gpc] = 701250,
+		},
+	},
+	{
+		.base = {
+			.domain[nv_clk_src_gpc] = 752250,
+		},
+	},
+	{
+		.base = {
+			.domain[nv_clk_src_gpc] = 803250,
+		},
+	},
+	{
+		.base = {
+			.domain[nv_clk_src_gpc] = 905250,
+		},
+	},
+	{
+		.base = {
+			.domain[nv_clk_src_gpc] = 956250,
+		},
+	},
+	{
+		.base = {
+			.domain[nv_clk_src_gpc] = 1007250,
+		},
+	},
+	{
+		.base = {
+			.domain[nv_clk_src_gpc] = 1058250,
+		},
+	},
+	{
+		.base = {
+			.domain[nv_clk_src_gpc] = 1109250,
+		},
+	},
+	/* Only available on AGX sku's */
+	{
+		.base = {
+			.domain[nv_clk_src_gpc] = 1198500,
+		},
+	},
+	{
+		.base = {
+			.domain[nv_clk_src_gpc] = 1287750,
+		},
+	},
+	{
+		.base = {
+			.domain[nv_clk_src_gpc] = 1377000,
+		},
+	},
+};
+
+static const struct nvkm_clk_func
+gv11b_clk = {
+	.init = gp10b_clk_init,
+	.read = gp10b_clk_read,
+	.calc = gp10b_clk_calc,
+	.prog = gp10b_clk_prog,
+	.tidy = gk20a_clk_tidy,
+	.pstates = gv11b_pstates,
+	.nr_pstates = ARRAY_SIZE(gv11b_pstates),
+	.domains = {
+		{ nv_clk_src_gpc, 0xff, 0, "core", GK20A_CLK_GPC_MDIV },
+		{ nv_clk_src_max }
+	}
+};
+
+static const struct nvkm_clk_func
+gv11b_p3668_clk = {
+	.init = gp10b_clk_init,
+	.read = gp10b_clk_read,
+	.calc = gp10b_clk_calc,
+	.prog = gp10b_clk_prog,
+	.tidy = gk20a_clk_tidy,
+	.pstates = gv11b_pstates,
+	/* P3668 caps at 1109.25 MHz */
+	.nr_pstates = ARRAY_SIZE(gv11b_pstates) - 3,
+	.domains = {
+		{ nv_clk_src_gpc, 0xff, 0, "core", GK20A_CLK_GPC_MDIV },
+		{ nv_clk_src_max }
+	}
+};
+
+int
+gv11b_clk_new(struct nvkm_device *device, enum nvkm_subdev_type type, int inst,
+	      struct nvkm_clk **pclk)
+{
+	struct nvkm_device_tegra *tdev = device->func->tegra(device);
+	const struct nvkm_clk_func *func;
+	struct gp10b_clk *clk;
+	int ret, i;
+
+	/* BPMP default is max clock, so this effectively gets max frequency */
+	switch (clk_get_rate(tdev->clk) / GK20A_CLK_GPC_MDIV) {
+	/* P2888, full spec */
+	case 1377000:
+		func = &gv11b_clk;
+		break;
+	/* P3668, lower max clock */
+	case 1109250:
+		func = &gv11b_p3668_clk;
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	clk = kzalloc_obj(*clk);
+	if (!clk)
+		return -ENOMEM;
+	*pclk = &clk->base;
+	clk->clk = tdev->clk;
+
+	/* Finish initializing the pstates */
+	for (i = 0; i < func->nr_pstates; i++) {
+		INIT_LIST_HEAD(&func->pstates[i].list);
+		func->pstates[i].pstate = i + 1;
+	}
+
+	ret = nvkm_clk_ctor(func, device, type, inst, true, &clk->base);
+	if (ret)
+		return ret;
+
+	return 0;
+}

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261226-gv11b-devfreq-d1e6cb9beec8

Best regards,
-- 
Aaron Kling <webgeek1234@gmail.com>


