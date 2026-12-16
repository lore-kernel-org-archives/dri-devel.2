Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC77E606A334
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jz1JRAK3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 289FC112A9B;
	Wed, 16 Dec 2026 22:10:04 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C69F510EF55
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 22:09:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id F273D609FB;
 Wed, 16 Dec 2026 22:09:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93E841F00936;
 Wed, 16 Dec 2026 22:09:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797458996;
 bh=m3fiBsDAh+lVVUXvD7exk6ewQSPZPPVKBNyTG/FaNC4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Jz1JRAK3Bkq6+MBf56LygbtJasLz+Q2QQ/PeXBMAKy9/PpTuTdoyanA2lroH9uhKj
 GCElrL3xtIRJZB1LvMrxg7aNp43XfyY8KZsNGD0fyYKS7nryHIbMx0IQjDLkVsvtsg
 pPobr4KShDKhYfcdaO5dFisg1BCAdN5vsz2WCBFlQ6BYXZZBBxE1ZVxS5VhLBmIGXu
 FuGyvoigQeBYh4vOVAi/wUuoT62Y4xlnLDLBgT/egdZFWA+HkpswkYP71QcJTTEkwo
 7oOHBXyyx0brYXtz98pqobqTshrxhBrWJrM3w6rJ0LTdosyFwX2+vmem5WKDfXsMHn
 KkNMJM0sQfngQ==
Message-ID: <sashiko-outbox-274092@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH V1] accel/amdxdna: Flush buffer caches after faulting
 user mappings for a job
To: "Lizhi Hou" <lizhi.hou@amd.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261216214807.1622207-1-lizhi.hou@amd.com>
References: <20261216214807.1622207-1-lizhi.hou@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 22:09:56 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] accel/amdxdna: amdxdna_umap_flush() returns 0 on dead mm,
  skipping flush
- [Medium] accel/amdxdna: redundant GUP without FOLL_UNLOCKABLE in
  amdxdna_umap_flush()
- [Medium] accel/amdxdna: amdxdna_umap_fault_locked() swallows flush
  errors into spin
It also noticed 1 related pre-existing issue this patch does not
introduce:
- [High] accel/amdxdna: partial unmap destroys notifier in
  amdxdna_hmm_invalidate() [1]
--

commit 26d9468a8d2b6a8b8aaa57135b16270edfd3a49f
Author: Lizhi Hou <lizhi.hou@amd.com>

accel/amdxdna: Flush buffer caches after faulting user mappings for a job

This commit flushes CPU caches over user mappings after faulting their
pages in on AIE2 devices, and serializes faulting and flushing with a
per-BO fault_lock so concurrent submissions do not observe unflushed pages.

> diff --git a/drivers/accel/amdxdna/amdxdna_gem.c b/drivers/accel/amdxdna/=
amdxdna_gem.c
> index 3de8e1b55aea4..ebabbccd6ef2f 100644
> --- a/drivers/accel/amdxdna/amdxdna_gem.c
> +++ b/drivers/accel/amdxdna/amdxdna_gem.c

[ ... ]

