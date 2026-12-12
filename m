Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E96A606A33E
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 11:31:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eAW3Q/1X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC3E410E563;
	Sat, 12 Dec 2026 11:31:41 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E56DF10EEC3
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 11:31:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8A5BC44180;
 Sat, 12 Dec 2026 11:31:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A8B71F01565;
 Sat, 12 Dec 2026 11:31:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797075095;
 bh=MRAyfKg/aNJIcphjqqbnVqVlliHx0S6zjK5xRxUxSCU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=eAW3Q/1XJAhlaf8u6CLPHLXcGWpMq8U20vqsHeobGfZxRQyIg/iqeXVO2s4FmQMxA
 4yJXlp1P6Oj5pLzWddWVxFEfAMr/izAQNwUrNMNvUJ8JiE7OmfQSvu6QNCa6u0DJiS
 6jgn7RFK0VVmgnDAmTdzrC9pz5yuNnS9zRVOKxhNu8HSRTsMMaVo7k1ZPWOuniuUmI
 SItpKdCbP993cu2ZakvcH/Ke77CtSJleyhXPHTAESZWqp+h0cGI5I6MKCNxddPH31E
 YFm4aaa+omXuiDCZ36D0EaHrqOge7cw1i22QSCxjTxNOMKShGFdjzvW7BhQbKhjPAY
 +f11857VTIJpg==
Message-ID: <sashiko-outbox-265481@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 4/5] drm/msm: Keep the objects of queued VM_BIND
 unmaps pinned
To: "Jiwoo Kim" <arpe1618@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261212101152.1472-5-arpe1618@gmail.com>
References: <20261212101152.1472-1-arpe1618@gmail.com>
 <20261212101152.1472-5-arpe1618@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 11:31:34 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/msm: leak unmapped BO pins on error in
  msm_ioctl_vm_bind()
- [Low] drm/msm: double dev->gem_lru_mutex acquisition in
  msm_ioctl_vm_bind()
--

commit 09b644fcd3c921fed58800b7677bc619db20861a
Author: Jiwoo Kim <arpe1618@gmail.com>

drm/msm: Keep the objects of queued VM_BIND unmaps pinned

This commit pins GEM objects backing queued VM_BIND unmap operations
after vm_bind_job_prepare() and unpins them once the page table unmaps
are applied in msm_vma_job_run() or msm_vma_job_free().

> diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_=
gem_vma.c
> index 10464b01a37e8..4655cf73ac768 100644
> --- a/drivers/gpu/drm/msm/msm_gem_vma.c
> +++ b/drivers/gpu/drm/msm/msm_gem_vma.c

[ ... ]

> @@ -1445,6 +1494,32 @@ vm_bind_job_pin_objects(struct msm_vm_bind_job *jo=
b)
>  	return 0;
>  }
> =20
> +/*
> + * Pin the objects of the unmaps that vm_bind_job_prepare() queued, also=
 when
> + * it failed after queuing some of them.  Their VMAs are closed already,=
 so the
> + * shrinker can no longer remove these pages from the pgtables, but it c=
annot
> + * get to the objects yet, as they are still locked.  The job's fence ke=
eps
> + * them busy until the job runs, but the scheduler signals the fence of a
> + * killed job before the job is freed and its unmaps are applied.  So ke=
ep the
> + * objects pinned until their unmaps are applied, see vm_bind_job_apply_=
ops().
> + */
> +static void
> +vm_bind_job_pin_unmapped(struct msm_vm_bind_job *job)
> +{
> +	struct drm_device *dev =3D job->vm->drm;
> +	struct msm_vm_op *op;
> +
> +	if (!job->has_obj_unmaps)
> +		return;
> +
> +	mutex_lock(&dev->gem_lru_mutex);
> +	list_for_each_entry(op, &job->vm_ops, node) {
> +		if (op->op =3D=3D MSM_VM_OP_UNMAP && op->obj)
> +			msm_gem_pin_obj_locked(op->obj);
> +	}
> +	mutex_unlock(&dev->gem_lru_mutex);
> +}

[Severity: Low]
Can pinning the bound objects and the unmapped objects share a single
dev->gem_lru_mutex critical section?

msm_ioctl_vm_bind() acquires the device-wide dev->gem_lru_mutex
unconditionally in vm_bind_job_pin_objects() (even on pure unmap ioctls
with no bound BOs), and then acquires it a second time here for any
ioctl that unmaps or overwrites a mapped object.

Since drm_exec holds obj->resv across vm_bind_job_prepare(), keeping
msm_gem_make_resident_locked() beforehand and pinning both bound and
unmapped objects together afterward would avoid the extra global lock
round-trip, mirroring how msm_vma_job_run() batches unpinning.

[ ... ]

> @@ -1686,6 +1761,10 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *da=
ta, struct drm_file *file)
>  		goto out;
> =20
>  	ret =3D vm_bind_job_prepare(job);
> +
> +	/* Also on error, as some unmaps may have been queued already: */
> +	vm_bind_job_pin_unmapped(job);
> +
>  	if (ret)
>  		goto out;

[Severity: Medium]
Can a sync_file_create() failure just below this hunk permanently pin
the unmapped GEM objects?

When MSM_VM_BIND_FENCE_FD_OUT is set, sync_file_create() ->
anon_inode_getfile() -> alloc_empty_file() can fail without global OOM
if an unprivileged user hits files_stat.max_files or a memcg memory.max
limit on the filp/dentry caches.

The jump to out: only unpins job->ops[] BOs, and vm_bind_job_free()
discards job->vm_ops without unpinning op->obj or dropping its
reference.  Because the VMAs are already closed and the shrinker never
scans priv->lru.pinned, the backing RAM cannot be reclaimed until reboot.

On sync_file_create() failure the VM is not even marked unusable, so the
leak can be repeated.  Calling sync_file_create() after
drm_sched_entity_push_job() avoids leaking these pins and references and
satisfies the drm_sched_job_arm() requirement to push armed jobs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212101152.1472=
-1-arpe1618@gmail.com?part=3D4
