Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C11606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:17:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jxEy+LKr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 248E110EBDB;
	Wed, 16 Dec 2026 16:16:56 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 277E110EDB8
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:16:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D4A0D436F4;
 Wed, 16 Dec 2026 16:16:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 846A81F00936;
 Wed, 16 Dec 2026 16:16:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797437809;
 bh=wCESQ7afh/JRnsGo34+/IOgCrmhsbKwmnAHFqRNnRIU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=jxEy+LKrGD4iZPy7caT5yi27eiVOa/tTh1XUskyuD3OnXv473OVZ8n+pCkqn/4Y71
 iTPVuJRQajTK/xWhGzdZIEQ4zR8CGDO9H0mtiKqwr40JRMksh45+uwDHxbAfkXTb7B
 WLWVugDMTLlwRagEDxFS76peWZWz4+XAkfHuv96Op0PP8sCn02+1esNraDnEd+UqJS
 0GsGLIm2IHCB39e5i5+/NkQ05Ti8dtRsrfugCfD9xB7lsZX0lT+wlEDqp7jApBoGGR
 3FKQTSFo+CBj9JKaRgMHxOvKkZDqKUF2SyshBCvzCr/qEzvThCTjyOGGBggQoXa0ER
 L6cPl3tAEEpIQ==
Message-ID: <sashiko-outbox-273443@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/8] drm/damage: Add framebuffer damage iterator
To: "Thomas Zimmermann" <tzimmermann@suse.de>
Cc: dri-devel@lists.freedesktop.org, virtualization@lists.linux.dev, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261216160334.63561-4-tzimmermann@suse.de>
References: <20261216160334.63561-1-tzimmermann@suse.de>
 <20261216160334.63561-4-tzimmermann@suse.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:16:49 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm: userspace cannot pass empty damage for zero-upload
  panning
- [Low] drm: drm_atomic_helper_fb_damage_iter_init() ignores
  ignore_damage_clips
- [Low] drm/tests: zero-area clip in outside-fb damage KUnit tests
--

commit 146010ec898862f0e39d205f3b38bd3876ccdf3b
Author: Thomas Zimmermann <tzimmermann@suse.de>

drm/damage: Add framebuffer damage iterator

This commit adds struct drm_atomic_helper_fb_damage_iter and its helper
functions to iterate over framebuffer damage without considering plane
state, reimplements drm_atomic_helper_damage_iter on top of it, and adds
KUnit tests for the new iterator.

> diff --git a/drivers/gpu/drm/drm_damage_helper.c b/drivers/gpu/drm/drm_da=
mage_helper.c
> index 557a4bcd7c31a..ded73dbd49ab1 100644
> --- a/drivers/gpu/drm/drm_damage_helper.c
> +++ b/drivers/gpu/drm/drm_damage_helper.c

[ ... ]

> +void drm_atomic_helper_fb_damage_iter_init(struct drm_atomic_helper_fb_d=
amage_iter *iter,
> +					   const struct drm_plane_state *plane_state)
> +{
> +	memset(iter, 0, sizeof(*iter));
> +
> +	if (!plane_state || !plane_state->fb)
> +		return;
> +
> +	iter->fb =3D plane_state->fb;
> +
> +	iter->clips =3D (struct drm_rect *)drm_plane_get_damage_clips(plane_sta=
te);
> +	iter->num_clips =3D drm_plane_get_damage_clips_count(plane_state);
> +
> +	if (!iter->clips)
> +		iter->full_update =3D true;
> +}

[Severity: Medium]
How can userspace pass empty damage to skip uploads during panning?

The commit message says compatible userspace should set empty damage when
framebuffer data did not change.  Omitting FB_DAMAGE_CLIPS or passing blob
ID 0 leaves fb_damage_clips NULL (reset on every commit in
__drm_atomic_helper_plane_duplicate_state()), which sets full_update here.

Creating a zero-length blob also fails with -EINVAL in
drm_property_create_blob(), and passing a zero-area drm_mode_rect fails
with -EINVAL in drm_atomic_plane_check().  Every panning commit therefore
either triggers a full framebuffer upload or fails with -EINVAL.

[ ... ]

> @@ -247,11 +345,10 @@ drm_atomic_helper_damage_iter_init(struct drm_atomi=
c_helper_damage_iter *iter,
>  	iter->plane_src.x2 =3D (src.x2 >> 16) + !!(src.x2 & 0xFFFF);
>  	iter->plane_src.y2 =3D (src.y2 >> 16) + !!(src.y2 & 0xFFFF);
> =20
> -	if (!iter->clips || state->ignore_damage_clips ||
> -	    !drm_rect_equals(&state->src, &old_state->src)) {
> -		iter->clips =3D NULL;
> -		iter->num_clips =3D 0;
> -		iter->full_update =3D true;
> +	if (state->ignore_damage_clips || !drm_rect_equals(&state->src, &old_st=
ate->src)) {
> +		iter->iter.clips =3D NULL;
> +		iter->iter.num_clips =3D 0;
> +		iter->iter.full_update =3D true;
>  	}
>  }

[Severity: Low]
Should plane_state->ignore_damage_clips be handled in
drm_atomic_helper_fb_damage_iter_init() instead of only here?

Callers of drm_atomic_helper_fb_damage_iter_init() or
drm_atomic_helper_fb_damage_merged() currently ignore ignore_damage_clips
and get partial clips instead of a full framebuffer update.  Checking it in
drm_atomic_helper_fb_damage_iter_init() keeps both helpers consistent.

[ ... ]

> diff --git a/drivers/gpu/drm/tests/drm_damage_helper_test.c b/drivers/gpu=
/drm/tests/drm_damage_helper_test.c
> index 0df2e1a54b0df..1da26d401d5ae 100644
> --- a/drivers/gpu/drm/tests/drm_damage_helper_test.c
> +++ b/drivers/gpu/drm/tests/drm_damage_helper_test.c

[ ... ]

> +static void drm_test_fb_damage_iter_single_damage_outside_fb(struct kuni=
t *test)
> +{
> +	struct drm_damage_mock *mock =3D test->priv;
> +	struct drm_atomic_helper_fb_damage_iter iter;
> +	struct drm_property_blob damage_blob;
> +	struct drm_mode_rect damage;
> +	struct drm_rect clip;
> +	u32 num_hits =3D 0;
> +
> +	/* Damage clip outside framebuffer geometry */
> +	set_damage_clip(&damage,
> +			mock->fb.width, mock->fb.height,
> +			mock->fb.width, mock->fb.height);

[Severity: Low]
Does this clip actually test rejecting damage outside the framebuffer?

Because x1 =3D=3D x2 and y1 =3D=3D y2, the rectangle has zero area and fails
drm_rect_visible() on its own, so the test passes even if
drm_atomic_helper_fb_damage_iter_next() does not clip against the
framebuffer dimensions.

The same zero-area clip is used in
drm_test_fb_damage_iter_damage_one_outside() below.  Passing a non-empty
rectangle outside the framebuffer (such as mock->fb.width + 20 and
mock->fb.height + 20) would test bounds clipping properly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216160334.6356=
1-1-tzimmermann@suse.de?part=3D3
