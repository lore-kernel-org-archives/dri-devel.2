Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1ECB606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OqxjUV9u
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0C9B8113BB0;
	Fri, 18 Dec 2026 23:41:41 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5803B113BAC;
 Fri, 18 Dec 2026 23:41:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 40F1C415CD;
 Fri, 18 Dec 2026 23:41:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797637294;
 b=zmiADhgNF5YJ025IRHxDRGZtmHbIlhSxLngo+9EJUbEDjsTGduDWAPWKqVkPRMcOl4Ni
 qk9fyguV0kW+tMKuB5YkoQNexh6uPNArveGA+nbFtoZ3YNcUGLncRprVB6o+bIfxA5LzC
 jjYyN2zRRN5GGNj4mWSXe1J/QlIbvberdavYEtDSRUUJG3a5uAo7CkBMibCFM6F0Q5A0H
 EdA5zlw9rG1qaID6qsa4FMIT1K65NYQYQ5h7PylXDAE/rM9C4BDNkmc0t3fVboEjjMRaz
 FSGTx22ZN8c7Xm4oKtzitIObLoaUDwk89qBb/2Rf6Mpxy+93sCcfRTMw32Q2mwuSVzA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797637294;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=pbN9A61qos4EUNLC5sZQbSpHHoiCvp9jt+94YX+Sg8w=;
 b=hO48tZv0wEIddgihGTIVFAVDT/r3hg98Vtqo76oS4ureocz4yPyFCQ2xxrEhWywNCsYA
 yMcG2IrdBIqRlgbg3uShdCj9eP80npZ0T7jAvAtvdvl2eRbOeM0/oRkytcqNWXgsb+cKq
 v6RkPZdqMWUAnfVqfwkwcq0wIZ5CmVzMJvvQtc7L7EluIpEVl/L+yckdGJ01W3nE9018h
 6wafY2soKRFx0wqVQxHU+p+Zb0PDLBORjuO1mno/rueSFV7rmkslH3muHebVNhbWBB8HV
 Ib+zTOha1kgbO++X0E7CnLObqdtk+0W92zmaKDan3i9ClW8om/PZG/nKVd7mtZybp2w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 871C51F000DA;
 Fri, 18 Dec 2026 23:41:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797637294;
 bh=pbN9A61qos4EUNLC5sZQbSpHHoiCvp9jt+94YX+Sg8w=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=OqxjUV9uZaQTbyLxZ5LCf/QFnYIminVlFnBlMh59yAlEgDK3eL04ugZylT57wcnk8
 73fONSwa2Tyj/1GJcrrP7s6Yx8M4OV13trteusagjNdIEfFqG+3baQDk1MGxiAJnu1
 TL1vxcFEHBDvwDIPc8RmczVvxvPl9pMdbb2IDqw/c2OGmGoqPTfwst88IvJYVowcGg
 uLyjLtK5ywSll1DkzGeHcSasdH14qJfkyWu3At432/ZLEalgZh0Y3ubLgLqoDQXFUt
 SXYOSGdL+dA+wYX+Et9tka0yUdeVXvU6pTBJGk+JG+sUEjJTZvcdR8hve+Zcz5Sjgf
 OCHgDGM1D6e8Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D6FDA555A8;
 Fri, 18 Dec 2026 23:41:32 +0000 (UTC)
From: Bagus Hanindhito via B4 Relay <devnull+hanindhito.bagus.my.id@kernel.org>
Date: Fri, 18 Dec 2026 23:41:32 +0000
Subject: [PATCH v2] drm/prime: Limit segments in drm_prime_pages_to_sg() to
 2 GiB - 4 KiB
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-drm-prime-max-seg-v2-1-3d82ced087ca@bagus.my.id>
X-B4-Tracking: v=1; b=H4sIAKvEJWsC/32OQQ6DIBREr2JY9xtBirar3qNxIfJVmqCGr0Zjv
 HvB7rt8ycybORiht0jsmRzM42rJjkMAcUtY09dDh2BNYCYyobjgCox3MHnrEFy9AWEHspStNkr
 dVSZZ6E0eW7tdznf1Y1r0B5s5imKitzSPfr9GVx5z//wrBw6FESYvH7LIM/3SdbdQ6vY0fKvO8
 /wCDni8IMYAAAA=
X-Change-ID: 20261216-drm-prime-max-seg-484fbd665604
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 intel-xe@lists.freedesktop.org, Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Robin Murphy <robin.murphy@arm.com>, 
 Bagus Hanindhito <hanindhito@bagus.my.id>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797637292; l=4225;
 i=hanindhito@bagus.my.id; s=20261208; h=from:subject:message-id;
 bh=6JAhLj15vCs2rqCQPwmFb/xCbn7aYxPmb5uVkRHNvbI=;
 b=HLlhJ1ZCRnUAu4XtLVVMwuEy6doCqRDu6tdgPsPJ4hDMVcoi6WYIF/fR4UNlxTjpBhe7SCJNu
 Q4ko1/tRmCmDzuyJXVsjIGWlRwOiR1vVXjLS7H26pKJoXq9vdNcE4e6