> @@ -244,6 +257,8 @@ static bool amdxdna_hmm_invalidate(struct mmu_interva=
l_notifier *mni,
> =20
>  	down_write(&xdna->gpusvm.notifier_lock);
>  	mmu_interval_set_seq(mni, cur_seq);
> +	if (abo->mem.faultable)
> +		WRITE_ONCE(abo->mem.map_invalid, true);
>  	/*
>  	 * Flag the mapping as gone before the wait below, so that a submission
>  	 * racing with the unmap does not try to fault it in again.

[Severity: High]
This problem wasn't introduced by this patch, but there is a partial-unmap
bug [1] right below this hunk in amdxdna_hmm_invalidate().

When userspace unmaps only part of a tracked VMA, the MMU notifier passes
MMU_NOTIFY_UNMAP for the unmapped sub-range.  Because the check only tests
range->event =3D=3D MMU_NOTIFY_UNMAP without verifying that the range covers
the whole mapping, it tears down the entire notifier via hmm_unreg_work.

The remaining valid part of the VMA is then left untracked and unfaulted,
causing IOMMU faults on subsequent submissions.

[ ... ]

> +static int amdxdna_umap_flush(struct amdxdna_umap *mapp)
> +{
> +	struct mm_struct *mm =3D mapp->notifier.mm;
> +	unsigned long addr =3D mapp->start;
> +	struct page **pages;
> +	int ret =3D 0;
> +
> +	pages =3D kvmalloc_objs(*pages, AMDXDNA_FLUSH_NPAGES);
> +	if (!pages)
> +		return -ENOMEM;
> +
> +	/*
> +	 * Nothing can reach the mapping once the address space is gone, the
> +	 * notifier has either run or is about to.
> +	 */
> +	if (!mmget_not_zero(mm))
> +		goto free_pages;

[Severity: High]
Can returning 0 when mmget_not_zero(mm) fails let a job run against
unflushed pages and expose stale DRAM contents on AIE2?

When mm_users reaches 0, __mmput() runs blocking cleanup such as exit_aio()
before exit_mmap() triggers amdxdna_hmm_invalidate().  If the process that
owns client->mm exits while a peer sharing the accel fd submits a job, the
mapping can stay live and unflushed:

Process A (mm owner)              Process B (shared accel fd)
                                  amdxdna_umap_fault_locked()
                                    drm_gpusvm_get_pages()
                                      fault fresh zeroed pages
                                      mmput(A->mm)
                                      publish mapp->pages.notifier_seq
__mmput(A->mm)
  exit_aio() (blocks before
    exit_mmap())
                                    amdxdna_umap_flush(mapp)
                                      mmget_not_zero(A->mm) fails
                                      return 0  <-- flush skipped
                                    abo->mem.map_invalid =3D false
                                  aie2_cmd_submit()
                                    publish fence in abo->resv
  exit_mmap()
    amdxdna_hmm_invalidate()
      dma_resv_wait_timeout()     aie2_sched_job_run()
                                    device reads unflushed DRAM

Because aie2_cmd_submit() records job->mm from current->mm (Process B),
aie2_sched_job_run() passes mmget_not_zero(job->mm) and executes the job
with client->pasid while the kernel-written zeros are still dirty in CPU
caches.

Returning -EFAULT when mmget_not_zero(mm) fails (matching
drm_gpusvm_get_pages()) and propagating the failure without clearing
map_invalid would close this window.

> +	while (addr < mapp->end) {
> +		unsigned long npages =3D min((mapp->end - addr) >> PAGE_SHIFT,
> +					   (unsigned long)AMDXDNA_FLUSH_NPAGES);
> +		long got;
> +
> +		mmap_read_lock(mm);
> +		got =3D get_user_pages_remote(mm, addr, npages, 0, pages, NULL);
> +		mmap_read_unlock(mm);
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
Can passing locked =3D NULL to get_user_pages_remote() hold mm->mmap_lock
across blocking I/O and ignore fatal signals?

With locked =3D NULL, is_valid_gup_args() omits FOLL_UNLOCKABLE, so
faultin_page() drops FAULT_FLAG_ALLOW_RETRY and FAULT_FLAG_KILLABLE.  Any
page reclaimed after drm_gpusvm_get_pages() then blocks on I/O under
mmap_read_lock(), and VMAs needing FAULT_FLAG_ALLOW_RETRY (like uffd) fail.

This also repeats a full-range page-table walk with FOLL_GET refcount churn
right after drm_gpusvm_get_pages() already resolved and freed the PFNs, and
forces amdxdna_umap_fault_locked() to mutate the internal
mapp->pages.notifier_seq field on flush failure.

Passing a non-NULL locked pointer, or flushing from the PFNs inside
drm_gpusvm_get_pages() before it publishes notifier_seq, would avoid both
problems.

[ ... ]

> @@ -422,6 +502,16 @@ int amdxdna_gem_umap_populate(struct amdxdna_gem_obj=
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
Does clearing ret =3D 0 on every non-fatal error from amdxdna_umap_flush()
turn persistent failures into an unthrottled 1-second retry spin?

If kvmalloc_objs() fails with -ENOMEM, or GUP returns -EFAULT on a VMA
rejected by arch_vma_access_permitted() in check_vma_flags() (which HMM
does not check), resetting notifier_seq =3D LONG_MAX and ret =3D 0 makes the
loop immediately re-fault and re-flush with no backoff until deadline.

This burns CPU while holding abo->fault_lock for the full
HMM_RANGE_DEFAULT_TIMEOUT, stalling other submitters of the BO, and then
misreports the error as -ETIME instead of propagating the real errno.

[1] https://sashiko.dev/#/bug/linux-78d59db5-7666-43d9-9f54-000d51bc9bcf

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216214807.1622=
207-1-lizhi.hou@amd.com?part=3D1
