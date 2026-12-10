Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 449E6606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 23:53:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nv180Cor
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A8B6110E48E;
	Thu, 10 Dec 2026 23:53:06 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1454410E48E
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:53:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F1359402B3;
 Thu, 10 Dec 2026 23:53:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B860F1F0092B;
 Thu, 10 Dec 2026 23:53:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796946780;
 bh=jU3Xr6X1qZtR8bgIxHqlIJZfv7jm6rncIieLes8q5o4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nv180CorL4K9SJ64QWuyNCfGD1VyfNm/VTEbqamIlhdIvlDpv1XEQcnTpuDK3R8ZN
 +ZUwws8cJkmy0SD3TC3lRROZk25MulEFjpxnfh37PJCaPVj99feaHlQp7dV0+9VGvw
 sZqhoiFFPZ/f6FnZuE99vgU+7OaaKLn4qGCek0RfzXf0fTFZn+QJ6/oHLv+F7T3WBI
 /xPftOgywqC+EroVl7cYV/h2dC2ifhGd5/ZtwVMnI07+RVkqbhIGvtyPfrbtAoZHnd
 VClYKlJW4FaUMoocGsh3yOCgRqWZWqbfhuWaCBByeYCyuo7JmGm0Jo96D25hvQdcAl
 zsLCdsq5yCW+g==
Message-ID: <sashiko-outbox-262216@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 7/7] drm/prime: drm_gem_prime_fd_to_handle() cleanup
To: "Rob Clark" <robin.clark@oss.qualcomm.com>, dri-devel@lists.freedesktop.org
Cc: media-ci@linuxtv.org
In-Reply-To: <20261210234218.19900-8-robin.clark@oss.qualcomm.com>
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
 <20261210234218.19900-8-robin.clark@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 23:53:00 +0000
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
- [High] drm/prime: self-deadlock on prime.lock in
  drm_gem_prime_fd_to_handle()
- [Low] drm/prime: mixed goto and cleanup helpers in
  drm_gem_prime_fd_to_handle()
--

commit a8fca51dbbb18c92dc9da175c322b31849f7e9ba
Author: Rob Clark <robin.clark@oss.qualcomm.com>

drm/prime: drm_gem_prime_fd_to_handle() cleanup

This commit converts drm_gem_prime_fd_to_handle() to use scope-based cleanup
helpers (__free() and guard(mutex)) for dma_buf, obj, and
file_priv->prime.lock.

> diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
> index 30b0c7a5f7279..aed0b3cfdb63f 100644
> --- a/drivers/gpu/drm/drm_prime.c
> +++ b/drivers/gpu/drm/drm_prime.c
> @@ -293,20 +293,20 @@ int drm_gem_prime_fd_to_handle(struct drm_device *d=
ev,
>  			       struct drm_file *file_priv, int prime_fd,
>  			       uint32_t *handle)
>  {
> -	struct dma_buf *dma_buf;
> -	struct drm_gem_object *obj;
> +	struct dma_buf *dma_buf __free(dma_buf) =3D NULL;
> +	struct drm_gem_object *obj __free(drm_gem_put) =3D NULL;
>  	int ret;
> =20
>  	dma_buf =3D dma_buf_get(prime_fd);

[Severity: Low]
Can dma_buf be defined and initialized in a single statement rather than
initializing it to NULL first?  Per cleanup.h conventions, it is also
better not to mix goto-based unwinding (goto out_unlock and goto fail)
with guard() and __free() in the same function.

>  	if (IS_ERR(dma_buf))
>  		return PTR_ERR(dma_buf);
> =20
> -	mutex_lock(&file_priv->prime.lock);
> +	guard(mutex)(&file_priv->prime.lock);

[ ... ]

> @@ -328,18 +328,14 @@ int drm_gem_prime_fd_to_handle(struct drm_device *d=
ev,
> =20
>  	/* _handle_create_tail unconditionally unlocks dev->object_name_lock. */
>  	ret =3D drm_gem_handle_create_tail(file_priv, obj, handle);
> -	drm_gem_object_put(obj);
>  	if (ret)
> -		goto out_put;
> +		return ret;
> =20
>  	ret =3D drm_prime_add_buf_handle(&file_priv->prime,
>  			dma_buf, *handle);
> -	mutex_unlock(&file_priv->prime.lock);
>  	if (ret)
>  		goto fail;
> =20
> -	dma_buf_put(dma_buf);
> -
>  	return 0;
> =20
>  fail:
> @@ -347,14 +343,10 @@ int drm_gem_prime_fd_to_handle(struct drm_device *d=
ev,
>  	 * to detach.. which seems ok..
>  	 */
>  	drm_gem_handle_delete(file_priv, *handle);

[Severity: High]
Does calling drm_gem_handle_delete() with file_priv->prime.lock held
cause a self-deadlock?

If drm_prime_add_buf_handle() fails with -ENOMEM, the fail path calls
drm_gem_handle_delete() -> drm_gem_object_release_handle(), which
re-acquires file_priv->prime.lock:

drivers/gpu/drm/drm_gem.c:drm_gem_object_release_handle() {
    ...
	if (obj->funcs->close)
		obj->funcs->close(obj, file_priv);

	scoped_guard(mutex, &file_priv->prime.lock)
		drm_prime_remove_buf_handle(&file_priv->prime, id);
    ...
}

This permanently deadlocks the calling task on prime.lock (blocking
concurrent PRIME operations and file teardown) and also runs
obj->funcs->close() under prime.lock.  Narrowing the lock scope with
scoped_guard() so prime.lock is released before drm_gem_handle_delete()
would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210234218.1990=
0-1-robin.clark@oss.qualcomm.com?part=3D7
