Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 116C0606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 15:13:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SWD/s/Qx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6C48D10FFFA;
	Tue, 15 Dec 2026 15:13:07 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 66FFD10FFF9;
 Tue, 15 Dec 2026 15:13:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C8E6160CEA;
 Tue, 15 Dec 2026 15:13:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A21B1F00936;
 Tue, 15 Dec 2026 15:13:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797347580;
 bh=zP8ncz4KwWu4XXe807TB0KqZuuFOlII2mHLTOHnPd8k=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=SWD/s/QxvsPn15Kcyg8vyyRV4Dd5qnoP1zX5lsq0yz+dtXJoZCRcL93fOlPXEVIVY
 lCxjDPpPR3AF3bpqqvGIa2kWxBnI5Moq6TUewZAaoJtWh4j1Xj8fLcRgFdupN69rAT
 8WAHHeo1PfGxrXwG8rXW0WkRJNqwrOPfvzhaCaZXjZ6KgHih/+eVZU3+lHWikTsTsf
 3HUkJXxRK6yGJ3mTlnhrzqc5j2LWfBqFI7LB3K5XQlWpeO4O+LoAVFBxVMTPr/TaI0
 sbOySb4MoEyrKtp4Jws+1ymefSKaBFc8csq/8lD4O6DGFf2+pmxhSYchrqPyalh5A9
 1OlK9udCrTuvw==
Message-ID: <sashiko-outbox-270917@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 07/11] drm/colorop: Add a ranged MULTIPLIER init
To: "Chaitanya Kumar Borah" <chaitanya.kumar.borah@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261215143558.3437547-8-chaitanya.kumar.borah@intel.com>
References: <20261215143558.3437547-1-chaitanya.kumar.borah@intel.com>
 <20261215143558.3437547-8-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 15:12:59 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/colorop: unsigned range bounds mismatch S31.32 MULTIPLIER
  encoding
- [Medium] drm/colorop: missing rollback on error in
  drm_plane_colorop_mult_range_init()
--

commit ae97c4667f8f26638374f4480c1f1f532d137e7e
Author: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

drm/colorop: Add a ranged MULTIPLIER init

This commit adds drm_plane_colorop_mult_range_init() to let drivers restrict
the MULTIPLIER property range, rewrites drm_plane_colorop_mult_init() as a
wrapper over the full u64 range, and initializes colorop_state->multiplier
from the property default.

> diff --git a/drivers/gpu/drm/drm_colorop.c b/drivers/gpu/drm/drm_colorop.c
> index c0389465bc848..3b9be2852b06d 100644
> --- a/drivers/gpu/drm/drm_colorop.c
> +++ b/drivers/gpu/drm/drm_colorop.c
> @@ -406,37 +406,62 @@ int drm_plane_colorop_ctm_3x3_init(struct drm_devic=
e *dev, struct drm_colorop *c
>  EXPORT_SYMBOL(drm_plane_colorop_ctm_3x3_init);
> =20
>  /**
> - * drm_plane_colorop_mult_init - Initialize a DRM_COLOROP_MULTIPLIER
> + * drm_plane_colorop_mult_range_init - Initialize a DRM_COLOROP_MULTIPLI=
ER
> + * with a restricted range
>   *
>   * @dev: DRM device
>   * @colorop: The drm_colorop object to initialize
>   * @plane: The associated drm_plane
>   * @funcs: control functions for the new colorop
> + * @min: minimum value of the MULTIPLIER property, in S31.32
> + * @max: maximum value of the MULTIPLIER property, in S31.32
>   * @flags: bitmask of misc, see DRM_COLOROP_FLAG_* defines.
>   * @return zero on success, -E value on failure
>   */
> -int drm_plane_colorop_mult_init(struct drm_device *dev, struct drm_color=
op *colorop,
> -				struct drm_plane *plane, const struct drm_colorop_funcs *funcs,
> -				uint32_t flags)
> +int drm_plane_colorop_mult_range_init(struct drm_device *dev, struct drm=
_colorop *colorop,
> +				      struct drm_plane *plane,
> +				      const struct drm_colorop_funcs *funcs,
> +				      u64 min, u64 max, uint32_t flags)
>  {
>  	struct drm_property *prop;
>  	int ret;
> =20
> +	if (min > max)
> +		return -EINVAL;
> +
>  	ret =3D drm_plane_colorop_init(dev, colorop, plane, funcs, DRM_COLOROP_=
MULTIPLIER, flags);
>  	if (ret)
>  		return ret;
> =20
> -	prop =3D drm_property_create_range(dev, DRM_MODE_PROP_ATOMIC, "MULTIPLI=
ER", 0, U64_MAX);
> +	prop =3D drm_property_create_range(dev, DRM_MODE_PROP_ATOMIC, "MULTIPLI=
ER", min, max);
>  	if (!prop)
>  		return -ENOMEM;

[Severity: Medium]
Can callers safely clean up colorop when drm_plane_colorop_mult_range_init()
fails?

The min > max check returns -EINVAL before drm_plane_colorop_init() sets
colorop->dev or links colorop->head, whereas a failed
drm_property_create_range() returns -ENOMEM after colorop has already been
registered in mode_config.object_idr and added to mode_config.colorop_list.

Callers that invoke drm_colorop_cleanup() on error, such as
intel_color_pipeline_plane_add_colorop(), hit a NULL pointer dereference on
colorop->dev on the -EINVAL path, while callers that simply free colorop
leave a dangling entry in colorop_list and object_idr on -ENOMEM.

Should drm_plane_colorop_mult_range_init() and drm_plane_colorop_init()
unwind the registration and list linkage on failure so every error return
leaves colorop unregistered?

[ ... ]

> +int drm_plane_colorop_mult_init(struct drm_device *dev, struct drm_color=
op *colorop,
> +				struct drm_plane *plane, const struct drm_colorop_funcs *funcs,
> +				uint32_t flags)
> +{
> +	return drm_plane_colorop_mult_range_init(dev, colorop, plane, funcs, 0,=
 U64_MAX, flags);
> +}
>  EXPORT_SYMBOL(drm_plane_colorop_mult_init);

[Severity: High]
Does an unsigned DRM_MODE_PROP_RANGE match the S31.32 sign-magnitude
encoding of MULTIPLIER?

MULTIPLIER uses bit 63 as a sign bit and bits 62:0 as magnitude (as decoded
by amdgpu_dm_fixpt_from_s3132()), but drm_plane_colorop_mult_range_init()
compares min and max as unsigned u64 and drm_property_change_valid_get()
enforces raw unsigned bounds.

Because drm_plane_colorop_mult_init() passes 0 (+0.0) and U64_MAX
(-(2^31 - 2^-32) in S31.32), userspace following the updated drm_mode.h
contract on existing drivers like amdgpu will decode min > max and reject
valid multipliers such as 1.0.

In addition, signed S31.32 intervals such as [-1.0, +1.0] fail min > max
with -EINVAL, and passing a non-negative min with a negative max (bit 63
set) slips past the check and allows all values up to +2^31 as well as
negative values up to max.

If restricted ranges are only meant to cover non-negative S31.32 values with
(0, U64_MAX) as an unrestricted sentinel, should
drm_plane_colorop_mult_range_init() reject bounds with bit 63 set (handling
the unrestricted range separately) and document that contract in drm_mode.h?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215143558.3437=
547-1-chaitanya.kumar.borah@intel.com?part=3D7