X-Developer-Key: i=hanindhito@bagus.my.id; a=ed25519;
 pk=0+Cz2ZVMrTO0M0BA4K5O3pTzRtODR/t9e15u1KX/sz4=
X-Endpoint-Received: by B4 Relay for hanindhito@bagus.my.id/20261208 with
 auth_id=1807
X-Original-From: Bagus Hanindhito <hanindhito@bagus.my.id>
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
Reply-To: hanindhito@bagus.my.id
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bagus Hanindhito <hanindhito@bagus.my.id>

drm_prime_pages_to_sg() limits the segments of the sg table it builds
with dma_max_mapping_size(), which is SIZE_MAX for the direct and IOMMU
backends unless swiotlb bounce buffering is used. Because
sg_alloc_table_from_pages_segment() takes max_segment as an unsigned
int, physically contiguous pages are merged into segments of up to
4 GiB - 4 KiB.

The table is mapped with the importer's device. When that device is
behind an IOMMU, iommu_dma_map_sg() adds the padding for the segment
boundary, 4 GiB for PCI devices, to the length of the previous segment.
With segments that large the sum can overflow the 32-bit sg->length,
and the mapping fails with -EOVERFLOW. Segments longer than the
importer's max_seg_size also break the merging in __finalise_sg(),
where max_len - cur_len wraps around. With xe on both sides, a second
GPU behind an IOMMU failed to import system memory BOs larger than
4 GiB.

Limit the segments to 2 GiB - 4 KiB. A segment plus its padding then
stays below 4 GiB, and the segments are no longer than the max_seg_size
that xe sets for the same reason. The exporter's own max_seg_size is
not used, because the limits that matter are the importer's.

Suggested-by: Matthew Brost <matthew.brost@intel.com>
Suggested-by: Christian König <christian.koenig@amd.com>
Signed-off-by: Bagus Hanindhito <hanindhito@bagus.my.id>
---
Tested on two Arc Pro B70 GPUs with the Intel IOMMU in DMA translation
mode, on drm-tip with this patch but without the pending xe fix [1]:
the second GPU imports host buffers of 1 GiB, 4 GiB + 4 MiB, 8 GiB and
12 GiB, five times in a row, with correct data and no DMAR errors or
warnings. With a limit of exactly 2 GiB, the first import above 4 GiB
crashes in VM_BIND because of the __finalise_sg() wrap-around described
in the v1 thread.

For other drivers, only physically contiguous runs longer than
2 GiB - 4 KiB are split, so most tables do not change.

[1] https://lore.kernel.org/all/20261215-xe-dmabuf-segsize-v2-0-bfeb50d8494d@bagus.my.id/

Changes in v2:
- Use a fixed limit of 2 GiB - 4 KiB instead of the exporter's
  max_seg_size, because the table is mapped with the importer's device
  (Christian, Robin).
- Drop the swiotlb remark (Christian).
- Link to v1: https://lore.kernel.org/all/20261216-drm-prime-max-seg-v1-1-7d2d3894730b@bagus.my.id/
---
 drivers/gpu/drm/drm_prime.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
index e27bda342..12425711f 100644
--- a/drivers/gpu/drm/drm_prime.c
+++ b/drivers/gpu/drm/drm_prime.c
@@ -30,6 +30,7 @@
 #include <linux/dma-buf.h>
 #include <linux/rbtree.h>
 #include <linux/module.h>
+#include <linux/sizes.h>
 
 #include <drm/drm.h>
 #include <drm/drm_drv.h>
@@ -851,17 +852,25 @@ struct sg_table *drm_prime_pages_to_sg(struct drm_device *dev,
 				       struct page **pages, unsigned int nr_pages)
 {
 	struct sg_table *sg;
-	size_t max_segment = 0;
+	size_t max_segment = SZ_2G - PAGE_SIZE;
 	int err;
 
 	sg = kmalloc_obj(struct sg_table);
 	if (!sg)
 		return ERR_PTR(-ENOMEM);
 
+	/*
+	 * This is just another hack for the sg_table abuse of DMA-buf: the
+	 * table is mapped with the importer's device, so the exporter can't
+	 * know its segment limits. Keep the segments below 2 GiB, because
+	 * iommu_dma_map_sg() adds the padding for the segment boundary (4 GiB
+	 * for PCI devices) to the length of the previous segment, and that
+	 * has to fit into the 32-bit sg->length. 2 GiB - PAGE_SIZE also does
+	 * not exceed the max_seg_size that drivers like xe set.
+	 */
 	if (dev)
-		max_segment = dma_max_mapping_size(drm_dev_dma_dev(dev));
-	if (max_segment == 0)
-		max_segment = UINT_MAX;
+		max_segment = min_not_zero(max_segment,
+					   dma_max_mapping_size(drm_dev_dma_dev(dev)));
 	err = sg_alloc_table_from_pages_segment(sg, pages, nr_pages, 0,
 						(unsigned long)nr_pages << PAGE_SHIFT,
 						max_segment, GFP_KERNEL);

---
base-commit: 49f94d85d71d12f81dd98decf285a86d757a41ab
change-id: 20261216-drm-prime-max-seg-484fbd665604

Best regards,
--  
Bagus Hanindhito <hanindhito@bagus.my.id>


