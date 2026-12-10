Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF61606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 23:54:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QN4R8ISj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6F2EC113059;
	Thu, 10 Dec 2026 23:54:03 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF121113059
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:53:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7264561218;
 Thu, 10 Dec 2026 23:53:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 156481F00936;
 Thu, 10 Dec 2026 23:53:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796946837;
 bh=sjJzaX64bNW0U6kz+xGoEjdHoSD2cVzs4kaEEwkjT9Q=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=QN4R8ISjRorNGSp0kXJQHsNrsmVRFjkbcreWqILurt21mWzmbuBYvAdAXvaEanbGd
 gLOqk1uFJyFi/NAKI/RqqENhjBs4BZJmdXa94EpTLp/WOuFAT/p17FliMTgQW25IgK
 7H52OO/nYLmWnG3JusThnPwIRXKFZSspdzcygF8bBP06qTWhZEkPPwG6dyjSA48/LX
 G1T2rxfiap/WNvkQoIVOD6gr+p6+wbwBj5CrRvXMXWGlduaNP5/D9cqTDSlOUQ+Cg5
 6b83s7voUQNHr84ufCG2mifKmFZGxqSOnIbb0StK9E/V3oyPiV09TJFf93SvFcCYYf
 w/wAeQNoGbiRw==
Message-ID: <sashiko-outbox-262218@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/7] drm/prime: drm_gem_prime_mmap() cleanup
To: "Rob Clark" <robin.clark@oss.qualcomm.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261210234218.19900-6-robin.clark@oss.qualcomm.com>
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
 <20261210234218.19900-6-robin.clark@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 23:53:56 +0000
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
- [Low] drm/prime: __free(kfree) declared as NULL at top of
  drm_gem_prime_mmap()
--

commit 9d1fdd1302062134dafce99751a9e5a175b2784e
Author: Rob Clark <robin.clark@oss.qualcomm.com>

drm/prime: drm_gem_prime_mmap() cleanup

This commit converts priv and fil in drm_gem_prime_mmap() to use
__free(kfree) and removes the out label.

> diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
> index fe3436d1235db..63bd62be3fa17 100644
> --- a/drivers/gpu/drm/drm_prime.c
> +++ b/drivers/gpu/drm/drm_prime.c
> @@ -760,8 +760,8 @@ EXPORT_SYMBOL(drm_gem_dmabuf_vunmap);
>   */
>  int drm_gem_prime_mmap(struct drm_gem_object *obj, struct vm_area_struct=
 *vma)
>  {
> -	struct drm_file *priv;
> -	struct file *fil;
> +	struct drm_file *priv __free(kfree) =3D NULL;
> +	struct file *fil __free(kfree) =3D NULL;
>  	int ret;
> =20
>  	/* Add the fake offset */
> @@ -782,10 +782,8 @@ int drm_gem_prime_mmap(struct drm_gem_object *obj, s=
truct vm_area_struct *vma)
> =20
>  	priv =3D kzalloc_obj(*priv);
>  	fil =3D kzalloc_obj(*fil);

[Severity: Low]
Can priv and fil be defined and initialized directly at the kzalloc_obj()
calls instead of being declared as NULL at the top of drm_gem_prime_mmap()?

As documented in include/linux/cleanup.h, defining __free() variables in
one statement at their point of allocation keeps their scope tight (here,
after the early-returning obj->funcs->mmap path) and avoids unwind-ordering
hazards if other scope-based cleanups are added later.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210234218.1990=
0-1-robin.clark@oss.qualcomm.com?part=3D5
