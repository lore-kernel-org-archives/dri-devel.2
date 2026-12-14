Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE5C7606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:23:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F8Tlf2QP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3491C10EC7F;
	Mon, 14 Dec 2026 20:23:38 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 08E0010EC7F
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 20:23:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B7F8A4235C;
 Mon, 14 Dec 2026 20:23:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DC9F1F00936;
 Mon, 14 Dec 2026 20:23:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797279811;
 bh=Izpk7BXvb7FXzIvZcnEJbBfoZF2JBVhC7vZtDXdn/vk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=F8Tlf2QPrr0JHPvjb5w5Fu5tGUlxpzFVukgCVa6Dj5nbZGHOUpBSrTurCitUewb4M
 4nUBwEb0qNSq55JibLqcuNsl/R3ix09GSw/Sn8+C5GWIoJed6aHXBjwb1DlXwM+ZyU
 7qEKc7/PKjMnbY8rkKCMbNY7VHYK+NCalSk3dHeANXWJftVLUCs9WpZE+Thb5nt2cO
 9mfVCpF3ljUbSoUlwSA4vNXD0JoTempMKE8Hr8+tw4TUnRGQNpHZ6Q6KXlK7easbqc
 Un/JBKrHd9Gs/EZVPJCAYBXmiYLnuOzxXKvR8riyHWFiko2p7dZ/e5Qo/P/XTvmE+L
 98Zh0HBF7l4iQ==
Message-ID: <sashiko-outbox-269431@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 7/7] drm/prime: drm_gem_prime_fd_to_handle() cleanup
To: "Rob Clark" <robin.clark@oss.qualcomm.com>, dri-devel@lists.freedesktop.org
Cc: media-ci@linuxtv.org
In-Reply-To: <20261214201546.1569466-8-robin.clark@oss.qualcomm.com>
References: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
 <20261214201546.1569466-8-robin.clark@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 20:23:31 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/prime: avoid __free() =3D NULL init in
  dmabuf_to_handle_locked()
--

commit fbde0ee437456a87c95ba28892d2e2ab00efb110
Author: Rob Clark <robin.clark@oss.qualcomm.com>

drm/prime: drm_gem_prime_fd_to_handle() cleanup

This commit reworks drm_gem_prime_fd_to_handle() to use scope-based cleanup
helpers and splits out the import and handle-creation path into a
dmabuf_to_handle_locked() helper.

> diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
> index aee587c78ce21..2ef041129337a 100644
> --- a/drivers/gpu/drm/drm_prime.c
> +++ b/drivers/gpu/drm/drm_prime.c
> @@ -275,6 +275,34 @@ void drm_gem_dmabuf_release(struct dma_buf *dma_buf)
>  }
>  EXPORT_SYMBOL(drm_gem_dmabuf_release);
> =20
> +static int dmabuf_to_handle_locked(struct drm_device *dev, struct drm_fi=
le *file_priv,
> +				   struct dma_buf *dma_buf, uint32_t *handle)
> +{
> +	struct drm_gem_object *obj __free(drm_gem_put) =3D NULL;
> +
> +	WARN_ON(!mutex_is_locked(&file_priv->prime.lock));
> +
> +	mutex_lock(&dev->object_name_lock);
> +	if (dev->driver->gem_prime_import)
> +		obj =3D dev->driver->gem_prime_import(dev, dma_buf);
> +	else
> +		obj =3D drm_gem_prime_import(dev, dma_buf);

[Severity: Low]
Can obj be defined and initialized in a single statement after acquiring
dev->object_name_lock instead of declaring it as __free(drm_gem_put) =3D NU=
LL
at the top of dmabuf_to_handle_locked()?

include/linux/cleanup.h recommends defining and assigning __free() variables
in one statement at acquisition to avoid subtle unwind-ordering bugs if
guards or other cleanup helpers are added later.

Selecting between dev->driver->gem_prime_import and drm_gem_prime_import in
a single declaration would keep the same lifetime and match dma_buf in
drm_gem_prime_fd_to_handle().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214201546.1569=
466-1-robin.clark@oss.qualcomm.com?part=3D7
