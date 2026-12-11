Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D26E606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mtTtF121
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D0F5310ED45;
	Fri, 11 Dec 2026 02:29:41 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2804110E7FA;
 Fri, 11 Dec 2026 02:29:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E370940923;
 Fri, 11 Dec 2026 02:29:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9F201F0092B;
 Fri, 11 Dec 2026 02:29:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796956175;
 bh=pzf0iyzyRmxIZcEj6KuNFlPwNrBtrV0SUxC+V8Wu+WM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=mtTtF121xxFRgVLpSzs+rwPj4YjzdpaU54Shc04IeMjvwvIKaczwerwF6+NRhuzOP
 zHK6z+RdsSbHqz9eF7FqZszkhUHo6pcZShQi6xQAt01WkFM2b9fid9I+J0uW/S/dXj
 cSk+4zNLEFxqrqgYphv8WtrMYLGH7H0n0cE58rEe713ONogZucUI/r/cqJSbN/KAPm
 KLr+x6tEJ6i8q/VeAFCgicZiTKBovGjuOrTM0rfl5zdKW33r+iCksMERroy5RBAyBn
 guyZxi95wbqq8j1/GF2H1M0LdmpUiC+0c//CDgGs7v/XVRCV9lTwA3+xLrk8SYTR3X
 X2z665rcdwJUA==
Message-ID: <sashiko-outbox-262380@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 21/30] drm/xe: Don't DMA map tt pages after device
 unplug
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211015728.724000-22-matthew.brost@intel.com>
References: <20261211015728.724000-1-matthew.brost@intel.com>
 <20261211015728.724000-22-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 02:29:35 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe: unplug check in xe_bo_move() rejects multihop VRAM
  eviction bounce
--

commit 7a3c44d0e1c1a195cd45a6f1b89df93c4e06df2d
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Don't DMA map tt pages after device unplug

This commit rejects non-eviction moves to XE_PL_TT in xe_bo_move() once
the DRM device is unplugged, preventing new DMA mappings from being
created after xe_bo_pci_dev_remove_all() drops them.

> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index 216d6c8fad1fe..5b7bb9f2c3fe1 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c
> @@ -1815,6 +1815,20 @@ static int xe_bo_move(struct ttm_buffer_object *tt=
m_bo, bool evict,
>  		return 0;
>  	}
> =20
> +	/*
> +	 * Once the device is unplugged, xe_bo_pci_dev_remove_all() has dropped
> +	 * (or is about to drop, under each bo's lock) all DMA mappings. Don't
> +	 * create new ones, e.g. when an exported dma-buf moved out to system
> +	 * is migrated back to TT by begin_cpu_access(): such a mapping would
> +	 * outlive the device's IOMMU group and crash on unmap. Evictions are
> +	 * exempt: xe_bo_pci_dev_remove_all() itself evicts exported dma-bufs
> +	 * VRAM -> TT -> SYSTEM, the copy out of VRAM needs the TT mapping and
> +	 * the final TT -> SYSTEM pass drops it again.
> +	 */
> +	if (ttm_bo->type !=3D ttm_bo_type_sg && new_mem->mem_type =3D=3D XE_PL_=
TT &&
> +	    !evict && drm_dev_is_unplugged(&xe->drm))
> +		return -ENODEV;
> +
>  	/* Bo creation path, moving to system or TT. */
>  	if ((!old_mem && ttm) && !handle_system_ccs) {
>  		if (new_mem->mem_type =3D=3D XE_PL_TT)

[Severity: Medium]
Can this reject the temporary XE_PL_TT bounce move during multihop VRAM
eviction in xe_bo_pci_dev_remove_all()?

xe_bo_pci_dev_remove_all() evicts VRAM before XE_PL_TT while the device
is already unplugged.  If XE_PL_TT usage exceeds the manager limit in
xe_ttm_sys_mgr_new(), evicting an exported dma-buf from VRAM falls back
to XE_PL_SYSTEM and returns -EMULTIHOP for a TTM_PL_FLAG_TEMPORARY hop:

drivers/gpu/drm/ttm/ttm_bo.c:ttm_bo_bounce_temp_buffer() {
    ...
	/* move to the bounce domain */
	ret =3D ttm_bo_handle_move_mem(bo, hop_mem, false, ctx, NULL);
    ...
}

Because ttm_bo_bounce_temp_buffer() passes evict as false, xe_bo_move()
returns -ENODEV.  This aborts ttm_resource_manager_evict_all() with a
drm_WARN_ON() in xe_bo_pci_dev_remove_all(), leaving the exported
dma-buf and any remaining BOs in that VRAM manager unevicted.

Exempting TTM_PL_FLAG_TEMPORARY bounce moves out of VRAM (or propagating
evict through ttm_bo_bounce_temp_buffer()) would avoid rejecting this
eviction path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211015728.7240=
00-1-matthew.brost@intel.com?part=3D21
