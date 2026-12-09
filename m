Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF78D606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 14:46:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nlo7GiNe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EBBFE1122E8;
	Wed,  9 Dec 2026 14:46:26 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CD3EE1122E8;
 Wed,  9 Dec 2026 14:46:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 06B4E6248E;
 Wed,  9 Dec 2026 14:46:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97FDD1F0092B;
 Wed,  9 Dec 2026 14:46:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796827579;
 bh=COpPDQTw+kmkOhRPZ+G2by1U6Sa8nETl9MtAtoHav28=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nlo7GiNeNMA9ZWbWwBvMa/1ctc4FMOVdxvXMe4X0RhNlaGIXW4mtXBDl3h6sHAK5N
 ZIDYhUUAy1gDWYDCEmeoyvWVf15hrYikZJUujbOE/etubx4qXNXe+cx6r+rpe7AVMF
 3jx2kwIdQ5a770a5JCV9DM2VW2JiNJvFvlfGdFWkary/CDW4fCF7Hp1R9Kh87fkJS5
 EJ4mCsWGzshD817rl7cgY/Llpwo8f6yzIT+Uqb9fsQSMYKg4f81rPm2RX8GXXlHy8T
 VOGGIExlc18iTs7D33VL40VDXHoJ0V4r34QY9xc7V/YnjqFTl8rx7dc5R1soejxWBo
 R0sN1FdpBbjtw==
Message-ID: <sashiko-outbox-258961@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/i915: Apply upper limit to sg element size
To: "Krzysztof Karas" <krzysztof.karas@intel.com>,
 intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261209142548.1703944-1-krzysztof.karas@intel.com>
References: <20261209142548.1703944-1-krzysztof.karas@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 14:46:19 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/i915: i915_sg_segment_size() unnecessarily halves SWIOTLB
  DMA limits
- [Medium] drm/i915: i915_set_dma_info() leaves max_seg_size at UINT_MAX
--

commit c3e7110ce92421569fddf6e4cb63c4d59575fa8c
Author: Krzysztof Karas <krzysztof.karas@intel.com>

drm/i915: Apply upper limit to sg element size

This commit halves the maximum scatterlist segment size returned by
i915_sg_segment_size() to prevent 32-bit sg->length overflows when
iommu_dma_map_sg() pads segments across the 4 GiB PCI DMA boundary.

> diff --git a/drivers/gpu/drm/i915/i915_scatterlist.h b/drivers/gpu/drm/i9=
15/i915_scatterlist.h
> index 6cf8a298849fd..ca5099586995f 100644
> --- a/drivers/gpu/drm/i915/i915_scatterlist.h
> +++ b/drivers/gpu/drm/i915/i915_scatterlist.h
> @@ -142,6 +142,14 @@ static inline unsigned int i915_sg_segment_size(stru=
ct device *dev)
>  {
>  	size_t max =3D min_t(size_t, UINT_MAX, dma_max_mapping_size(dev));
> =20
> +	/*
> +	 * The iommu_dma_map_sg() function ensures iova allocation does not
> +	 * cross DMA segment boundary by padding. This can cause overflow
> +	 * detection to fire when checking for sg->length limits.
> +	 * Halve the maximum segment size to avoid that.
> +	 */
> +	max /=3D 2;

[Severity: Medium]
Does halving max after taking the minimum with dma_max_mapping_size(dev)
unnecessarily cut SWIOTLB segment limits from 256 KiB to 128 KiB?

On untrusted IOMMU devices such as Thunderbolt/USB4 eGPUs,
iommu_dma_max_mapping_size() returns 256 KiB from
swiotlb_max_mapping_size(dev), and iommu_dma_map_sg_swiotlb() maps each
scatterlist entry individually without running the padding loop.

Halving the limit to 128 KiB doubles scatterlist entries and per-entry
IOMMU map/unmap calls for contiguous runs over 128 KiB, such as 2 MiB
THP folios.  Using min_t(size_t, UINT_MAX / 2, dma_max_mapping_size(dev))
prevents the sg->length overflow without shrinking smaller SWIOTLB limits.

[Severity: Medium]
Should i915_set_dma_info() also update dma_set_max_seg_size() instead of
leaving it at UINT_MAX?

External dma-buf exporters such as udmabuf size scatterlist segments from
dma_get_max_seg_size() in get_sg_table().  Importing a > 4 GiB udmabuf
behind an IOMMU still builds segments up to 4 GiB - 4 KiB, hitting the
sg->length overflow in iommu_dma_map_sg() and failing with -EINVAL.

Commit 1b1d3710380d ("drm/xe: Apply upper limit to sg element size") also
updated xe_set_dma_info().  Setting dma_set_max_seg_size() from
i915_sg_segment_size() after dma_set_mask() in i915_set_dma_info() keeps
the advertised limit in sync without seeing the default 32-bit DMA mask.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209142548.1703=
944-1-krzysztof.karas@intel.com?part=3D1
