Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0836606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 00:57:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GLyYrF7J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 12CA410E74A;
	Tue, 15 Dec 2026 00:57:32 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9951610E74A
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 00:57:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 605F045100;
 Tue, 15 Dec 2026 00:57:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D5091F00936;
 Tue, 15 Dec 2026 00:57:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797296245;
 bh=zu7PcTA3C1nOMPEZjfLV2yofKgPjh7PCiTBRtpH3GTI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=GLyYrF7J1OCwn7vwzOIJInqzG8NSrYgZXxxX9YQYZ6GCew8c9sgA9BMrzXpKp+o79
 ABPYC2JL4dCExm9WEf1NgTZyN6QE+RgCO844rROzCd/NwlrHDm/AytqP1tj8INsoJH
 AXEiNFIC6emOMBFWbZDFQuX+HpXiNwEI0D34ScCX2nNBRRJ7PzBmtml3uOT7F9krqz
 5cNv0ERGuWiwHikFWRR43+Id5uUYjT2lFGIDoGrPBPqnVTW7SgeXPjzeaxZVQ3qH0X
 PGlLUlaIBT/y/T4yTHvuiyV/VrW/jdM9UGnwu2AuhnWQ1+4W1wyFxMA/XYscprGNtg
 MedRNxgCGv25w==
Message-ID: <sashiko-outbox-269727@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 7/9] drm/tyr: honor the WB_MMAP BO flag
To: "Alvin Sun" <alvin.sun@linux.dev>
Cc: dri-devel@lists.freedesktop.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261215-tyr-ioctls-v8-7-d37cfdea70e6@linux.dev>
References: <20261215-tyr-ioctls-v8-0-d37cfdea70e6@linux.dev>
 <20261215-tyr-ioctls-v8-7-d37cfdea70e6@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 00:57:24 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/tyr: new_object() eagerly calls sg_table() for WB_MMAP
  BOs
- [Medium] drm/tyr: should_map_wc() ignores DMA coherency on coherent
  devices
--

commit cd4e07cad3c5dce0afd67c80e802ed71ab6e877e
Author: Alvin Sun <alvin.sun@linux.dev>

drm/tyr: honor the WB_MMAP BO flag

This commit adds a should_map_wc() helper and uses it in new_object() so
BOs created with DRM_PANTHOR_BO_WB_MMAP are mapped write-back instead of
write-combine.

> diff --git a/drivers/gpu/drm/tyr/gem.rs b/drivers/gpu/drm/tyr/gem.rs
> index a4ee354cf3945..a89dd85fbc266 100644
> --- a/drivers/gpu/drm/tyr/gem.rs
> +++ b/drivers/gpu/drm/tyr/gem.rs

[ ... ]

> @@ -69,6 +70,11 @@ fn create_imported(_dev: &TyrDrmDevice, _size: usize) =
-> impl PinInit<Self, Erro
>  /// Type alias for Tyr GEM buffer objects.
>  pub(crate) type Bo =3D gem::shmem::Object<BoData>;
> =20
> +/// Returns whether a BO should be mapped write-combine.
> +pub(crate) fn should_map_wc(flags: u32) -> bool {
> +    flags & uapi::drm_panthor_bo_flags_DRM_PANTHOR_BO_WB_MMAP =3D=3D 0
> +}
> +
>  /// Create a new GEM buffer object.
>  #[expect(dead_code)]
>  pub(crate) fn new_object(

[Severity: Medium]
Should should_map_wc() also check whether the device is DMA-coherent?

Tyr binds to the generic arm,mali-valhall-csf compatible, whose DT binding
permits dma-coherent.  When dev_is_dma_coherent() is true, the
dma_map_sgtable() inside bo.sg_table(pdev) skips CPU cache cleaning,
leaving dirty zero lines from shmem page zeroing in the cache.

If userspace then maps the BO write-combine, reads can see stale
pre-zeroing memory and later cache-line evictions can overwrite
write-combine writes with zeros.  Returning false for coherent devices (as
panthor's should_map_wc() does), or rejecting dma-coherent devices at
probe, would prevent this.

> @@ -87,7 +93,7 @@ pub(crate) fn new_object(
>          ddev,
>          aligned_size,
>          shmem::ObjectConfig {
> -            map_wc: true,
> +            map_wc: should_map_wc(flags),
>              parent_resv_obj: None,
>          },
>          BoCreateArgs { flags },

[Severity: Medium]
Should the bo.sg_table(pdev)? call right after Bo::new() be gated on
map_wc?

With DRM_PANTHOR_BO_WB_MMAP, CPU accesses share the write-back cache used
for shmem zeroing, so stale zero lines cannot clobber writes.  Calling
bo.sg_table(pdev)? unconditionally still pins all backing pages, attaches
a Devres entry, and runs full-buffer DMA mapping and cache cleaning.

GpuVmData::sm_step_map() already fetches the sg_table on demand when the
BO is mapped to the GPU, and panthor gates this step on should_map_wc() in
panthor_gem_prep_for_cpu_map_locked().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-tyr-ioctls=
-v8-0-d37cfdea70e6@linux.dev?part=3D7
