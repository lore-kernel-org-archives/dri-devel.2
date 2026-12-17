Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88D9A606A334
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 09:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZzqKbCR9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0100210EB42;
	Thu, 17 Dec 2026 09:49:04 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E54C510EB42
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 09:48:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 53C1240A67;
 Thu, 17 Dec 2026 09:48:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F4031F01564;
 Thu, 17 Dec 2026 09:48:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797500937;
 bh=pqQh2hFL9gTAoMHMzAm2xQkI1ozxdQSvYneTTxXG070=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZzqKbCR9bNik9chl6pK22nXpokXqS969c5XfOs4k9V10ygCy+SMZwqCJJdBL7cZ/3
 MRxNTMImsIBDOm1JC0N0cWL+qM17mlQt/QO2YVJhSLd3uT9/k5qqFN1rWLm0PVrl21
 dtTnLUmb96/w5oiKGcgemnWSzqstruZDF2R5Vct3bBW+qrclWgb/bWgC0jJ2iI+72w
 5YLetrGKTEWRUl16vtfJ+vPNnlp3qhUhfkadcd8YeJtKjscIzSg2stArNBUYioJzbT
 64scj7qIqlOm7+oNXNwYhPfkxsHEh1MS7cvhdvS76A1/+iWhavt8HxqeVtjmzg6umM
 zSy+1MfK8lesw==
Message-ID: <sashiko-outbox-274926@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] drm/tyr: synchronize firmware sections for
 device after loading
To: "Shengqiang Zeng" <poilandgginchi@gmail.com>
Cc: dri-devel@lists.freedesktop.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261217-batch4-work-v2-3-f1f3d101d82d@gmail.com>
References: <20261217-batch4-work-v2-0-f1f3d101d82d@gmail.com>
 <20261217-batch4-work-v2-3-f1f3d101d82d@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 09:48:56 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/tyr: map_wc=3Dfalse breaks firmware visibility on
  dma-coherent GPUs
- [Medium] drm/tyr: vmap alias kept live across sync_for_device() in
  init_section_mem()
--

commit 49c09768ddf019739a5201c4c83db1f64fd820bc
Author: Shengqiang Zeng <poilandgginchi@gmail.com>

drm/tyr: synchronize firmware sections for device after loading

This commit switches kernel-owned Tyr buffer objects to cacheable mappings
and wraps firmware section writes in DMA ownership transfers for the CPU and
device.

> diff --git a/drivers/gpu/drm/tyr/fw.rs b/drivers/gpu/drm/tyr/fw.rs
> index aea151ff1f934..3c9ae8010fa9b 100644
> --- a/drivers/gpu/drm/tyr/fw.rs
> +++ b/drivers/gpu/drm/tyr/fw.rs

[ ... ]

> @@ -179,10 +180,22 @@ fn init_section_mem(dev: &Device, mem: &mut KernelB=
o<'drm>, data: &KVec<u8>) ->
>              return Err(EINVAL);
>          }
> =20
> +        let sgt =3D mem.bo().sg_table(dev)?;
> +
> +        // SAFETY: This is a newly allocated, cacheable native shmem BO.=
 `sg_table()` checks that
> +        // `dev` owns the BO and keeps its DMA_BIDIRECTIONAL mapping liv=
e. The MCU has
> +        // not been started, and no other CPU user has access to this fi=
rmware BO.
> +        unsafe { sgt.sync_for_cpu(dev, DataDirection::Bidirectional) };
> +
>          for (i, &byte) in data.iter().enumerate() {
>              vmap.try_write8(byte, i)?;
>          }
> =20
> +        // SAFETY: The mapping, device and direction are unchanged. All =
CPU writes
> +        // above have finished, and the MCU is only started after all se=
ctions have
> +        // been loaded. The CPU does not access this BO again before it =
is unmapped.
> +        unsafe { sgt.sync_for_device(dev, DataDirection::Bidirectional) =
};
> +
>          Ok(())
>      }

[Severity: Medium]
Does keeping the cacheable vmap alias live across sgt.sync_for_device()
violate the vmap DMA coherency rules?

With map_wc set to false, mem.bo().vmap::<0>() creates a cacheable vmalloc
alias earlier in init_section_mem() and does not drop it until function exi=
t.
dma_sync_sgtable_for_device() and SWIOTLB bounce copies operate on the
physical linear mapping rather than the vmap alias.

On architectures with VIVT or VIPT-aliasing D-caches, such as 32-bit ARM
permitted by CONFIG_DRM_TYR, dirty firmware bytes in the vmap alias are not
flushed until vunmap() runs flush_cache_vunmap() on drop, so the device sync
can observe stale data and corrupt firmware loading.

Acquiring vmap after sgt.sync_for_cpu() and dropping it before
sgt.sync_for_device() would keep the vmap alias coherent with the DMA
ownership transfers.

> diff --git a/drivers/gpu/drm/tyr/gem.rs b/drivers/gpu/drm/tyr/gem.rs
> index 3bf3787f5c3fd..b0ffdb7e914e2 100644
> --- a/drivers/gpu/drm/tyr/gem.rs
> +++ b/drivers/gpu/drm/tyr/gem.rs
> @@ -118,7 +118,8 @@ pub(crate) fn new(
>              ddev,
>              bo_size,
>              shmem::ObjectConfig {
> -                map_wc: true,
> +                // Match the cacheable linear mapping used by SWIOTLB bo=
unce copies.
> +                map_wc: false,
>                  parent_resv_obj: None,
>              },
>              BoCreateArgs { flags: 0 },

[Severity: Medium]
Can switching KernelBo::new() to map_wc: false break firmware visibility on
dma-coherent Mali Valhall CSF platforms?

Tyr binds to the generic arm,mali-valhall-csf compatible, whose Devicetree
binding permits dma-coherent.  When dev_is_dma_coherent(dev) is true, both
dma_direct_sync_sg_for_device() and iommu_dma_sync_sg_for_device() skip
arch_sync_dma_for_device() and assume the device snoops CPU caches.

Tyr currently hardcodes the GPU and MMU to non-coherent operation:
COHERENCY_ENABLE is never programmed, MEMATTR::attribute_from_mair() always
encodes Coherency::MidgardInnerDomain, and coherent_walk is false.

On a dma-coherent platform without SWIOTLB bouncing, writes to the cacheable
firmware BO stay dirty in the CPU D-cache while the non-coherent MCU fetches
stale or zeroed DRAM bytes, causing firmware boot and probe to fail.

Either enabling GPU coherency when dev_is_dma_coherent(dev) is true or
rejecting dma-coherent devices at probe time would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-batch4-wor=
k-v2-0-f1f3d101d82d@gmail.com?part=3D3
