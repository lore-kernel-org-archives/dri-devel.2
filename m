Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CAD8606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 23:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTj9LBXY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F0CA5113056;
	Thu, 10 Dec 2026 23:53:27 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8FD8C113056
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:53:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CB57B60601;
 Thu, 10 Dec 2026 23:53:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 646381F0092B;
 Thu, 10 Dec 2026 23:53:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796946801;
 bh=WE5zaLQPZMV+KS/6vlfosNJ2k3WS8pg7wLANwTKsQcQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=eTj9LBXY/YezAViP2vOvILxAEMs1a+YXgyy+W6uf3kWC07TaXnvgyWu/HVSTS46ZU
 7kipGD3QkUmdufc1C4S+Cuj85SBfebrfA448Bt59tvOCJmgBNHxofg1qC+vUaATc47
 ANJiFcK/iaiboXDKhQ/6WsST4+5kX7ovvdRv5Z1IVsDwGBTpFKi6QSOl6X0vfY/vXU
 0ZbHnVuy9x+IewdBqgxOcd9xHx7alBKuOHgpalOEWbbesvZuX6dmdfqp0INqB4nDeS
 8L/3LsqAU3fRMf6Pp12M1fmgLiPgIITSkxjmW2MMBCA4v6YLaIKL8sNuf+oc3Yr8Ud
 j/XMVO54eyUhg==
Message-ID: <sashiko-outbox-262217@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/7] drm/prime: drm_gem_prime_handle_to_dmabuf() cleanup
To: "Rob Clark" <robin.clark@oss.qualcomm.com>, dri-devel@lists.freedesktop.org
Cc: media-ci@linuxtv.org
In-Reply-To: <20261210234218.19900-7-robin.clark@oss.qualcomm.com>
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
 <20261210234218.19900-7-robin.clark@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 23:53:21 +0000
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
- [Low] drm/prime: split NULL __free() obj decl in
  drm_gem_prime_handle_to_dmabuf()
--

commit 6eedfb4b3145b7eb97083a5cdb54dcad9225bfba
Author: Rob Clark <robin.clark@oss.qualcomm.com>

drm/prime: drm_gem_prime_handle_to_dmabuf() cleanup

This commit converts drm_gem_prime_handle_to_dmabuf() to use guard(mutex)
and __free() cleanup helpers for file_priv->prime.lock, obj, and dmabuf.

> diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
> index 63bd62be3fa17..30b0c7a5f7279 100644
> --- a/drivers/gpu/drm/drm_prime.c
> +++ b/drivers/gpu/drm/drm_prime.c
> @@ -432,21 +432,19 @@ struct dma_buf *drm_gem_prime_handle_to_dmabuf(stru=
ct drm_device *dev,
>  			       struct drm_file *file_priv, uint32_t handle,
>  			       uint32_t flags)
>  {
> -	struct drm_gem_object *obj;
> +	struct drm_gem_object *obj __free(drm_gem_put) =3D NULL;
> +	struct dma_buf *dmabuf __free(dma_buf) =3D NULL;
>  	int ret =3D 0;
> -	struct dma_buf *dmabuf;
> =20
> -	mutex_lock(&file_priv->prime.lock);
> +	guard(mutex)(&file_priv->prime.lock);
>  	obj =3D drm_gem_object_lookup(file_priv, handle);

[Severity: Low]
Could obj be defined and initialized in a single statement after
guard(mutex)(&file_priv->prime.lock)?

Per include/linux/cleanup.h, __free() variables should be initialized at
their declaration rather than declared NULL at the top of the function.
Defining obj after guard(mutex) (and declaring dmabuf after obj) also
keeps the teardown order aligned with acquisition, so dmabuf and obj are
released before file_priv->prime.lock is unlocked.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210234218.1990=
0-1-robin.clark@oss.qualcomm.com?part=3D6
