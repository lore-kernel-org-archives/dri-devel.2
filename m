Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C394606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 03:49:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C1sB5DHx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC44010E10A;
	Wed, 16 Dec 2026 03:49:19 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7FEEC10E10A;
 Wed, 16 Dec 2026 03:49:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 359624461F;
 Wed, 16 Dec 2026 03:49:13 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797392953;
 b=sGM0YuAZv8/yUup4PYUsVELP8Q5yOHAatDBLY8jBpUzIKiU/s8VNpo/yTozUNZCUXHpM
 lBQ7lJF/osLKlS92zL/XLu+muj7WLyT95M/tGvgO0nFV2XULX7DaW8jGJSwFsC7m7qpJ3
 I3IvKxcu97ih6/7qGhT184ULCthP+YmLmCjxfFKSwrjy7Bg1e2MvAULBfhqQRkduEH4F1
 aQpHFLCNW2wTwY3bNGJEXkNKQ2CgV0y6N5QzzLY8R79cy7iW5WKojFIlXB7Vx0BLlTrdZ
 AfolsH/R03nuP2vvQ4AXGJiMp5+K/MdnreZsy87kW1ZWMOcsZ1hTJ1UFnWdvCbYfXNg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797392953;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=FFF9bd1vkQC+PvKOcWwHLGx3KhCQZZip0mP33w6pil0=;
 b=hljUBXkwKFGP4YbkjIqzzERRHtmASBDEPYSRKHxnb+GH49f+9W+D7FHwZGn/oRo6ccmy
 hz/btprvGIQAE+DzEq8cAyQDkWurXo1cDlP3Fpu0Au6HJ/xe+0nVRPxW5uN3+gopw6ZNP
 5mwiPEWnrIaYEUq6i5faLKKJ7EhFUMD6T8F59OTqVYzc8BpDe0MUf1fbaFCx67r7f7MfW
 kHGny8pjyrI3GgmJ/KPcEEbA46rEt9Ei6JUMoNSQHHKW+WoEqQUABv0YIeZLxsUhaY+EA
 t9zTPJyhHwA7rxTw2xb5pbZzA2aVFJk9Ru/POVxPrmQ7hiPCJQX0i8Qaes6lHc/U7dw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 7D65B1F01562;
 Wed, 16 Dec 2026 03:49:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797392953;
 bh=FFF9bd1vkQC+PvKOcWwHLGx3KhCQZZip0mP33w6pil0=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=C1sB5DHx2n2GXmu3nih1T0nsUHOBUEHextrJjI0//xQo7rliSEAxhAjdSHRUmBop0
 IOpJhY/PehnKoSWgM2OvWP06+n6KgGYhZm1dyomR5msy8JmUyr2q8Qd9DdMVygLh2K
 Gnvn5JChU92YGNbaVPap43an7JYCq2HzZR/+VgAgck23u2NB8OSDYdta+8O0qogwRv
 JnOwdQjsZ64ZLfFb1aMZmuzqUJFOhhW73/Fn2iDlzIxw7GJLoMXGXSsylzp2+NASHs
 lnZJfU6HiX6RYyDCVpzVUPen0cN36YJJ0aPjxfJtbRj8uqSvBHjr/dt+F1hQJ+nosX
 2uczYngionaUg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id CEEA9544B4;
 Wed, 16 Dec 2026 03:49:11 +0000 (UTC)
From: Bagus Hanindhito via B4 Relay <devnull+hanindhito.bagus.my.id@kernel.org>
Date: Wed, 16 Dec 2026 03:49:12 +0000
Subject: [PATCH] drm/prime: Respect the max segment size in
 drm_prime_pages_to_sg()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-drm-prime-max-seg-v1-1-7d2d3894730b@bagus.my.id>
X-B4-Tracking: v=1; b=H4sIADcKImsC/yXMQQqDQAxA0atI1g04wxjEq4gLdaKNMCpJWwTx7
 p3a5Vv8f4KxChs0xQnKHzHZ1gz3KGB89uvMKDEbfOnJeUcYNeGukhhTf6DxjKEO0xCJKioD5G5
 XnuS4n233t72HhcfXbwTX9QWzF1FBdQAAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797392951; l=3438;
 i=hanindhito@bagus.my.id; s=20261208; h=from:subject:message-id;
 bh=Qb4b0MTdoqja1HaJ6Zp9UQh0CAyrPuN44LcM3BdhhNg=;
 b=kE9v7BPZWtAeHSkPqLdBT3IRLNCWhfOn9Ek60QzbZC2K9KxSde0m21zTUXu8mhPOi9EZAISqv
 VeWFnrF/TgUDDxgl07qE64ggxzbow3POA4hCIUL9cTjQJP9m7a2luQ0
