Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2934C606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 12:46:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gl8PDInT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 72C7710E1C0;
	Sun, 13 Dec 2026 12:46:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 10C3010E1C0
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 12:46:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BB8E941B61;
 Sun, 13 Dec 2026 12:46:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85D4A1F00936;
 Sun, 13 Dec 2026 12:46:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797165964;
 bh=uWfMgeH+TrDYkVzLhtNGw/Fzn1V4KaF/Vve9zmX04eQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gl8PDInTN0vFdlijy6HPoahmlvmSmSvnEzHj3XODY5R9C36DBzU8e2/I8d9vPickB
 o/fadhxUKMKuTQaY3MywG8YnE4XF8V0TMt9kKvkaOKlEPuaaOHJ4nkqWILgP0BgQWj
 tvri+nGFj5wHU4b76343oFXOKm2agJN3GQ7ykyjCP8wxYE6QcaE37kvPt0vRRsmljy
 2GSURxcb5pusRMftM6m0b/dY9WpZfzcdYicOvTxhKnAaKxaNHN9T9MsRGcFkYnRliW
 V7781AWOPObZ8usnV1WYGI4BNFuPy+1TYnJu0SkBvVXzqpFeGMeufPms4t+rkVKXZ9
 sLj8XXDZ0Qbvg==
Message-ID: <sashiko-outbox-266781@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 4/7] drm/msm: Create the VM_BIND fence fd after
 pushing the job
To: "Jiwoo Kim" <arpe1618@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261213123131.1149-5-arpe1618@gmail.com>
References: <20261213123131.1149-1-arpe1618@gmail.com>
 <20261213123131.1149-5-arpe1618@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 12:46:04 +0000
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
- [Medium] drm/msm: sync_file_create() failure in msm_ioctl_vm_bind()
  leaves VM usable
--

commit 19c44ef3f20eff1b2f4f4b2652a623b774530231
Author: Jiwoo Kim <arpe1618@gmail.com>

drm/msm: Create the VM_BIND fence fd after pushing the job

This patch moves sync_file_create() in msm_ioctl_vm_bind() after
drm_sched_entity_push_job() and skips unpinning or freeing the job on
error once it has been pushed.

> diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_=
gem_vma.c
> index c1f8a112d4790..fbf35a30313a0 100644
> --- a/drivers/gpu/drm/msm/msm_gem_vma.c
> +++ b/drivers/gpu/drm/msm/msm_gem_vma.c

[ ... ]

> @@ -1725,10 +1718,21 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *d=
ata, struct drm_file *file)
>  		to_msm_vm(vm)->last_fence =3D last_fence;
>  	}
> =20
> +	/*
> +	 * Only once the job is pushed, as an armed job must be pushed, and
> +	 * vm_bind_job_prepare() has changed the VM already.  So if this fails,
> +	 * the job runs nevertheless.
> +	 */
> +	if (args->flags & MSM_VM_BIND_FENCE_FD_OUT) {
> +		sync_file =3D sync_file_create(fence);
> +		if (!sync_file)
> +			ret =3D -ENOMEM;
> +	}

[Severity: Medium]
Should a sync_file_create() failure here mark the VM unusable with
msm_gem_vm_unusable(vm)?

If sync_file_create() fails at the system file limit, msm_ioctl_vm_bind()
returns -ENOMEM without setting args->fence_fd, even though
vm_bind_job_prepare() has already modified the VMAs and the job has been
pushed.

Leaving the VM usable lets userspace continue with a diverged view of its
address space and without the requested out-fence fd, unlike
vm_bind_job_prepare(), which calls msm_gem_vm_unusable() when failing
after modifying it.

Calling msm_gem_vm_unusable(vm) here, or allocating the sync_file before
vm_bind_job_prepare(), would avoid leaving the VM in a desynchronized
state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213123131.1149=
-1-arpe1618@gmail.com?part=3D4
