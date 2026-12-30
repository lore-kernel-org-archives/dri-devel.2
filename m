Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1182D606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 21:51:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HaiDkw42
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 755E010E4E5;
	Wed, 30 Dec 2026 21:50:57 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CDFD610E4E5
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 21:50:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 53A42609CC
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 21:50:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE1FE1F000DA;
 Wed, 30 Dec 2026 21:50:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798667446;
 bh=dcb2fRsj0JHaMAcNT7DDgJnsoqXQ1AZdo1Wl9zXaNvY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=HaiDkw42e/QzUFr5q/hC1lMf8efNxWdO7DfR4j3t3JWULfXFsOd9WoiM3+DMhWrKT
 KeiLEKu8Y0TZDjJDU7ldOckIedQUWrUwUxXYyrun2fqteMhIogbNfnV+Xe4+zfGanb
 vFpvpJqStw4eY/Yj5KXEhL7j6eWA72jlVooj3sCHGqeJHHwhNyIPFtoYaoILUvKImc
 D4hd5kq8He7u+bizNGK29x9j/Rhu6jcFC/PHltBoZlBgIlOajVpNdTeiUanboUnnKO
 y/SBipNnX6SssYQ4ggxbc17fmQidjpJyZ2qVaE90LhDauZwQQX7STLF6VRjqWlPrfQ
 X6SPnL0Q34upw==
Message-ID: <sashiko-outbox-293347@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 18/20] accel: ethosu: Support IFM upscaling
To: =?utf-8?b?Um9iIEhlcnJpbmcgKEFybSk=?= <robh@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261230-ethosu-fixes-v6-18-3251e7b58fc2@kernel.org>
References: <20261230-ethosu-fixes-v6-0-3251e7b58fc2@kernel.org>
 <20261230-ethosu-fixes-v6-18-3251e7b58fc2@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 21:50:45 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] accel: ethosu: NPU_SET_IFM_UPSCALE state persists across jobs
- [High] accel: ethosu: incomplete kernel stride mask in
  feat_matrix_validate()
- [Medium] accel: ethosu: reserved U85 NPU_OP_POOL mode 3 allowed with
  IFM upscaling
- [Low] accel: ethosu: undisclosed resize OFM checks leave dead guard
- [Low] accel: ethosu: dead ifm_upscale_coord() calls in
  calc_sizes_elemwise()
--

commit bfa0580849056742d181843cff078047e4d2f0bb
Author: Rob Herring (Arm) <robh@kernel.org>

accel: ethosu: Support IFM upscaling

This patch adds command-stream validation for NPU_SET_IFM_UPSCALE, halves
IFM bounds for 2x upscaling modes, and rejects unsupported upscaling
combinations across resize, elementwise, pooling, and feature-matrix setup.

> diff --git a/drivers/accel/ethosu/ethosu_gem.c b/drivers/accel/ethosu/eth=
osu_gem.c
> index 720517aade32a..a09480214b7ba 100644
> --- a/drivers/accel/ethosu/ethosu_gem.c
> +++ b/drivers/accel/ethosu/ethosu_gem.c

[ ... ]

