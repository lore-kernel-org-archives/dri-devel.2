Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6F7606A335
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 13:08:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T0Y/MZ4l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9193F10F2A5;
	Tue, 29 Dec 2026 13:08:29 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C971910F2A5
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 13:08:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id F20BA60D05;
 Tue, 29 Dec 2026 13:08:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F3DD1F000DD;
 Tue, 29 Dec 2026 13:08:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798549702;
 bh=9ObwFfPN19jFghPV+D8Q1meBthhCNqYzm9YytNpjKog=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=T0Y/MZ4lktQNLzwfO8F0aRj/NKjiLYuUJN8wuBalOnmXDW2e5LUSaXCO3vh5blgxT
 tpOSYpz5NaBXF43PBcLk17lZupptK3dsKYOFv05RRIynasqLt+rToFF5lcDxNQT1bJ
 Ky028IyiMIYTxHWrlMI5HATYBxgItJkuTBTp3OW709P0Rxu3YHK9d1VnEpv6UDqnhj
 FldHgiss0ysJ+vQOaDLOk2sA9tELRKvqxZ2UxiiGeH4lKN80wXbsHKCE6RFCHkzwCK
 WzMo+qtjcnFkvZrmoJxwLdMfVepQ0fvVJGxXd9jn9KLvmuqscYTCw9UVNXYer0PA61
 1jG22H+D6z5nQ==
Message-ID: <sashiko-outbox-291572@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] accel/ivpu: Check the exported object in
 ivpu_gem_prime_handle_to_fd()
To: "Shahak Morag" <smorag@akamai.com>
Cc: dri-devel@lists.freedesktop.org, media-ci@linuxtv.org
In-Reply-To: <20261229-p-17-v1-1-99fdb2829107@akamai.com>
References: <20261229-p-17-v1-1-99fdb2829107@akamai.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 13:08:22 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] accel/ivpu: export dma-buf before fd alloc in
  ivpu_gem_prime_handle_to_fd()
--

commit 0164db844a251962522db8154fcdfefe1e984da1
Author: Shahak Morag <smorag@akamai.com>

accel/ivpu: Check the exported object in ivpu_gem_prime_handle_to_fd()

This commit changes ivpu_gem_prime_handle_to_fd() to hold the reference
to the checked GEM object, export it via drm_gem_prime_handle_to_dmabuf(),
and verify that dmabuf->priv matches the object before installing an fd
with dma_buf_fd().

> diff --git a/drivers/accel/ivpu/ivpu_drv.c b/drivers/accel/ivpu/ivpu_drv.c
> index 2c761a6aa6cad..b77b19c79f963 100644
> --- a/drivers/accel/ivpu/ivpu_drv.c
> +++ b/drivers/accel/ivpu/ivpu_drv.c

[ ... ]

> @@ -624,13 +627,37 @@ static int ivpu_gem_prime_handle_to_fd(struct drm_d=
evice *dev, struct drm_file *
> =20
>  	if (drm_gem_is_imported(obj)) {
>  		/* Do not allow re-exporting */
> -		drm_gem_object_put(obj);
> -		return -EOPNOTSUPP;
> +		ret =3D -EOPNOTSUPP;
> +		goto out_put;
>  	}
> =20
> -	drm_gem_object_put(obj);
> +	dmabuf =3D drm_gem_prime_handle_to_dmabuf(dev, file_priv, handle, flags=
);
> +	if (IS_ERR(dmabuf)) {
> +		ret =3D PTR_ERR(dmabuf);
> +		goto out_put;
> +	}
> +
> +	/*
> +	 * The handle was looked up again and may now refer to another,
> +	 * possibly imported, object. Only export the object checked above.
> +	 */
> +	if (dmabuf->priv !=3D obj) {
> +		dma_buf_put(dmabuf);
> +		ret =3D -EOPNOTSUPP;
> +		goto out_put;
> +	}
> =20
> -	return drm_gem_prime_handle_to_fd(dev, file_priv, handle, flags, prime_=
fd);
> +	ret =3D dma_buf_fd(dmabuf, flags);
> +	if (ret < 0) {
> +		dma_buf_put(dmabuf);
> +		goto out_put;
> +	}

[Severity: Medium]
Can calling drm_gem_prime_handle_to_dmabuf() before dma_buf_fd() leave
obj->dma_buf and file_priv->prime populated when fd allocation fails?

drm_gem_prime_handle_to_dmabuf() creates and caches the dma-buf on
obj->dma_buf and in file_priv->prime with extra references.  If
dma_buf_fd() then fails with -EMFILE, dma_buf_put() only drops the
caller's reference, leaving that cached dma-buf behind.

Because dma_buf_getfile() fixes the file access mode at first export, a
failed call without DRM_RDWR caches an O_RDONLY dma-buf, so a later retry
with DRM_RDWR receives the read-only dma-buf and fails writable mmap with
-EACCES.

Reserving the fd up front with get_unused_fd_flags(), releasing it with
put_unused_fd() on error, and installing it with dma_buf_fd_install(),
as drm_gem_prime_handle_to_fd() does, would avoid mutating export state
on -EMFILE.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-p-17-v1-1-=
99fdb2829107@akamai.com?part=3D1
