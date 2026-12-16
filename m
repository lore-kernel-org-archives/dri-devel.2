Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C379606A324
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 22:17:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZXKbF9/D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 90DD710EF5B;
	Wed, 16 Dec 2026 22:17:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E12FF10EF55
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 22:17:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 78258401A5;
 Wed, 16 Dec 2026 22:17:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CD6B1F01562;
 Wed, 16 Dec 2026 22:17:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797459423;
 bh=oy5xvhjdbmVsaVYQRUImUG/XGt4T12CEIhpaxHcdreo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZXKbF9/DhNqVDyYaQ+RXTGxlh2vgusEr4qsfaPkaDb0NurLbsipoRPVhqsf8MLbcY
 Rpjw1q8+te6UnMvf1ofMyepuBDhI9SmfyGnoSENFN6n1fqo1EiFtxGmN4qwKR1pszY
 SrEMg0tBsckTJ3d58lJk9ANtP48Zuk07N+0l5Q288oPMOMyJDILcFIOk9Tptt2F3hI
 J4G5R8pG2iuDv++gc91E4wXDvn6C+Jc5gcIpfEjLSCtAjBY6O6RKaeGBIlyxehqaoO
 5dL7tzWjwo3kcfHeUV+a/m5myqnMahdn3lYgy2tX9KvUgrgwzYJgETgR44rQi4nFH+
 7lsPycJasJvYA==
Message-ID: <sashiko-outbox-274107@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 7/7] drm/prime: drm_gem_prime_fd_to_handle() cleanup
To: "Rob Clark" <robin.clark@oss.qualcomm.com>, dri-devel@lists.freedesktop.org
Cc: media-ci@linuxtv.org
In-Reply-To: <20261216220702.836602-8-robin.clark@oss.qualcomm.com>
References: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
 <20261216220702.836602-8-robin.clark@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 22:17:02 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/prime: commit message contradicts diff in
  drm_gem_prime_fd_to_handle()
- [Low] drm/prime: avoid __free() =3D NULL init in
  drm_gem_prime_fd_to_handle()
--

commit 1514c3e21703eda64f25f2609b6262e262a4d452
Author: Rob Clark <robin.clark@oss.qualcomm.com>

drm/prime: drm_gem_prime_fd_to_handle() cleanup

This commit converts drm_gem_prime_fd_to_handle() to use __free() and
scoped_guard() cleanup helpers instead of goto-based error handling.

> Re-work drm_gem_prime_fd_to_handle() to utilize cleanup helpers.  Part
> of the function is split out into a helper called under scoped_guard of
> the prime.lock to keep things tidy.

[Severity: Low]
Does the commit message still match the diff?  No helper function is
split out here; the lookup, import, handle creation, and prime
registration all stay inline inside the scoped_guard() block in
drm_gem_prime_fd_to_handle().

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
Could obj be defined and initialized in a single statement (for example
using a ternary expression) instead of initializing it to NULL first?
Cleanup API conventions avoid splitting __free() declaration and
initialization to prevent subtle destructor ordering bugs if additional
guards or cleanup variables are added later.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216220702.8366=
02-1-robin.clark@oss.qualcomm.com?part=3D7
