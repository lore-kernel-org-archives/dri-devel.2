Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC4E7606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 19:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a/P01HGq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4CE2310FDB2;
	Tue,  8 Dec 2026 19:55:43 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A06F410FDBC;
 Tue,  8 Dec 2026 19:55:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 20A37612F9;
 Tue,  8 Dec 2026 19:55:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796759733;
 b=gBXpYiwvOFRNRrzZioZx52Ojbyp85Zu7SD2J+jhzI6pkZ9fGvtK8ahk2xF0GbX0KR9Ru
 7bmFn4wWtV7crSnf80RBNL5N8ihLcmtGffJxK7UqkRPsOlpssEHyzfxo3T8J+dWFQ+8lf
 1N/7PIIElB8keRb7qHQf8EO8a87FdXXKUZoliCo7XQH++u9geSghlMVFXKelJcY+yBtaV
 FH8EarbZ1CqXptlop2qVYqQX75CVB8Nn/L5TLGl6kZaRxoQFYb8rQv4givq8RvC4TDmV1
 z/W+NEINbE9vqRywuequLqX7dMSscsX9gkhwqsIGbM78IXdvh/2hIzdlG+L0OZmbm8w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796759733;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=4R/q9Jnm5tiboWsdsVs349DCN+yfSQajRaf4627B7RQ=;
 b=CPS3hxmQ6mJcyW+PCXdMlMwbm3c4eQTH7clgR/FG2xQHAvPmQUk/7oD9AYM2V2ObtYf5
 kHiovo/2zpxvaTTdrjzF3bztuUGPeGtMTLsN9a4EGfoA/7+kMgckjCiR1G+n8bhLVkQ+D
 ijKbj0LXrFB8PoJWv434gLZ9UVavsMvj1M3VZ64ceAwcmpaBDSaqj6c5w5V6m77cF+0lR
 UZXW8sbVARe92mr5icg8MF/4qQK4RVEhOZkSiN0cbEnRlsgnl9BC+RBhL35zUIvbNIAQ5
 b3Bt+jjdVx+Prm8taGARxI2BfE3pjWtuVhH0HVX3/ql4hCRdJHg/T9fc8ox9xXKmaNg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 50F491F00936;
 Tue,  8 Dec 2026 19:55:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796759733;
 bh=4R/q9Jnm5tiboWsdsVs349DCN+yfSQajRaf4627B7RQ=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=a/P01HGqjnouNyKvV8Jfl5y5uDK/m7v+J8zM2EI/haZDjEvJxHRSZfbt19y+iJ7CT
 jEF6Nu7TsUo5zuj//s9qeJla44OFKsdw/koC2q06yG3T3n19XtYJGKAVaId3IKzG8n
 SZOTSssK3TLqMnhwl2VWfVAJJcpBZ0BqkbxqGcEbdKzuGkVGxsvfujRkZBaLWe25tx
 81iImESW4ij/A7+5N4cv/AVLH1sHyG05/iRvp42ulFa0PrJjGCpQFYWv1ko10qER79
 vLCUp//W4VCT6U6Ba7txx+vqI+1GiJFWmhM+yUnE9LAQoYwQRpq5foTWhMkf+kki6Y
 0MXJTNcSFYM1w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D085751520;
 Tue,  8 Dec 2026 19:55:32 +0000 (UTC)
From: Bagus Hanindhito via B4 Relay <devnull+hanindhito.bagus.my.id@kernel.org>
Date: Tue, 08 Dec 2026 19:55:24 +0000
Subject: [PATCH 1/2] drm/xe: Limit the sg segment size of dma-buf mappings
 of TT BOs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-xe-dmabuf-segsize-v1-1-e2c3d54001b5@bagus.my.id>
