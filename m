Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F37606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 10:38:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKLVQ0IR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D9F010F45A;
	Mon, 21 Dec 2026 10:38:41 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BFF2810F45A
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 10:38:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CDF8961370;
 Mon, 21 Dec 2026 10:38:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 703A01F000D9;
 Mon, 21 Dec 2026 10:38:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797849514;
 bh=tiJsIj9+12m2b+DdC1pvKmjzBhCMp8OZc0dWSAGizmQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=PKLVQ0IRzIz5WkEuMHcbTk+U9WHQ9nH/S8181mPFbtg7UNzefrXiPSUCE/MaYTYzL
 AS7Gyk3wMD6KdXvb41p3u6Qy+MoWzHPtPTXH9Qbm0jyox4cHCkZuS3Qnrwon/Hqvs+
 9qK1YXXq9N+48xoj6NSOgUaYQIio6tibUUilauAcKPNm2kBWp+DRd12YjZC/ECH/wb
 usgUJXb8UFFwBxu0doUpGMa1YsAwQ+np66D0JXAY/FC9o7PlIrjcqlDFf8+Lh7TP3k
 l3QH9lVs71SG/dxdVzWnXmJdNQ/cj7JIUh2j62ahiLgK4vqSv//TUwXwfF2SRe3ptI
 nJFC90foaTcDA==
Message-ID: <sashiko-outbox-281493@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] drm/lima: disallow sharing heap buffers across VMs
To: "Li Sheng" <wirsbf@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261221101642.2175315-1-wirsbf@gmail.com>
References: <20261221101642.2175315-1-wirsbf@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 10:38:34 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/lima: unsynchronized reads and writes of bo->heap_size
--

commit 9facd3afa219b989250a4f67c82a37225287f982
Author: Li Sheng <wirsbf@gmail.com>

drm/lima: disallow sharing heap buffers across VMs

This commit rejects exporting heap buffers via PRIME in
lima_gem_prime_export() and prevents mapping a heap buffer into a second
VM in lima_vm_bo_add().

> diff --git a/drivers/gpu/drm/lima/lima_gem.c b/drivers/gpu/drm/lima/lima_=
gem.c
> index 97e1dc541c2e0..2a245adb4063a 100644
> --- a/drivers/gpu/drm/lima/lima_gem.c
> +++ b/drivers/gpu/drm/lima/lima_gem.c

[ ... ]

> @@ -178,6 +179,17 @@ static void lima_gem_object_close(struct drm_gem_obj=
ect *obj, struct drm_file *f
>  	lima_vm_bo_del(vm, bo);
>  }
> =20
> +static struct dma_buf *lima_gem_prime_export(struct drm_gem_object *obj,
> +					     int flags)
> +{
> +	struct lima_bo *bo =3D to_lima_bo(obj);
> +
> +	if (bo->heap_size)
> +		return ERR_PTR(-EINVAL);
> +
> +	return drm_gem_prime_export(obj, flags);
> +}
> +
>  static int lima_gem_pin(struct drm_gem_object *obj)
>  {
>  	struct lima_bo *bo =3D to_lima_bo(obj);

[ ... ]

> diff --git a/drivers/gpu/drm/lima/lima_vm.c b/drivers/gpu/drm/lima/lima_v=
m.c
> index c1b75b15c2605..3ec9135baa62c 100644
> --- a/drivers/gpu/drm/lima/lima_vm.c
> +++ b/drivers/gpu/drm/lima/lima_vm.c
> @@ -109,6 +109,11 @@ int lima_vm_bo_add(struct lima_vm *vm, struct lima_b=
o *bo, bool create)
>  		return -ENOENT;
>  	}
> =20
> +	if (bo->heap_size && !list_empty(&bo->va)) {
> +		err =3D -EINVAL;
> +		goto err_out0;
> +	}
> +
>  	bo_va =3D kzalloc_obj(*bo_va);
>  	if (!bo_va) {
>  		err =3D -ENOMEM;

[Severity: Low]
Can these plain reads of bo->heap_size race with lima_heap_alloc()?

When a GP task grows a heap buffer via lima_sched_recover_work() ->
lima_heap_alloc(), bo->heap_size =3D new_size is stored without holding
bo->lock or any other lock.  A concurrent DRM_IOCTL_PRIME_HANDLE_TO_FD
calling lima_gem_prime_export() (unlocked) or lima_vm_bo_add() (under
bo->lock) performs an unsynchronized plain read of bo->heap_size, causing
a KCSAN data race.

Updating bo->heap_size with WRITE_ONCE() and reading it with READ_ONCE()
(or using an immutable flag to identify heap buffers) would avoid the
race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221101642.2175=
315-1-wirsbf@gmail.com?part=3D1
