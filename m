Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 341C6606A324
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 04:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fj1G/bQ5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9608510E559;
	Thu, 17 Dec 2026 04:59:43 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BFC3110E559
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 04:59:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 43C1E60574;
 Thu, 17 Dec 2026 04:59:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD49A1F00936;
 Thu, 17 Dec 2026 04:59:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797483577;
 bh=Qbs/16LggZfYnrl/c2EbF/wXsJqpYBoktALQQVasqhM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Fj1G/bQ5RWcVPYtlLQb+qEIp7k/mZBjfnObR31TlA/UtE9lJIZgChV1FE14vjbo94
 I8gIgU6bw50NhaTSMra8HQ3svEEKoDoYnv4S4IX/AeTAGfqwA18SU9vtl7IvjYcd8/
 DFicLvM6Hk/uF/1qpTspEXTXUxMfUdV1oUFMsTuDzd5dBLM/h3P33HjNqc6c6dDOfZ
 554ZcluybNVhPOMMlKDSLlU01x0s1SLfdU4C1C6vpcKyYOOMFUITrymo6sXhQxfVbr
 SZ+Zgt+yeq59dmXmKIPjx/ahb0Rxa9yH1S9NRc2OtDzClrI6XqEFN7rEn/enqoKd0B
 CNBxs9HuLYjFg==
Message-ID: <sashiko-outbox-274483@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH V2] accel/amdxdna: Flush buffer caches after faulting
 user mappings for a job
To: "Lizhi Hou" <lizhi.hou@amd.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261217044220.1666721-1-lizhi.hou@amd.com>
References: <20261217044220.1666721-1-lizhi.hou@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 04:59:36 +0000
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] accel/amdxdna: unconditional map_invalid breaks VM_PFNMAP BOs
  on submission
- [Medium] accel/amdxdna: amdxdna_umap_fault_locked() swallows flush
  errors into spin
- [Medium] accel/amdxdna: amdxdna_umap_flush() repeats full GUP walk
  after HMM fault
- [Medium] accel/amdxdna: amdxdna_hmm_invalidate() triggers full-range
  cache flushes
- [Low] accel/amdxdna: Fixes trailer cites wrong introducing commit
  ac49797c1815
--

commit 1bdd274ad073cb8cd7676e456a0255e6c9501512
Author: Lizhi Hou <lizhi.hou@amd.com>

> accel/amdxdna: Flush buffer caches after faulting user mappings for a job
>
> The AIE2 device requires the driver to flush buffer caches before
> accessing buffers.
>
> Flush the pages of a user mapping after faulting them in.
>
> Fixes: ac49797c1815 ("accel/amdxdna: Add GEM buffer object management")
> Cc: <stable+noautosel@kernel.org> # unlikely to happen in most cases
> Signed-off-by: Lizhi Hou <lizhi.hou@amd.com>

[Severity: Low]
Does the Fixes tag point to the right commit?

ac49797c1815 ("accel/amdxdna: Add GEM buffer object management") only added
BO management and the notifier stub without faulting user mappings on
submission.  The HMM faulting path in aie2_cmd_submit() was added in
aac243092b70 ("accel/amdxdna: Add command execution"), so this should be:

  Fixes: aac243092b70 ("accel/amdxdna: Add command execution")

> diff --git a/drivers/accel/amdxdna/amdxdna_gem.c b/drivers/accel/amdxdna/=
amdxdna_gem.c
> index 3de8e1b55aea4..80f8a179b4a49 100644
> --- a/drivers/accel/amdxdna/amdxdna_gem.c
> +++ b/drivers/accel/amdxdna/amdxdna_gem.c

[ ... ]