> @@ -401,6 +402,11 @@ static int feat_matrix_validate(struct ethosu_device=
 *edev,
>  		if (!cmd_state_reg_is_set(st, NPU_SET_IFM_REGION) ||
>  		    !cmd_state_reg_is_set(st, NPU_SET_IFM_PRECISION))
>  			return -EINVAL;
> +		if (st->ifm_upscale &&
> +		    (!cmd_state_reg_is_set(st, NPU_SET_KERNEL_STRIDE) ||
> +		     feat_matrix_chained(edev, fm) ||
> +		     (st->ifm.stride_kernel & (BIT(0) | BIT(1) | BIT(6) | BIT(9)))))
> +			return -EINVAL;
>  		if (feat_matrix_chained(edev, fm))
>  			return 0;
>  		if (!cmd_state_reg_is_set(st, NPU_SET_IFM_WIDTH0_M1) ||

[Severity: High]
Does this bitmask miss the upper stride MSB and reserved bits in
NPU_SET_KERNEL_STRIDE?

NPU_SET_KERNEL_STRIDE encodes stride_x_msb in bits 8:6, stride_y_msb in
bits 11:9, and reserves bits 15:12.  Because case NPU_SET_KERNEL_STRIDE
stores the raw 16-bit parameter without validation and calc_sizes() only
decodes bits 0, 1, 6, and 9, a command stream with bits 7-8, 10-11, or
12-15 set passes the unit-stride check and is bounds-checked with stride 1
while the hardware receives non-unit or reserved stride bits.

> @@ -744,6 +750,11 @@ static int calc_sizes_resize(struct drm_device *ddev,
>  	u64 len;
>  	int ret;
> =20
> +	if (st->ifm_upscale !=3D NPU_IFM_UPSCALE_NONE ||
> +	    feat_matrix_chained(edev, &st->ofm) ||
> +	    FIELD_GET(NPU_OFM_TRANSPOSE_MASK, st->ofm.precision))
> +		return -EINVAL;
> +
>  	if (!cmd_state_reg_is_set(st, NPU_SET_OFM_DEPTH_M1) ||
>  	    !cmd_state_reg_is_set(st, NPU_SET_KERNEL_WIDTH_M1) ||
>  	    !cmd_state_reg_is_set(st, NPU_SET_KERNEL_HEIGHT_M1) ||

[Severity: Low]
Are the chained-OFM and transposed-OFM rejections in calc_sizes_resize()
meant to be part of this IFM upscaling patch?

They apply even when st->ifm_upscale is NPU_IFM_UPSCALE_NONE and are not
mentioned in the commit message.  Rejecting feat_matrix_chained(edev,
&st->ofm) here also leaves the existing if (!feat_matrix_chained(edev,
&st->ofm)) guard later in calc_sizes_resize() as dead code.

[ ... ]

> @@ -980,6 +1006,8 @@ static int calc_sizes_elemwise(struct drm_device *dd=
ev,
>  		height =3D st->ifm.broadcast & 0x1 ? 0 : st->ofm.height[2];
>  		width =3D st->ifm.broadcast & 0x2 ? 0 : st->ofm.width;
>  		depth =3D st->ifm.broadcast & 0x4 ? 0 : st->ofm.depth;
> +		height =3D ifm_upscale_coord(height, st->ifm_upscale);
> +		width =3D ifm_upscale_coord(width, st->ifm_upscale);
> =20
>  		ret =3D feat_matrix_size(edev, info, st, &st->ifm, FEAT_MATRIX_IFM,
>  				       width, height, depth, false, &len);

[Severity: Low]
Are these ifm_upscale_coord() calls in calc_sizes_elemwise() dead code?

The sole caller, case NPU_OP_ELEMENTWISE, now returns -EINVAL whenever
st.ifm_upscale !=3D NPU_IFM_UPSCALE_NONE, so st->ifm_upscale is always
NPU_IFM_UPSCALE_NONE here and both calls are no-ops.

> @@ -1110,6 +1138,19 @@ static int ethosu_gem_cmdstream_copy_and_validate(=
struct drm_device *ddev,
>  		case NPU_OP_POOL:
>  			if (param > (ethosu_is_u65(edev) ? 2 : 7))
>  				return -EINVAL;
> +			if (st.ifm_upscale) {
> +				switch (param) {
> +				case 0: /* max */
> +				case 5: /* min */
> +					if (st.ifm_upscale =3D=3D NPU_IFM_UPSCALE_ZEROS)
> +						return -EINVAL;
> +					break;
> +				case 2: /* reduce_sum */
> +				case 6: /* argmax_x */
> +				case 7: /* argmax_y */
> +					return -EINVAL;
> +				}
> +			}
>  			use_ifm =3D param !=3D 0x4;  // pooling mode
>  			if (!cmd_state_reg_is_set(&st, NPU_SET_OFM_PRECISION))
>  				return -EINVAL;

[Severity: Medium]
Can reserved Ethos-U85 pooling mode 3 bypass the IFM upscaling checks?

The range check above accepts param <=3D 7 on Ethos-U85, and the switch has
no case 3 or default rejection.  A command stream with param =3D=3D 3 and I=
FM
upscaling enabled therefore reaches calc_sizes() and applies
ifm_upscale_coord() halving to an undefined pooling mode.

[ ... ]

> @@ -1216,6 +1260,11 @@ static int ethosu_gem_cmdstream_copy_and_validate(=
struct drm_device *ddev,
>  				return -EINVAL;
>  			st.ifm.precision =3D param;
>  			break;
> +		case NPU_SET_IFM_UPSCALE:
> +			if (param > NPU_IFM_UPSCALE_ZEROS)
> +				return -EINVAL;
> +			st.ifm_upscale =3D param;
> +			break;
>  		case NPU_SET_IFM_BROADCAST:
>  			st.ifm.broadcast =3D param;
>  			break;

[Severity: High]
Can NPU_SET_IFM_UPSCALE state from one job leak into the next and bypass
all upscaling validation?

ethosu_job_hw_submit() does not reset the NPU between consecutive jobs
(ethosu_reset() only runs on resume or timeout), so hardware retains the
previous job's upscaling mode.  Unlike other persistent registers such as
NPU_SET_WEIGHT_FORMAT in calc_sizes(), none of the upscaling checks verify
cmd_state_reg_is_set(..., NPU_SET_IFM_UPSCALE), nor does NPU_OP_STOP
require resetting it to NPU_IFM_UPSCALE_NONE.

Submitting a job that enables IFM upscaling followed by a second job that
omits NPU_SET_IFM_UPSCALE leaves st.ifm_upscale at 0 during validation
while hardware still runs with upscaling enabled, bypassing the resize,
elementwise, chained-IFM, stride, and pooling restrictions and corrupting
subsequent non-upscaled jobs.  Requiring NPU_SET_IFM_UPSCALE to be
explicitly set before operations (or reset to NPU_IFM_UPSCALE_NONE before
NPU_OP_STOP) would close this gap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-ethosu-fix=
es-v6-0-3251e7b58fc2@kernel.org?part=3D18
