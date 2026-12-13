Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 486E5606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 12:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GoxilaDY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F5D210E5F4;
	Sun, 13 Dec 2026 12:46:24 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E1F8510E5F4
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 12:46:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CAF4544F79;
 Sun, 13 Dec 2026 12:46:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D74B1F00936;
 Sun, 13 Dec 2026 12:46:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797165978;
 bh=ZOJlnBidWjEMcfuDKdSxgxkSDgb7IV6JsGDwiT50ebs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=GoxilaDYQ+5oZvmLxoBtETRD2IhAmsJhjHFdQYcI+ZRaVLKnqbk01UcQ8hM7BQoTp
 kW/gaRRkNIol5D5XtcOjfqUemCyQvz4mEkTxRnqjdYjGpNMFawBHdz6RslMiVLrGhk
 giK+rOBLBUpyn6eCO/9/p+dUkPV0Y4+2vH5EB2hy4Yi+ClJc4GI5SsibPVpju+iGNR
 vHQojBIQV8112Qfe60WkGq8IPLLyCkgPXUomfdOGoMpYhQ0yGLwxmbRQNvTen5nZmz
 Zh+Ou+Gw5eeuNJ1PRK2OjODOsMQ0SIy75cAO1xpJCtzDed1ChRuqEUBwO/+En8FEtR
 A4lZ5KELeKM6Q==
Message-ID: <sashiko-outbox-266783@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 5/7] drm/msm: Keep the objects of queued VM_BIND
 unmaps pinned
To: "Jiwoo Kim" <arpe1618@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261213123131.1149-6-arpe1618@gmail.com>
References: <20261213123131.1149-1-arpe1618@gmail.com>
 <20261213123131.1149-6-arpe1618@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 12:46:18 +0000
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
- [Low] drm/msm: double dev->gem_lru_mutex lock in msm_ioctl_vm_bind()
- [Low] drm/msm: per-op dev->gem_lru_mutex lock bounce in
  msm_vma_job_free()
--

commit 6f5e02dac706d28655a606b4ac2f90b26972dbdd
Author: Jiwoo Kim <arpe1618@gmail.com>

drm/msm: Keep the objects of queued VM_BIND unmaps pinned

This commit pins GEM objects referenced by queued VM_BIND unmap operations
after vm_bind_job_prepare() and unpins them once the unmaps are applied in
msm_vma_job_run() or msm_vma_job_free().

> diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_=
gem_vma.c
> index fbf35a30313a0..1538aae3bf78b 100644
> --- a/drivers/gpu/drm/msm/msm_gem_vma.c
> +++ b/drivers/gpu/drm/msm/msm_gem_vma.c

[ ... ]

> @@ -880,17 +915,31 @@ msm_vma_job_free(struct drm_sched_job *_job)

[ ... ]

> -	if (!list_empty(&job->vm_ops))
> -		vm_bind_job_apply_ops(job, -ECANCELED);
> +	if (!list_empty(&job->vm_ops)) {
> +		struct msm_vm_op *op;
> +		LIST_HEAD(unmapped);
> +
> +		vm_bind_job_apply_ops(job, -ECANCELED, &unmapped);
> +
> +		/* As for the BOs in vm_bind_job_free(): */
> +		list_for_each_entry(op, &unmapped, node) {
> +			msm_gem_lock(op->obj);
> +			msm_gem_unpin_locked(op->obj);
> +			msm_gem_unlock(op->obj);
> +		}
> +
> +		vm_bind_ops_free(&unmapped);
> +	}

[Severity: Low]
Can this loop bounce the device-global dev->gem_lru_mutex once per unmapped
VMA when a killed job is freed?

Each msm_gem_unpin_locked() call takes dev->gem_lru_mutex and relinks the
object on the LRU.  Because one range unmap can unmap thousands of sparse
drm_gpuva entries backed by the same BO, freeing a killed job can contend on
dev->gem_lru_mutex with concurrent submissions in other processes.

Batching the object locks with drm_exec (or coalescing repeated op->obj
unpins) under one dev->gem_lru_mutex acquisition would avoid the per-op lock
bounces.

[ ... ]

> @@ -1444,6 +1493,32 @@ vm_bind_job_pin_objects(struct msm_vm_bind_job *jo=
b)
>  	return 0;
>  }
> =20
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

[Severity: Low]
Does msm_ioctl_vm_bind() now acquire dev->gem_lru_mutex twice on every ioctl
that unmaps or overwrites a mapped object?

vm_bind_job_pin_objects() takes dev->gem_lru_mutex unconditionally before
vm_bind_job_prepare() (even on pure unmap ioctls), and
vm_bind_job_pin_unmapped() takes it again while walking all MAP and UNMAP
entries in job->vm_ops, adding contention on this device-global mutex.

Since vm_bind_job_prepare() does not inspect pin_count or obj->lru and
drm_exec keeps all object locks held until drm_exec_fini(), pinning both
bound and unmapped objects in one dev->gem_lru_mutex section after
vm_bind_job_prepare() would avoid the extra lock round-trip.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213123131.1149=
-1-arpe1618@gmail.com?part=3D5