> @@ -244,6 +257,22 @@ static bool amdxdna_hmm_invalidate(struct mmu_interv=
al_notifier *mni,
> =20
>  	down_write(&xdna->gpusvm.notifier_lock);
>  	mmu_interval_set_seq(mni, cur_seq);
> +	/*
> +	 * Every invalidation marks the BO, including one which only changed the
> +	 * permissions of a mapping. A mapping which mmap() populated upfront is
> +	 * a VM_PFNMAP one, which hmm_range_fault() rejects, so
> +	 * amdxdna_gem_umap_populate() never clears the mark again and every
> +	 * later submission against the BO fails. That is intended: the PTEs the
> +	 * device reaches through the PASID changed under it, so the mapping can
> +	 * no longer be trusted, and failing the submission beats letting the
> +	 * device run into an IOMMU fault.
> +	 *
> +	 * MMU_NOTIFY_SOFT_DIRTY is the one event which leaves such a mapping
> +	 * alone: clear_refs_test_walk() skips a VM_PFNMAP VMA, while the
> +	 * notifier range it runs under spans the whole address space. A BO
> +	 * marked by it is failed for no gain.
> +	 */
> +	WRITE_ONCE(abo->mem.map_invalid, true);

[Severity: High]
Can setting map_invalid unconditionally here permanently break submissions
on valid VM_PFNMAP BOs with -EFAULT?

If a shmem BO is unmapped and later re-mapped with mmap(), MMU_NOTIFY_UNMAP
sets abo->mem.map_invalid =3D true and amdxdna_hmm_unreg_umaps() never clea=
rs
it.  Because drm_gpusvm_init_pages() initializes the new mapping with
notifier_seq =3D LONG_MAX, the next submission finds it stale.

amdxdna_umap_fault_locked() then passes that mapping to
drm_gpusvm_get_pages() -> hmm_range_fault(), which rejects VM_PFNMAP with
-EFAULT and leaves map_invalid set, permanently breaking further
submissions.

The same failure happens if a VM_PFNMAP BO is mapped twice and one mapping
is unmapped, or if /proc/<pid>/clear_refs emits MMU_NOTIFY_SOFT_DIRTY.
Because this runs regardless of need_flush, AIE4 devices hit this regression
as well.

[ ... ]

> +static int amdxdna_umap_flush(struct amdxdna_umap *mapp)
> +{
> +	struct mm_struct *mm =3D mapp->notifier.mm;
> +	unsigned long addr =3D mapp->start;

[Severity: Medium]
Should the cache flush be bounded to the invalidated range rather than
always flushing the entire [mapp->start, mapp->end) mapping?

amdxdna_hmm_invalidate() discards range->start, range->end, and
range->event, so any single-page invalidation (such as reclaim or
compaction) or a process-wide MMU_NOTIFY_SOFT_DIRTY forces
amdxdna_umap_flush() to flush every page synchronously in aie2_cmd_submit().

For large buffers this causes submission latency spikes and evicts hot cache
lines for unmodified pages, and repeatedly flushes ZERO_PAGE on untouched
read-only anonymous mappings.

[ ... ]

> +	while (addr < mapp->end) {
> +		unsigned long npages =3D min((mapp->end - addr) >> PAGE_SHIFT,
> +					   (unsigned long)AMDXDNA_FLUSH_NPAGES);
> +		int locked =3D 1;
> +		long got;
> +
> +		mmap_read_lock(mm);
> +		got =3D get_user_pages_remote(mm, addr, npages, 0, pages, &locked);
> +		if (locked)
> +			mmap_read_unlock(mm);
> +		if (got <=3D 0) {
> +			ret =3D got ? got : -EFAULT;
> +			break;
> +		}
> +
> +		drm_clflush_pages(pages, got);
> +		release_pages(pages, got);
> +
> +		addr +=3D (unsigned long)got << PAGE_SHIFT;
> +		cond_resched();
> +	}

[Severity: Medium]
Is a second full-range page-table walk via get_user_pages_remote() needed
right after drm_gpusvm_get_pages() already walked the mapping?

drm_gpusvm_get_pages() just faulted [mapp->start, mapp->end) with HMM and
discarded pfns[].  Re-walking the range in 512-page chunks adds repeated
mmap_read_lock() cycles, per-page folio refcount traffic, and two mb()
barriers per chunk in drm_clflush_pages() on the AIE2 submission path.

[ ... ]

> @@ -422,6 +516,16 @@ int amdxdna_gem_umap_populate(struct amdxdna_gem_obj=
 *abo,
>  			drm_gpusvm_notifier_unlock(gpusvm);
>  			if (unmapped)
>  				ret =3D 0;
> +		} else if (!ret && xdna->dev_info->need_flush) {
> +			ret =3D amdxdna_umap_flush(mapp);
> +			if (ret) {
> +				drm_gpusvm_notifier_lock(gpusvm);
> +				mapp->pages.notifier_seq =3D LONG_MAX;
> +				drm_gpusvm_notifier_unlock(gpusvm);
> +
> +				if (!fatal_signal_pending(current))
> +					ret =3D 0;
> +			}
>  		}
>  		amdxdna_umap_put(mapp);
>  		if (ret)

[Severity: Medium]
Will clearing ret to 0 here turn persistent flush errors into a tight retry
spin until deadline expires?

If amdxdna_umap_flush() fails persistently -- for example with -ENOMEM from
kvmalloc_objs() or -EFAULT from get_user_pages_remote() on a VMA rejected by
arch_vma_access_permitted() -- resetting notifier_seq to LONG_MAX and
setting ret =3D 0 makes the loop immediately re-fault and re-flush the mapp=
ing.

Because abo->fault_lock stays held across retries, this stalls concurrent
submitters for HMM_RANGE_DEFAULT_TIMEOUT (1000 ms) and then returns -ETIME
instead of the real error.  Only retrying on concurrent unmap or
invalidation would propagate persistent errors immediately.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217044220.1666=
721-1-lizhi.hou@amd.com?part=3D1
