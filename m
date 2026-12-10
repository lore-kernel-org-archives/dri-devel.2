Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4270C606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 23:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cgvseHAg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A56B610E360;
	Thu, 10 Dec 2026 23:50:35 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1BEC9113056
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:50:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 18D5E60215;
 Thu, 10 Dec 2026 23:50:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B15E11F0092B;
 Thu, 10 Dec 2026 23:50:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796946628;
 bh=DFjJ8Y6Wy2i7DbVLgwvjvvoU8vME6MHHh8EDd+yMxsg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=cgvseHAgFZrtQXRCqKuU+67Af7D8jsU7uJ8o3cTHLaW+wgOH2qWF8pFp6ycYPmeZd
 a0e8ALllCjBi7sjFV+512HI239+psiJ2Xff+q8EOgdetUYaAXHFs3SKfbOimrpq9vG
 DNwbMFB7vPxVp2NtHic5s5DKaQpbpi1+2TuX7VjXOznOdOJtcBA9I+3RLuHN/DnTRd
 ZN4t9ZyBrtObeLGoO+BXjrado4aRuWmOT1qbToyWc6C+j4XJzPPSAxB3DGXBrZfUvj
 jYofBMCATcu0/EQ6DRbo8ilnCC9CVLB7UY9oTWFPQVZYD46GE1RWfKvCiPt8RV2NU8
 BgoGeMX8FW3zA==
Message-ID: <sashiko-outbox-262212@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/7] drm/gem: Use cleanup helpers
To: "Rob Clark" <robin.clark@oss.qualcomm.com>, dri-devel@lists.freedesktop.org
In-Reply-To: <20261210234218.19900-4-robin.clark@oss.qualcomm.com>
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
 <20261210234218.19900-4-robin.clark@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 23:50:28 +0000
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
- [Low] drm/gem: top-of-function NULL declarations for __free()
  variables
--

commit 44354a52ec4049288d19b8bda305792cf120d78b
Author: Rob Clark <robin.clark@oss.qualcomm.com>

drm/gem: Use cleanup helpers

This commit converts several core GEM functions in drivers/gpu/drm/drm_gem.c
to use scope-based cleanup helpers (__free(), guard(), and scoped_guard()).

> diff --git a/drivers/gpu/drm/drm_gem.c b/drivers/gpu/drm/drm_gem.c
> index 3ce38df7b8b85..892cfc5eae0cd 100644
> --- a/drivers/gpu/drm/drm_gem.c
> +++ b/drivers/gpu/drm/drm_gem.c

[ ... ]

> @@ -439,7 +433,7 @@ EXPORT_SYMBOL(drm_gem_handle_delete);
>  int drm_gem_dumb_map_offset(struct drm_file *file, struct drm_device *de=
v,
>  			    u32 handle, u64 *offset)
>  {
> -	struct drm_gem_object *obj;
> +	struct drm_gem_object *obj __free(drm_gem_put) =3D NULL;
>  	int ret;
> =20
>  	obj =3D drm_gem_object_lookup(file, handle);

[Severity: Low]
Could obj be defined and initialized directly at the drm_gem_object_lookup()
call instead of being declared as NULL at the top of the function?

Per include/linux/cleanup.h, declaring __free() variables as NULL at the top
of a function is discouraged because it can hide cleanup order dependencies.
The same applies to drm_gem_objects_lookup(), drm_gem_dma_resv_wait(),
drm_gem_flink_ioctl(), drm_gem_get_unmapped_area(), and drm_gem_mmap().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210234218.1990=
0-1-robin.clark@oss.qualcomm.com?part=3D3
