Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42ACF606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 11:14:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TWAYnOIs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A2DC410E8DD;
	Sat, 12 Dec 2026 11:14:15 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1B6FD10E8DD
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 11:14:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C611845588;
 Sat, 12 Dec 2026 11:14:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 978081F01562;
 Sat, 12 Dec 2026 11:14:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797074048;
 bh=gVTOD0SIhA/B9Sp8ljfhylqtapOC8qR07xMSNWxJ6TU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=TWAYnOIsMitgzCl1E/Qku/uCmxoGGWyzAwkrql81HstqoZGVcfWUv7be/nclekfur
 yhBO1TFBN8AgH1TKEJ6/5vNvjf9L0WGt4L0R/dW/veR9uSHRZ93Mdei0GCVZpLz1hC
 hARpIZq10rmj4dxXv5PRlcdHmapIrHQ1Vh++ZN2b9KFrNdB2pX0CMSg2Fe+DmLUmmv
 ysRd2z3ZwV3gXlxgn93Qe0Aq1JcDfDkTOcfamTuMtANNlLQkstgrvd3Z0nawebw+eC
 ZnsnmV4l6IJ2lzRs9OjL8/z7Rhp/b9bBWx7zpB2aOfz55/Ks+MrVerSFqmJnU3wev+
 Iv5qNTZYdTIWg==
Message-ID: <sashiko-outbox-265471@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 3/5] drm/msm: Reject VM_BIND maps of _NO_SHARE
 objects of other VMs early
To: "Jiwoo Kim" <arpe1618@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261212101152.1472-4-arpe1618@gmail.com>
References: <20261212101152.1472-1-arpe1618@gmail.com>
 <20261212101152.1472-4-arpe1618@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 11:14:08 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm: vm_bind_job_lookup_ops() logs overwritten op->handle
  union member
--

commit f2bd2da6858a71e431414157839bb76810f7f71b
Author: Jiwoo Kim <arpe1618@gmail.com>

drm/msm: Reject VM_BIND maps of _NO_SHARE objects of other VMs early

This commit checks in vm_bind_job_lookup_ops() whether a _NO_SHARE object
belongs to another VM and rejects the VM_BIND ioctl before any VMAs are
modified.

> diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_=
gem_vma.c
> index 27aaabf8bb83f..10464b01a37e8 100644
> --- a/drivers/gpu/drm/msm/msm_gem_vma.c
> +++ b/drivers/gpu/drm/msm/msm_gem_vma.c
> @@ -1227,6 +1227,18 @@ vm_bind_job_lookup_ops(struct msm_vm_bind_job *job=
, struct drm_msm_vm_bind *args
>  				   op->range, op->obj_offset, obj->size);
>  			goto out_unlock;
>  		}
> +
> +		/*
> +		 * Check this before anything is changed, see msm_gem_vma_new().
> +		 * Another file can open a _NO_SHARE object through its flink
> +		 * name.
> +		 */
> +		if ((to_msm_bo(obj)->flags & MSM_BO_NO_SHARE) &&
> +		    obj->resv !=3D drm_gpuvm_resv(job->vm)) {
> +			ret =3D UERR(EINVAL, dev, "_NO_SHARE handle %u of another VM at index=
 %u\n",
> +				   op->handle, i);
> +			goto out_unlock;
> +		}

[Severity: Low]
Does this UERR() read op->handle after op->obj =3D obj has already overwrit=
ten
it?

In struct msm_vm_bind_op, obj and handle share an anonymous union, and
op->obj =3D obj earlier in vm_bind_job_lookup_ops() overwrites it.  Passing
op->handle to %u then logs 32 unhashed bits of the kernel drm_gem_object
pointer instead of the userspace handle when DRM driver debug logging is on.

Saving op->handle in a local variable before assigning op->obj =3D obj avoi=
ds
logging the overwritten union member.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212101152.1472=
-1-arpe1618@gmail.com?part=3D3
