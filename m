Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2651606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMvJ9n6L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 41E5C10E541;
	Tue, 15 Dec 2026 15:53:57 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A96A610E541
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 15:53:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E8E0161F1D;
 Tue, 15 Dec 2026 15:53:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D56B1F01565;
 Tue, 15 Dec 2026 15:53:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797350029;
 bh=BjPqyYvOT4lGSjDPJmU6AC/HL27YcPHIYFbHuQ+PIXY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ZMvJ9n6LUyePaTuyJcWF8Vh0hkKdba6GmqOuWpXekzLKJYepRJpd5olY4aYIZcODH
 Z12E8gtTpEl3vNHitDyQViHisK5f9VecUnUn5apTsPJwAY+qlmCyeNOp2VehZe3JIu
 MT1hXEglBshIy7pAqyPc/gVIntRuD/5k01RveghW1FoMLxAJoIcRug0wfDdXw/BZCH
 7nLy5DONWIKmKi5kd5I7tCo0j8PgI+uVcNlwSFWmBuZdRnVAmaXdbx7pdw7G/7Z+Sc
 IfAHiGogcRpgFnotHsxkbxGSbKsGJICCq0oWVvPeFXCVnHnSYfRuOPPoB4IuIBOz55
 XodjvoMtAMw/g==
Message-ID: <sashiko-outbox-271019@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: Patch "drm/ttm: Destroy the ttm_tt in ttm_bo_move_null() when
 it's no longer needed" has been added to the 6.18-stable tree
To: gregkh@linuxfoundation.org, dri-devel@lists.freedesktop.org
In-Reply-To: <2026121515-chooser-bash-737c@gregkh>
References: <2026121515-chooser-bash-737c@gregkh>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 15:53:49 +0000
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
- [High] drm/ttm: DMA UAF in ttm_bo_move_null() without waiting on
  dma_resv fences
--

commit 3c4a4924e1b99c37014782fff77dbb9dec5fe303
Author: gregkh@linuxfoundation.org <gregkh@linuxfoundation.org>

Patch "drm/ttm: Destroy the ttm_tt in ttm_bo_move_null() when it's no longe=
r needed" has been added to the 6.18-stable tree

This commit moves ttm_bo_move_null() out of ttm_bo.h into ttm_bo_util.c,
exports it, and makes it destroy bo->ttm when new_mem is NULL or its memory
type manager does not use a ttm_tt.

Link: https://patch.msgid.link/20261124190954.47690-1-thomas.hellstrom@linu=
x.intel.com

> diff --git a/drivers/gpu/drm/ttm/ttm_bo_util.c b/drivers/gpu/drm/ttm/ttm_=
bo_util.c
> index acbbca9d5c92f..5985bb1feb41a 100644
> --- a/drivers/gpu/drm/ttm/ttm_bo_util.c
> +++ b/drivers/gpu/drm/ttm/ttm_bo_util.c
> @@ -202,6 +202,26 @@ int ttm_bo_move_memcpy(struct ttm_buffer_object *bo,
>  }
>  EXPORT_SYMBOL(ttm_bo_move_memcpy);
> =20
> +/**
> + * ttm_bo_move_null() - assign memory for a buffer object.
> + * @bo: The bo to assign the memory to.
> + * @new_mem: The memory to be assigned, or NULL.
> + *
> + * Free the current resource of @bo and assign @new_mem to it. If @new_m=
em is
> + * NULL or its memory type manager doesn't use a &struct ttm_tt, the bo's
> + * &struct ttm_tt, if any, is unpopulated and destroyed.
> + */
> +void ttm_bo_move_null(struct ttm_buffer_object *bo,
> +		      struct ttm_resource *new_mem)
> +{
> +	if (!new_mem || !ttm_manager_type(bo->bdev, new_mem->mem_type)->use_tt)
> +		ttm_bo_tt_destroy(bo);
> +
> +	ttm_resource_free(bo, &bo->resource);
> +	ttm_bo_assign_mem(bo, new_mem);
> +}
> +EXPORT_SYMBOL(ttm_bo_move_null);

[Severity: High]
Can calling ttm_bo_tt_destroy() here free bo->ttm's backing pages while GPU
DMA is still accessing them?

ttm_bo_move_null() unpopulates and destroys bo->ttm without waiting for act=
ive
dma_resv fences on bo.  In amdgpu_bo_move(), moves to AMDGPU_PL_DOORBELL
(initialized with use_tt =3D false) call ttm_bo_move_null() without waiting=
 on
fences via ttm_bo_wait_ctx().

With amdgpu.user_queue enabled, an unprivileged render-node user can submit
work to a GTT BO and then pass that GEM handle to DRM_IOCTL_AMDGPU_USERQ
(amdgpu_userq_get_doorbell_index() -> amdgpu_bo_pin() -> ttm_bo_validate() =
->
amdgpu_bo_move()).

Because amdgpu_bo_move_notify() only invalidates VM bookkeeping without
waiting on active GPU fences, ttm_bo_tt_destroy() immediately frees the
physical pages while in-flight GPU jobs still hold live PTEs to them, causi=
ng
a GPU DMA use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/2026121515-chooser-=
bash-737c@gregkh?part=3D1