X-Developer-Key: i=hanindhito@bagus.my.id; a=ed25519;
 pk=0+Cz2ZVMrTO0M0BA4K5O3pTzRtODR/t9e15u1KX/sz4=
X-Endpoint-Received: by B4 Relay for hanindhito@bagus.my.id/20261208 with
 auth_id=1807
X-Original-From: Bagus Hanindhito <hanindhito@bagus.my.id>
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
Reply-To: hanindhito@bagus.my.id
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bagus Hanindhito <hanindhito@bagus.my.id>

drm_prime_pages_to_sg() limits the segments of the sg table it builds
with dma_max_mapping_size(). That is the largest mapping the DMA backend
can handle, and the direct and IOMMU backends return SIZE_MAX for it
unless swiotlb bounce buffering is used. The segment size limit that
drivers set with dma_set_max_seg_size() is not used, so physically
contiguous pages are merged into segments of up to 4 GiB - 4 KiB.

xe sets that limit to 2 GiB - 4 KiB, because with larger segments the
padding that iommu_dma_map_sg() adds for the segment boundary can
overflow the 32-bit sg->length. Its dma-buf exports of system memory
BOs did not get the limit, and a second GPU behind an IOMMU failed to
import BOs larger than 4 GiB. A pending xe fix builds that sg table
itself [1].

Use the smaller of the two limits, min_not_zero() of
dma_max_mapping_size() and dma_get_max_seg_size(), as suggested for
the same code in videobuf2 [2].

Drivers that do not call dma_set_max_seg_size() get the default limit
of 64 KiB, which is also the PCI default, so their exported sg tables
can have more and smaller segments than before.

[1] https://lore.kernel.org/all/20261215-xe-dmabuf-segsize-v2-1-bfeb50d8494d@bagus.my.id/
[2] https://lore.kernel.org/all/deb735ce-7de1-e59a-9de4-1365b374b417@arm.com/

Suggested-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Bagus Hanindhito <hanindhito@bagus.my.id>
---
Matt suggested this as a follow-up to the xe dma-buf fix [1], which
works around the same problem inside xe.

Tested on two Arc Pro B70 GPUs with the Intel IOMMU in DMA translation
mode: a drm-tip kernel with this patch, but without the xe fix, imports
host buffers of 1 GiB, 4 GiB + 4 MiB, 8 GiB and 12 GiB on the second
GPU, and the copies to and from them are correct, with no DMAR errors.
Without either patch, the 8 GiB import hangs in VM_BIND.

Two notes on the effect on other drivers:

- amdgpu, i915, msm, panthor and vmwgfx set the limit to UINT_MAX, so
  their segments do not change.

- Drivers that use this helper without calling dma_set_max_seg_size(),
  for example radeon and nouveau, now get 64 KiB segments.

[1] https://lore.kernel.org/all/20261215-xe-dmabuf-segsize-v2-0-bfeb50d8494d@bagus.my.id/
---
 drivers/gpu/drm/drm_prime.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
index e27bda342..e35274db7 100644
--- a/drivers/gpu/drm/drm_prime.c
+++ b/drivers/gpu/drm/drm_prime.c
@@ -858,8 +858,17 @@ struct sg_table *drm_prime_pages_to_sg(struct drm_device *dev,
 	if (!sg)
 		return ERR_PTR(-ENOMEM);
 
-	if (dev)
-		max_segment = dma_max_mapping_size(drm_dev_dma_dev(dev));
+	if (dev) {
+		struct device *dma_dev = drm_dev_dma_dev(dev);
+
+		/*
+		 * Respect both the largest mapping the DMA backend can handle
+		 * (limited when swiotlb bounces) and the segment size limit
+		 * that the driver sets with dma_set_max_seg_size().
+		 */
+		max_segment = min_not_zero(dma_max_mapping_size(dma_dev),
+					   (size_t)dma_get_max_seg_size(dma_dev));
+	}
 	if (max_segment == 0)
 		max_segment = UINT_MAX;
 	err = sg_alloc_table_from_pages_segment(sg, pages, nr_pages, 0,

---
base-commit: 49f94d85d71d12f81dd98decf285a86d757a41ab
change-id: 20261216-drm-prime-max-seg-484fbd665604

Best regards,
--  
Bagus Hanindhito <hanindhito@bagus.my.id>


