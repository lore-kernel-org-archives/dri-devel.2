Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01272606A32C
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:00:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=njadhl2s
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 22949112D5A;
	Fri,  4 Dec 2026 08:00:11 +0000 (UTC)
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com
 [209.85.128.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5129C10E18B
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 06:24:30 +0000 (UTC)
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bb702a7548so1458425e9.1
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 22:24:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796365469; x=1796970269; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IMzzln1Levg/sAktRkxJQAkuuVCVOozzAHUtI4/FXTc=;
 b=njadhl2s7JbVkrBp1yBccFHj32NXuf5UQHIy9q50CrOebPjrgTyUQ7KSqgqpJ0u6aR
 qQEDkAa9yaRltSvS/GiEXKW5CUy5HhS2TBX0I9GrdSpHbeo5hlESeJpH/BQ0KA1f/fMa
 SCWYKd6IsxMGZ4I7XHYcF6QE7/3iWvUJwxBEmIa2hvgDzDQtSHUZ+XP8/9mnttIpCC28
 lDyt3UglQQdoXfxbQzZ08oykPgr4he0f2Cc6JcICtY8EFWrs2VOfeReIttEhqmUoeUMu
 xO+nVPNwb9BYE8vLrmS75zBkmM/g/A5Vw1+Iw91AX6QA++odoakQ/hTO6O1dU30mCj3i
 A8WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796365469; x=1796970269;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=IMzzln1Levg/sAktRkxJQAkuuVCVOozzAHUtI4/FXTc=;
 b=O6M5cCQGHNxF/UwufOojVFf5jw6VHqtlTNQuiRi4T4AP5qoZ6NbxzOm6F7KeH79l50
 TsRvJBTKIwdat2Xdn++5QOoY0B5C4m96SqWO+u/HXt5m5BpvxWSxqW/QxEKsDLtpVJSi
 +UCGSDjm/JyGhGXF+b+vy20wD+TVjPbuyc/f8rfdUToXpX6SgZmV7BK3P+qwaz05BOo5
 EbNgSs7gg7XhiRTVpLsmyLepEvJlZ8FD+f8NNvQ+7iydOxOLGgWY0oPRerA9SvGhMvMy
 d+Bqcat89VKJxi2XpbaWKHjzeXl6NaKDnCaCngsv6G0yjFF8LBoe76RRuJf7o1/x3V46
 Th6g==
X-Forwarded-Encrypted: i=1;
 AL+hErEvIUUpRywJKq8fChsSsd+YmDtI0yzP0rlQ0TtBBCMvpvmHwbykp04tax//BlmF97mo1lggsjlXHm0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/6EO+DXJ6qPfPVqvXslgvlHTMYupGZXJEJC7I8Kuc8YKRYUkBv
 wvSuc/TOZ85uLYZNmNL1Wu4f+zdWoGGtrXiWI/ZP2ceBNRlpF2DCKbY=
X-Gm-Gg: AZFdTZcY40Vihok9VuYKtJrCcHa/gts3zZUTK/LzftTb2+qsKEWg+53rqKV+WWqaNf4
 7GeT6Bg5nqiDE6yQWwazCqm43Hg6y/fW+LO5Lzu53Z2WTVHF5fz34fafR1RVoKUlRqqP/aM42N2
 Q/tQaTlAAqVLHyrReWx+Rd+mKUfgsMNMOwy2PSprpAkH3ZyMBf5DbaKRaXd5TgFipAM3MX12fD/
 FLDUOJ5dbCmDVgzuUI58kf8JETUsNLChY19+8Y75j2CpFHQnQ4yrtaUM78T8rZlRAjVUIGfW7m8
 N9m2xOuj/njEisLbh33xrqrDJnJEY04W59iniMXd3grQx7DOTNTlkZqpd8D8Y4tQbypXRJEG2WU
 oTNT5f3RoArIlUjNNGL1pQQGjj1LXsJqCzPOPBcJ8CTyljWoFi1u4gmw2T4vowKa9trsHOnAVmd
 bQY9Iu48FjXiL3ZkpRq/WIT1nb0+FvRoQa2Ne38HYLs5lY068XPRaybPffniVmuCGXsg5TKk/RM
 zjEJgg1YHZMw/DE56wfCo+YmqziGJ/3PtTTx0prOX8LuMXx1ccLwU5ixkAu/by2XxhcyB7aKqdP
 0ahyWzik5Q5kjo9ellnKRXm5Fb1VT8nih9HCh8dpQR/RWgU4q1mKt6PxevPwLaevK4aX67/9z6F
 NKoZYqqTSSK4=
X-Received: by 2002:a05:600c:8b48:b0:4a1:dbdf:17a8 with SMTP id
 5b1f17b1804b1-4bbeb6ee379mr16481705e9.2.1796365468544; 
 Thu, 03 Dec 2026 22:24:28 -0800 (PST)
Received: from localhost.localdomain ([151.43.68.108])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174c08b17sm3271445f8f.54.2026.12.03.22.24.26
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 03 Dec 2026 22:24:28 -0800 (PST)
From: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
To: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, Sandy Huang <hjc@rock-chips.com>,
 Heiko Stuebner <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: Damon Ding <damon.ding@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jiaxing Hu <gahing@gahingwoo.com>,
 iommu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
Subject: [RFC PATCH 1/3] iommu/rockchip: Report the reserved regions from the
 devicetree
Date: Fri,  4 Dec 2026 07:24:08 +0100
Message-ID: <172d332977751cca112c89e91aaff8f3ab71c1a0.1796334467.git.pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796334467.git.pavone.lawyer@gmail.com>
References: <cover.1796334467.git.pavone.lawyer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 04 Dec 2026 07:59:46 +0000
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

The driver has no .get_resv_regions callback, so a reserved-memory node
that lists a device in "iommu-addresses" is ignored: the region is
neither kept out of the IOVA allocator nor mapped 1:1 in the default
domain.

This matters for the VOP when the bootloader leaves a window scanning
out of its own framebuffer. On RK3588 the default DMA domain is
installed on the VOP MMU as soon as the MMU is resumed, with an empty
page table, and the running scanout faults. On a ROCK 5B+ started from
EDK2 this shows as

  rk_iommu fdd97e00.iommu: Enable stall request timed out, status: 0x00001d
  rk_iommu fdd97e00.iommu: Enable stall request timed out, status: 0x00030b

Use of_iommu_get_resv_regions() as the callback, so that the core maps
such a region before the MMU is enabled: the probe does not touch the
hardware, and the page table is first loaded from the runtime resume.

The driver is devicetree only, and calling the OF helper directly,
instead of going through iommu_dma_get_resv_regions(), lets a consumer
read the regions on 32-bit ARM too, where IOMMU_DMA is not available.
The default domain is not a DMA domain there, so the core maps nothing
and this patch alone changes nothing on 32-bit ARM.

The IOVA space of the driver is 32 bits wide, so a region above 4 GiB
cannot be mapped 1:1. Nothing checks for that here.
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b142ad..757532a86975c 100644
--- a/drivers/iommu/rockchip-iommu.c
+++ b/drivers/iommu/rockchip-iommu.c
@@ -20,6 +20,7 @@
 #include <linux/mm.h>
 #include <linux/init.h>
 #include <linux/of.h>
+#include <linux/of_iommu.h>
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -1204,6 +1205,7 @@ static const struct iommu_ops rk_iommu_ops = {
 	.probe_device = rk_iommu_probe_device,
 	.release_device = rk_iommu_release_device,
 	.device_group = generic_single_device_group,
+	.get_resv_regions = of_iommu_get_resv_regions,
 	.of_xlate = rk_iommu_of_xlate,
 	.default_domain_ops = &(const struct iommu_domain_ops) {
 		.attach_dev	= rk_iommu_attach_device,
-- 
2.54.0

