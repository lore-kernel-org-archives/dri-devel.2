Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA02606A32C
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:09:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U0eYwvRK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04AF210E20F;
	Thu, 17 Dec 2026 18:09:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8F00610E20F
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:09:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B9E1261C72;
 Thu, 17 Dec 2026 18:09:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5827C1F000D9;
 Thu, 17 Dec 2026 18:09:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797530968;
 bh=+S4fDidoqn8tCBTTPl8HbIzEm6QdofyL51Y4HcygQRE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=U0eYwvRKzOhH+N+NuLP+q0hh+m56tGqeh2q5bu+guRVc3ErX17KU5r5nMqC/s70AZ
 S+yEnGtxwBVJpHKgSnNmRHE6I14yVx4QHPbkvIVZB7w8NhIwCuF1EStoYhDB/bdA7f
 quBnQjax90Cz/FqTqT9SDksZArxkWxhpP0jjkdzSOewzzbZm8IpM0MeCxo+jY4JmKR
 Tah2sg1+yiAiDSDc05yRkB4iW50NC5XdldpiAUYayLQsc3eL2vec17as/IwQisI0Ri
 tMi7lyTQNCehXG0cgf667gSL+IqxkiYhf+owIMAURPzH2RtbIq9GocCS6wJjqUWMQA
 NlvBffDQmqPtg==
Message-ID: <sashiko-outbox-275874@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 7/7] drm/prime: drm_gem_prime_fd_to_handle() cleanup
To: "Rob Clark" <robin.clark@oss.qualcomm.com>, dri-devel@lists.freedesktop.org
Cc: media-ci@linuxtv.org
In-Reply-To: <20261217175957.31567-8-robin.clark@oss.qualcomm.com>
References: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
 <20261217175957.31567-8-robin.clark@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 18:09:27 +0000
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
  drm_gem_prime_fd_to_handle()
--

commit 7881558d210f80bdddb7294fc82e19bd9c61f33a
Author: Rob Clark <robin.clark@oss.qualcomm.com>

drm/prime: drm_gem_prime_fd_to_handle() cleanup

This commit reworks drm_gem_prime_fd_to_handle() to use scoped_guard()
and __free() cleanup helpers for mutex unlocking and reference
counting.

> diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
> index 260ab3accc54d..fdb846247effb 100644
> --- a/drivers/gpu/drm/drm_prime.c
> +++ b/drivers/gpu/drm/drm_prime.c
> @@ -293,68 +293,53 @@ int drm_gem_prime_fd_to_handle(struct drm_device *d=
ev,
>  			       struct drm_file *file_priv, int prime_fd,
>  			       uint32_t *handle)
>  {

[ ... ]

> +		struct drm_gem_object *obj __free(drm_gem_put) =3D NULL;
> +		if (dev->driver->gem_prime_import)
> +			obj =3D dev->driver->gem_prime_import(dev, dma_buf);
> +		else
> +			obj =3D drm_gem_prime_import(dev, dma_buf);

[Severity: Low]
Can obj be defined and initialized in a single statement instead of
initializing it to NULL first?

include/linux/cleanup.h recommends avoiding the "__free(...) =3D NULL"
pattern to prevent cleanup ordering bugs if more guards are added later.
Since both branches run at the same scope, a ternary expression can
initialize obj directly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217175957.3156=
7-1-robin.clark@oss.qualcomm.com?part=3D7
