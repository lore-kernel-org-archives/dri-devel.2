Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B58B606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:44:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uDSaEI9B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 48B1A10FBD4;
	Tue,  8 Dec 2026 15:43:48 +0000 (UTC)
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com
 [209.85.128.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 102B010E55D
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 10:28:11 +0000 (UTC)
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4a35a60499eso4163575e9.0
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 02:28:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796380089; x=1796984889; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aTxV1hNK+rCkU/wH8FY8SWfUMcEQ3ifwPgxwMRAf86s=;
 b=uDSaEI9B3vtxZV8jv2k4Agdn3Sb13ky23qJpcRPjbL5FUvuRMO4Rj1rQNRuB8waak8
 MfmNAJp0cnDSLaPPNPhmEAVttA/EU++IlsTEdF0E1eapz0suv3bwi/OjIRPacgrViv2E
 6l+E6GaUUE+G+fuRHfAdXwL7/L0GMrLy3eBjkBjYzjc+WYjp8pVz3bzWdJobe1eUdxud
 9tk8G3KL+it88uvhm+kzaW23otElik9Z400T1mL+he/66UTBinIQ1bm+4u6g9Kc0HSjQ
 VaYRl3YXVzCeHfZ7tGkJaBwGQzEBOrkxo0mJgD05q9MRy+VoJBMdfFDlzg8u1J5vcFB6
 992g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796380089; x=1796984889;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=aTxV1hNK+rCkU/wH8FY8SWfUMcEQ3ifwPgxwMRAf86s=;
 b=dAd75BLmuVnsX9okbIgADboB8CRaDjlP6gmBTRQZje8aeYMl0xkSslpJYBblfPfUIA
 kMR0TJ3cQ0luvQGsy/IeVcg0cr6GVlEToOYyTnNcJbbAtuHElu3F3JF1Vzdmh2NC0zcF
 zr3glHalV8YXqXAQ+phC7lBQpS5xL186V8z4NQNY7xfb8ZVjT3GadX1a89whNEKSbeKs
 jpFMu3eXLR2ZTisPzmDnxn+t9zSOTFN108W/PLuSP+s29zPGUHV4YKtJURW8nOQrF/Ic
 uwIP0Sh1yVidfqy0FdGPkJQt2uKBIQy/IDaQ0qX44+d1HjN8JIh8UDdBv9+wLky6zJda
 wi/g==
X-Forwarded-Encrypted: i=1;
 AL+hErGVwBQNX43I+AHaNwGpues4MOD5CedRvzw/k7QJ3bDChbgV0F+10NcVzDrvZ8QqC6n4NwvTcSBade8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/fgf8WZv+AroZm2MpGNmx6cRWhMoYvN2J2R7BmkjlYkIj0136a
 jnwPKbRMY4h2PbRJ+5w3Iyc+wtTlMPqiYSAF3gBipiAN7NL3uetS4zk=
X-Gm-Gg: AZFdTZdJvw3eqde/TGtPFnLh+h9aS4XVWMlmYheM3BPSqf6r/cQvzdq54YUaU2Ok+8e
 /k0TpcGxoMZnW6MDF1ADFPEcbyd2tSCVti+TdDqiFpJWskdyHPvE4gXM3M9X239tc3smTjVJxhb
 4OuCQyQUh8xFiHqMt4CSSg8yj3p3pDHtA4CEbptsYZOtDxUfGTCx6deJdL4MBZeLIJRtw+Hwcwh
 LFQhvKxeJAzNdkb2VR36E16wVwHwfzhU7irr13pyM18wtAz6gnqaiC4Q7i2aBVZPCAAMkHCjL3A
 EcLdK5zvVvV5Bow99t07DynTFsQy8WU6AsOWlXme1vz18aR6u5ujhEDw2SEhBvd/kbJOud//blH
 xNGZvk+3r9XMgpRwFe3KTgZYV9RmgKh0ayQRfWRCoOfQPWL3RvI6MLgl8IMAHrrkFT4lbcGmVEV
 Bj2up7H76cYuwgVwuqG8dJtAt4SchC33wLRtmhLbrhiSS5rgySQygtdH83A4IufNbSr56O5Iclp
 iq7S+6T3fCZYRb7aP54Os2uxXpqGPyk9HHyj4vyUuI3AGFSmlikMQZO1BDH6ucbmyCfSJ8HdBVv
 02LHoRn3DozuyUQR8GC/kgKAokvCixE/HVBvld0XXQAyjU1pbSSq/zlJGyeKTEj3g0gxLz404x8
 ToJT+6gJmD1e7QMF6
X-Received: by 2002:a05:600c:c104:b0:4bb:e63a:eb62 with SMTP id
 5b1f17b1804b1-4bbeb8f592emr22580325e9.30.1796380089370; 
 Fri, 04 Dec 2026 02:28:09 -0800 (PST)
Received: from localhost.localdomain ([151.57.87.193])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00df154sm157625515e9.14.2026.12.04.02.28.07
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 04 Dec 2026 02:28:08 -0800 (PST)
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
Subject: [RFC PATCH v2 1/3] iommu/rockchip: Report the reserved regions from
 the devicetree
Date: Fri,  4 Dec 2026 11:27:51 +0100
Message-ID: <20261204102757.47697-2-pavone.lawyer@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204102757.47697-1-pavone.lawyer@gmail.com>
References: <20261204102757.47697-1-pavone.lawyer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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

The driver has no .get_resv_regions callback, so the iommu core ignores
a reserved-memory node that lists a device in "iommu-addresses". A
bootloader framebuffer that the VOP still scans out is then not mapped
in the default domain, and the VOP MMU faults on it.

Report the regions with of_iommu_get_resv_regions(). It is called
directly, not through iommu_dma_get_resv_regions(), so that the DRM
driver can read the regions on 32-bit ARM too.

The IOVA space is 32 bits wide and the page table index would wrap a
higher address. So drop a direct region that does not fit, with a
warning, clip a reserved one that crosses 4 GiB and drop one above it.
Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
---
 drivers/iommu/rockchip-iommu.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
index 1fa3110b142ad..2df71a3e62e2e 100644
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
@@ -1198,12 +1199,43 @@ static int rk_iommu_of_xlate(struct device *dev,
 	return 0;
 }
 
+static void rk_iommu_get_resv_regions(struct device *dev,
+				      struct list_head *head)
+{
+	struct iommu_resv_region *region, *next;
+	LIST_HEAD(regions);
+	LIST_HEAD(drop);
+
+	of_iommu_get_resv_regions(dev, &regions);
+
+	/* The IOVA is 32 bits wide, see rk_iova_dte_index() */
+	list_for_each_entry_safe(region, next, &regions, list) {
+		if (region->start <= DMA_BIT_MASK(32) &&
+		    region->length - 1 <= DMA_BIT_MASK(32) - region->start)
+			continue;
+
+		if (region->type == IOMMU_RESV_RESERVED &&
+		    region->start <= DMA_BIT_MASK(32)) {
+			region->length = DMA_BIT_MASK(32) - region->start + 1;
+			continue;
+		}
+
+		dev_warn_ratelimited(dev, "ignoring reserved region %pa+%#zx beyond 4 GiB\n",
+				     &region->start, region->length);
+		list_move_tail(&region->list, &drop);
+	}
+
+	iommu_put_resv_regions(dev, &drop);
+	list_splice_tail(&regions, head);
+}
+
 static const struct iommu_ops rk_iommu_ops = {
 	.identity_domain = &rk_identity_domain,
 	.domain_alloc_paging = rk_iommu_domain_alloc_paging,
 	.probe_device = rk_iommu_probe_device,
 	.release_device = rk_iommu_release_device,
 	.device_group = generic_single_device_group,
+	.get_resv_regions = rk_iommu_get_resv_regions,
 	.of_xlate = rk_iommu_of_xlate,
 	.default_domain_ops = &(const struct iommu_domain_ops) {
 		.attach_dev	= rk_iommu_attach_device,
-- 
2.54.0

