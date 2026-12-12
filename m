Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36FC9606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 00:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3gJ0C8c
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 74D4010E055;
	Sat, 12 Dec 2026 00:55:12 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0614110E055
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 00:55:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AFDFA44071;
 Sat, 12 Dec 2026 00:55:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80CA01F01562;
 Sat, 12 Dec 2026 00:55:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797036905;
 bh=te8J8EbSJmAffFyKcTkpv+dSViT6a5u0/eZp/4LUa9U=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Y3gJ0C8ckH/LSJlYE4lkGkBK/+xgMqC352LaEZXMV5BgbchkN2js67a/5sPFrtNJh
 E8W79XkV1BPa4PCFEJaZtp9xg1iBu4UwJGNiwVlwFC/K9u+nS1Zpwtx/8L7YehLm8A
 QoaQ3UNncI83TiEJNO3aZ98p3GKR5i10RCddKdZB4VM3O3FPZ6QL6O7f1R2YicqRUS
 RAOsREqLRMhPKoSeLo1/9LSypS0SPJeTW26DHEqLSuZ0B444iZkMqouMo1jcU+H/On
 waofBM2T5Q1es+EAsBGeS0q5ib/TcM1kjx+kzyEWRCp8kYAK5ets2FFMZNKr8JSga/
 Oo4GF4V7r6SWw==
Message-ID: <sashiko-outbox-264827@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 3/4] drm/msm: Keep the objects of queued VM_BIND
 unmaps pinned
To: "Jiwoo Kim" <arpe1618@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261212003423.999-4-arpe1618@gmail.com>
References: <20261212003423.999-1-arpe1618@gmail.com>
 <20261212003423.999-4-arpe1618@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 00:55:05 +0000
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
- [High] drm/msm: permanent memory pin leak on msm_ioctl_vm_bind() error
  paths
- [Medium] drm/msm: unconditional gem_lru_mutex walk in
  vm_bind_job_pin_unmapped()
--

commit 6e8412b5473ee74e239f6bb7fcd7ac3cb50453ed
Author: Jiwoo Kim <arpe1618@gmail.com>

drm/msm: Keep the objects of queued VM_BIND unmaps pinned

This commit pins GEM objects referenced by queued VM_BIND unmap ops
after vm_bind_job_prepare() and unpins them once the unmaps are applied
in msm_vma_job_run() or msm_vma_job_free().

> diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_=
gem_vma.c
> index 27aaabf8bb83f..e6a31eb158715 100644
> --- a/drivers/gpu/drm/msm/msm_gem_vma.c
> +++ b/drivers/gpu/drm/msm/msm_gem_vma.c

[ ... ]

> @@ -1433,6 +1477,29 @@ vm_bind_job_pin_objects(struct msm_vm_bind_job *jo=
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
> +	mutex_lock(&dev->gem_lru_mutex);
> +	list_for_each_entry(op, &job->vm_ops, node) {
> +		if (op->op =3D=3D MSM_VM_OP_UNMAP && op->obj)
> +			msm_gem_pin_obj_locked(op->obj);
> +	}
> +	mutex_unlock(&dev->gem_lru_mutex);
> +}

[Severity: Medium]
Does vm_bind_job_pin_unmapped() need to take dev->gem_lru_mutex and walk
job->vm_ops when no object unmaps were queued?

This runs on every DRM_IOCTL_MSM_VM_BIND call, including pure map or
sparse MAP_NULL ioctls with many individually allocated MSM_VM_OP_MAP
ops and zero unmaps.  Holding the device-wide dev->gem_lru_mutex across
that O(N) walk stalls submit_pin_objects() and msm_job_run() globally.

Tracking whether any object unmap was queued in vm_op_enqueue(), or
keeping those unmap ops on a separate list, would skip the lock when
there is nothing to pin and avoid walking map ops under it.

[ ... ]

> @@ -1674,6 +1741,10 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *da=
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

[Severity: High]
Can calling vm_bind_job_pin_unmapped() on error paths permanently pin
and leak arbitrarily large GEM objects?

On error in vm_bind_job_prepare() or sync_file_create(), the out: path
only unpins job->ops[] BOs via vm_bind_job_unpin_objects(), and
vm_bind_job_free() frees job->vm_ops without unpinning op->obj or
dropping its reference.

An unprivileged user with two authenticated DRM fds can loop on this by
opening a flinked MSM_BO_NO_SHARE BO on a second VM and submitting one
MSM_VM_BIND_OP_MAP over an existing mapping.

Inside vm_bind_job_prepare(), drm_gpuvm_sm_map() queues the unmap before
msm_gem_vma_new() returns -EINVAL, and the VM stays usable since i =3D=3D 0.
Each iteration leaves the victim BO permanently in priv->lru.pinned past
process exit, allowing unbounded physical RAM exhaustion.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212003423.999-=
1-arpe1618@gmail.com?part=3D3
