Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEEEC606A323
	for <dri-devel@archiver.kernel.org>; Sat, 28 Nov 2026 17:26:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lrVkKvHM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E36810E0DB;
	Sat, 28 Nov 2026 17:26:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EC6EE10E0DB
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 17:25:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4298A44173;
 Sat, 28 Nov 2026 17:25:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10AA21F00897;
 Sat, 28 Nov 2026 17:25:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1795886758;
 bh=+z3pBEcAGVqqpCx5LZiUakGTf+bLW95MWD1bTdsthcQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=lrVkKvHMyQPxrqVx9C6J9CkCO0zeJ7yFU9qyWosFjFPSGLDGG12q5wjAxK4SAc2AD
 Yn0j2M8tthyJRt5n5a9D/o2PzKrGXN5Og9xiQ6ijtDeb22GQjWck+xFwbp/lUfFHWe
 nI5Eh9gBbSVxT7ZXyOHFv1Ec4Km0FuVibJx8yPePmqbN3exjYllB6G9gJiM2AbEi1y
 UQhk/UAt34iIc5MMev8gmGxoZ0Mc9zwi5dfmVq2dngMep7XKtDgaO/k3/SFmzLorWH
 V4Lrdbr9Dz2N49Rm6a3Evwwa5Y5WYc8i/YKoLZyALLkPVcnW2TvgY2jMm6Y9ID1YpU
 C6DMDkn2DLoTA==
Message-ID: <sashiko-outbox-238876@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/7] drm/vkms: add a programmable 1D LUT colorop
To: "Oarora Etimis" <oaroraetimis@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261128-colorop-v1-4-dd79919f822b@gmail.com>
References: <20261128-colorop-v1-0-dd79919f822b@gmail.com>
 <20261128-colorop-v1-4-dd79919f822b@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 17:25:57 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/vkms: raw 64-bit divisions in
  apply_lut32_to_channel_value() break 32-bit builds
- [Medium] drm/vkms: NULL dereference on init failure in
  vkms_initialize_color_pipeline()
--

commit 780023413d21504e42acdc03ff98ae1aafe4ed37
Author: Oarora Etimis <oaroraetimis@gmail.com>

drm/vkms: add a programmable 1D LUT colorop

This commit adds a 256-entry 1D LUT colorop with linear interpolation to
the VKMS plane color pipeline, implements its lookup in the composer, and
adds KUnit tests for the interpolation.

> diff --git a/drivers/gpu/drm/vkms/vkms_colorop.c b/drivers/gpu/drm/vkms/v=
kms_colorop.c
> index 01b1ed2a59911..584305b0abfdd 100644
> --- a/drivers/gpu/drm/vkms/vkms_colorop.c
> +++ b/drivers/gpu/drm/vkms/vkms_colorop.c
> @@ -119,6 +119,25 @@ static int vkms_initialize_color_pipeline(struct drm=
_plane *plane, struct drm_pr
> =20
>  	drm_colorop_set_next_property(ops[i - 1], ops[i]);
> =20
> +	i++;
> +
> +	/* 6th op: 1D LUT */
> +	ops[i] =3D kzalloc_obj(*ops[i]);
> +	if (!ops[i]) {
> +		drm_err(dev, "KMS: Failed to allocate colorop\n");
> +		ret =3D -ENOMEM;
> +		goto cleanup;
> +	}
> +
> +	ret =3D drm_plane_colorop_curve_1d_lut_init(dev, ops[i], plane, &vkms_c=
olorop_funcs,
> +						  VKMS_LUT1D_SIZE,
> +						  DRM_COLOROP_LUT1D_INTERPOLATION_LINEAR,
> +						  DRM_COLOROP_FLAG_ALLOW_BYPASS);
> +	if (ret)
> +		goto cleanup;

[Severity: Medium]
Can this error jump dereference a NULL pointer in drm_colorop_cleanup()?

If drm_plane_colorop_curve_1d_lut_init() -> drm_plane_colorop_init() fails
in drm_mode_object_add(), it returns before setting ops[i]->dev or linking
ops[i]->head:

drivers/gpu/drm/drm_colorop.c:drm_plane_colorop_init() {
	...
	ret =3D drm_mode_object_add(dev, &colorop->base, DRM_MODE_OBJECT_COLOROP);
	if (ret)
		return ret;

	colorop->base.properties =3D &colorop->properties;
	colorop->dev =3D dev;
	...
	list_add_tail(&colorop->head, &config->colorop_list);
	...
}

The cleanup loop in vkms_initialize_color_pipeline() iterates up to j <=3D i
and calls drm_colorop_cleanup(ops[i]), which runs list_del(&colorop->head)
on zeroed list pointers and dereferences colorop->dev.

> diff --git a/drivers/gpu/drm/vkms/vkms_composer.c b/drivers/gpu/drm/vkms/=
vkms_composer.c
> index 2cd909bc8adcf..e00d1d0b2f2d9 100644
> --- a/drivers/gpu/drm/vkms/vkms_composer.c
> +++ b/drivers/gpu/drm/vkms/vkms_composer.c
[ ... ]
> @@ -198,6 +201,61 @@ VISIBLE_IF_KUNIT u16 apply_lut_to_channel_value(cons=
t struct vkms_color_lut *lut
[ ... ]
> +VISIBLE_IF_KUNIT u16 apply_lut32_to_channel_value(const struct drm_color=
_lut32 *lut,
> +						  u32 lut_size, u16 channel_value,
> +						  enum lut_channel channel)
> +{
> +	u64 position;
> +	u32 index, fraction;
> +	s64 delta, result;
> +	u16 floor_value, ceil_value;
> +
> +	if (!lut_size)
> +		return channel_value;
> +
> +	if (lut_size =3D=3D 1)
> +		return lut32_channel_value(&lut[0], channel);
> +
> +	position =3D (u64)channel_value * (lut_size - 1);
> +	index =3D position / U16_MAX;
> +
> +	if (index >=3D lut_size - 1)
> +		return lut32_channel_value(&lut[lut_size - 1], channel);
> +
> +	fraction =3D position - (u64)index * U16_MAX;
> +
> +	floor_value =3D lut32_channel_value(&lut[index], channel);
> +	ceil_value =3D lut32_channel_value(&lut[index + 1], channel);
> +
> +	delta =3D (s64)ceil_value - (s64)floor_value;
> +	result =3D (s64)floor_value +
> +		 DIV_ROUND_CLOSEST(delta * fraction, (s64)U16_MAX);

[Severity: High]
Do the 64-bit divisions in apply_lut32_to_channel_value() break 32-bit
builds?

position is u64 and delta is s64, so dividing position by U16_MAX with /
and dividing delta * fraction by (s64)U16_MAX with DIV_ROUND_CLOSEST() emit
__udivdi3 and __divdi3 libcalls on 32-bit architectures, failing at link or
modpost time when CONFIG_DRM_VKMS is enabled.  Using helpers from
linux/math64.h such as div_u64_rem() and DIV_S64_ROUND_CLOSEST() avoids raw
64-bit divisions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128-colorop-v1=
-0-dd79919f822b@gmail.com?part=3D4