References: <20261208-xe-dmabuf-segsize-v1-0-e2c3d54001b5@bagus.my.id>
In-Reply-To: <20261208-xe-dmabuf-segsize-v1-0-e2c3d54001b5@bagus.my.id>
To: Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Bagus Hanindhito <hanindhito@bagus.my.id>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796759732; l=3040;
 i=hanindhito@bagus.my.id; s=20261208; h=from:subject:message-id;
 bh=IMSVs+X3NFnwTZ33SjDZfuUknQaRqMoKv+K2LCt6h+Y=;
 b=B7NmWRFEDAS0xMYDTnqyg6KqAcXp/snPhfl8shR3KT4S9LwzLbt28nhK0WTVZ5+FhbAwM0/gX
 xnVjesBoJkkDZnPKOKc+OChaJKU+n400JSCKE4ZyNxl+KftZciXuAQs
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bagus Hanindhito <hanindhito@bagus.my.id>

xe_dma_buf_map() builds the sg table of a BO in XE_PL_TT with
drm_prime_pages_to_sg(), which merges physically contiguous pages into
segments of up to UINT_MAX & PAGE_MASK bytes. When the importer is
behind an IOMMU, iommu_dma_map_sg() pads segments so that none of them
crosses the importer's DMA segment boundary (4 GiB for PCI devices) and
adds the padding to the length of the previous segment. With segments
larger than 2 GiB this overflows the 32-bit sg->length.

Without commit 1c8f6308e557 ("iommu/dma: Catch scatterlist length
overflows") the length wraps, iommu_map_sg() maps less than the
allocated IOVA range and the error path frees the IOVA range without
unmapping it. Every retry of the mapping then logs
"DMAR: ERROR: DMA PTE for vPFN 0x... already set" once per page. With
that commit the mapping fails with -EINVAL. Either way a second GPU
cannot import the BO.

This is the overflow that xe_sg_segment_size() already avoids for the
sg tables of xe's own TT mappings. Build the dma-buf sg table with
sg_alloc_table_from_pages_segment() and the segment size limit of the
importing device.

Seen with two Arc Pro B70 GPUs and the Intel IOMMU in DMA translation
mode: an 8 GiB host USM allocation in a Level Zero context spanning both
GPUs, used from the second GPU, made VM_BIND on that GPU fail. With this
patch, host buffers of 4 GiB + 4 MiB, 8 GiB and 12 GiB copy correctly to
and from the second GPU, with no DMAR errors.

Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9944
Cc: stable@vger.kernel.org
Signed-off-by: Bagus Hanindhito <hanindhito@bagus.my.id>
---
 drivers/gpu/drm/xe/xe_dma_buf.c | 24 +++++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_dma_buf.c b/drivers/gpu/drm/xe/xe_dma_buf.c
index 90c9b90de..1339b0b48 100644
--- a/drivers/gpu/drm/xe/xe_dma_buf.c
+++ b/drivers/gpu/drm/xe/xe_dma_buf.c
@@ -138,11 +138,25 @@ static struct sg_table *xe_dma_buf_map(struct dma_buf_attachment *attach,
 
 	switch (bo->ttm.resource->mem_type) {
 	case XE_PL_TT:
-		sgt = drm_prime_pages_to_sg(obj->dev,
-					    bo->ttm.ttm->pages,
-					    obj->size >> PAGE_SHIFT);
-		if (IS_ERR(sgt))
-			return sgt;
+		sgt = kmalloc_obj(*sgt);
+		if (!sgt)
+			return ERR_PTR(-ENOMEM);
+
+		/*
+		 * Limit the segment size for the importer: iommu_dma_map_sg()
+		 * pads segments so that none of them crosses the importer's DMA
+		 * segment boundary, and the padding of a segment close to 4 GiB
+		 * overflows sg->length. See xe_sg_segment_size().
+		 */
+		r = sg_alloc_table_from_pages_segment(sgt, bo->ttm.ttm->pages,
+						      obj->size >> PAGE_SHIFT, 0,
+						      obj->size,
+						      xe_sg_segment_size(attach->dev),
+						      GFP_KERNEL);
+		if (r) {
+			kfree(sgt);
+			return ERR_PTR(r);
+		}
 
 		if (dma_map_sgtable(attach->dev, sgt, dir,
 				    DMA_ATTR_SKIP_CPU_SYNC))

-- 
2.51.0


