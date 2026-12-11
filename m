Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB3D606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:15:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tkn2KReL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B832D11315A;
	Fri, 11 Dec 2026 02:15:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D761410EE00;
 Fri, 11 Dec 2026 02:15:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C046643F0F;
 Fri, 11 Dec 2026 02:15:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87B811F0092B;
 Fri, 11 Dec 2026 02:15:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796955300;
 bh=bwomDIp5mxyuMVI6CCBukbgnRUWWIuloTer6pu0KfGY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Tkn2KReLZaaffyr/qHbiCbYW39tZxUFEorx1AVK87zSx2TDH96Quag7gL0AX8OrHX
 TEfmDWbDomKSn2DyROMnuhDR4z6RjlQUCFAOSUacJoUrNVppluq0zHlD1l9zl8aIOZ
 17LNVhzW3iMj3zDrRl8Q5wDPV+XoQoW0Zbw2cBjBjVT+Rk8RXuujx1BmBp5DjBoCrL
 hYLy1C10NQj/7plPFmLXeXSHIuPbfbPLZxRnKhSMdn4JE6Gr9MTt7Sl3AV4IZOz6yC
 esPLasx3Dzba4vjnz89jQkOxzTCqLfVKdOmhhUiqAT5VHwAWPV7zNvN7JGMNw/9oTI
 g9Hcib3879zXQ==
Message-ID: <sashiko-outbox-262350@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 12/30] drm/xe: Add xe_migrate_copy_defrag() for
 on-GPU defrag copies
To: "Matthew Brost" <matthew.brost@intel.com>, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261211015728.724000-13-matthew.brost@intel.com>
References: <20261211015728.724000-1-matthew.brost@intel.com>
 <20261211015728.724000-13-matthew.brost@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 02:15:00 +0000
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
- [Medium] drm/xe: non-IOVA defrag CCS pass in __xe_migrate_copy()
  copies full BO
--

commit f9ee24f4e4096a1ab56ed5e156e461f210ae3e69
Author: Matthew Brost <matthew.brost@intel.com>

drm/xe: Add xe_migrate_copy_defrag() for on-GPU defrag copies

This commit adds xe_migrate_copy_defrag() to relocate a buffer object's
backing pages on the GPU in separate verbatim data and indirect CCS
passes, replacing the boolean mode arguments in __xe_migrate_copy() with
enum xe_migrate_copy_mode.

> diff --git a/drivers/gpu/drm/xe/xe_migrate.c b/drivers/gpu/drm/xe/xe_migr=
ate.c
> index 23575f9dc651c..e1ca896c0f310 100644
> --- a/drivers/gpu/drm/xe/xe_migrate.c
> +++ b/drivers/gpu/drm/xe/xe_migrate.c

[ ... ]

> +struct dma_fence *xe_migrate_copy_defrag(struct xe_migrate *m,
> +					 struct xe_bo *bo,
> +					 struct ttm_resource *src,
> +					 struct ttm_resource *dst,
> +					 struct sg_table *src_sg,
> +					 bool need_ccs)
> +{
> +	struct dma_fence *fence2, *fence =3D
> +		__xe_migrate_copy(m, bo, bo, src, dst, src_sg,
> +				  XE_MIGRATE_COPY_DEFRAG_DATA, false);
> +
> +	if (IS_ERR(fence) || !need_ccs)
> +		return fence;
> +
> +	fence2 =3D __xe_migrate_copy(m, bo, bo, src, dst, src_sg,
> +				   XE_MIGRATE_COPY_DEFRAG_CCS, false);

[Severity: Medium]
Does the non-IOVA XE_MIGRATE_COPY_DEFRAG_CCS pass still walk and self-copy
the entire BO on every defragmentation slice?

Later in the series, commit "drm/xe: Skip self-copies for borrowed pages
on defrag copies" skips borrowed pages for the data pass, and commit
"drm/xe: Blit src-natural to dst-packed for defrag-IOVA copies" does so
for XE_MIGRATE_COPY_DEFRAG_CCS only when dst_packed_pages is non-zero.

On the non-IOVA path (dst_packed_pages =3D=3D 0), ccs_pack and defrag_runs
stay false, so __xe_migrate_copy() walks every 4 MB chunk of the full BO
instead of skipping unchanged borrowed pages.

On Xe2+ integrated GPUs with FlatCCS when DMA-IOMMU is inactive (such as
with iommu=3Dpt), each 32 MB defrag slice of a compressible BO emits PTEs,
CCS self-copies, and TLB/CCS flushes across the entire BO on m->q.  For a
1 GB BO, that submits 8,192 CCS migration jobs instead of 256.

Extending borrowed-page skipping in emit_copy_chunks() and
__xe_migrate_copy() to all defrag_ccs passes (using pack_dst ? pack : i
for the destination offset) would avoid these full-BO CCS self-copies.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211015728.7240=
00-1-matthew.brost@intel.com?part=3D12
