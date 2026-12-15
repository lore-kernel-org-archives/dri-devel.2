Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE686606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:11:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqKYCerY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1539510EDBB;
	Tue, 15 Dec 2026 22:11:51 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 33EE410EDDB
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:11:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 47ABF60DEA;
 Tue, 15 Dec 2026 22:11:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEDCF1F00936;
 Tue, 15 Dec 2026 22:11:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797372704;
 bh=EgAqv2f7Wx1+kK2My0w0iQaoNteTzfgr+E3va86SOPA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kqKYCerYnAH4UERwx8cDb3n07Is947DtsLRq4EHg6IfJoeYjadg2I91ZrnGvqT7ZH
 70r20GAc/4p9C3j8nPdzRQuwKHiAxdZDndwJMpnPFVizSzdZ8oI/ighKyDVXsBt2PR
 2Qs3P/Ukt8uZNOrA8WmYb3jnwu0dZNaxzyLu1i1z6I3vYgBKH1yH2T5tqwwunIgXTa
 fl5EEKXXKk/oZ0d3IvZjWyQc9tQAN3UjmR8kd6ShDRaJgpHe6exS/1W61xLYL+48HT
 9KpZbv91yTgGQ5wbOOx0DCqBnMO0cazIysXOafyYtm/ESBl2mwg0CZ6+TKz0OMdNxi
 a+p3MMuMm/RRg==
Message-ID: <sashiko-outbox-271507@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/nouveau: return the bo's offset from GEM_INFO again
 on pre-NV50
To: "Matt Turner" <mattst88@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215-nouveau-pre-nv50-gem-info-v1-1-39850d21d55f@gmail.com>
References: <20261215-nouveau-pre-nv50-gem-info-v1-1-39850d21d55f@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 22:11:43 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/nouveau: unlocked nvbo->offset read in nouveau_gem_info()
--

commit 7ea9fe424598b67bae9f95a4bbd38c70277e7c6e
Author: Matt Turner <mattst88@gmail.com>

drm/nouveau: return the bo's offset from GEM_INFO again on pre-NV50

This commit reorders the checks in nouveau_gem_info() so that VM_BIND
clients receive offset 0 while pre-NV50 clients receive nvbo->offset again.

> diff --git a/drivers/gpu/drm/nouveau/nouveau_gem.c b/drivers/gpu/drm/nouv=
eau/nouveau_gem.c
> index 51188be57221f..2142f0d0767ec 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_gem.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_gem.c
> @@ -310,9 +310,9 @@ nouveau_gem_info(struct drm_file *file_priv, struct d=
rm_gem_object *gem,
>  		rep->domain =3D NOUVEAU_GEM_DOMAIN_GART;
>  	else
>  		rep->domain =3D NOUVEAU_GEM_DOMAIN_VRAM;
> -	rep->offset =3D nvbo->offset;
> -	if (vmm->vmm.object.oclass >=3D NVIF_CLASS_VMM_NV50 &&
> -	    !nouveau_cli_uvmm(cli)) {
> +	if (nouveau_cli_uvmm(cli)) {
> +		rep->offset =3D 0;
> +	} else if (vmm->vmm.object.oclass >=3D NVIF_CLASS_VMM_NV50) {
>  		int ret;
> =20
>  		ret =3D ttm_bo_reserve(&nvbo->bo, false, false, NULL);
> @@ -327,8 +327,9 @@ nouveau_gem_info(struct drm_file *file_priv, struct d=
rm_gem_object *gem,
> =20
>  		rep->offset =3D vma->addr;
>  		ttm_bo_unreserve(&nvbo->bo);
> -	} else
> -		rep->offset =3D 0;
> +	} else {
> +		rep->offset =3D nvbo->offset;
> +	}

[Severity: Medium]
Should this read of nvbo->offset be protected by ttm_bo_reserve()?

Neither nouveau_gem_ioctl_info() nor nouveau_gem_ioctl_new() reserves the
BO, and on pre-NV50 this else branch now returns nvbo->offset to userspace
without holding bo->base.resv.  The writer, nouveau_bo_move_ntfy(), updates
the 64-bit nvbo->offset under bo->base.resv during a move or eviction, and
nouveau_bo_move() updates it before the move completes and rolls it back if
the move fails:

CPU0                              CPU1
nouveau_gem_ioctl_info()          nouveau_bo_move()  (holds bo->base.resv)
  nouveau_gem_info()
    rep->domain =3D ...
                                    nouveau_bo_move_ntfy(bo, new_reg)
                                      nvbo->offset =3D ...
    rep->offset =3D nvbo->offset    <-- data race / torn or stale offset
                                    ttm_bo_wait_ctx() fails
                                    nouveau_bo_move_ntfy(bo, bo->resource)

Without bo->base.resv, a concurrent move causes a data race on nvbo->offset
that can tear on 32-bit architectures such as ppc32, and userspace can
receive a mismatched domain and offset or an offset from an aborted move.

Moving ttm_bo_reserve() to cover both the domain check and the offset
lookup in nouveau_gem_info() would serialize both reads against concurrent
moves.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-nouveau-pr=
e-nv50-gem-info-v1-1-39850d21d55f@gmail.com?part=3D1
