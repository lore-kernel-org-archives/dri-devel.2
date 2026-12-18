Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C56BD606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WBG076XK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 03D83113B9C;
	Fri, 18 Dec 2026 23:35:13 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 96CE1113B9C
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:35:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1A6B3620FD;
 Fri, 18 Dec 2026 23:35:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CC781F000DA;
 Fri, 18 Dec 2026 23:35:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797636900;
 bh=CwW79d4JO+unEpMyDxe0SPEgC5JqZi84lJ1uFRrdcus=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=WBG076XKkYVgbZ6XSU7BdxEZtfkSNXKHOaS2Fg21qiSb2ygX2RH8P9Q/uw+dGaG1N
 VADpwML1WHO4ZzaPtEQB0zuxX9SZ8lgLKb34KgnF90ihYyMKhDzGn70AAenAbbUeyr
 ZqmzotyESVU2irP8G6qyOYKypw48P+jGFcdHNy3L6CKmaQynxD/2xVtl1YO66uLGO6
 ImTRtP4YVpRIRloajvGKXQjQng94tgSOn0VV+I3NNDdPQqa6It7ATun4hpydQbIWp5
 YD0vydPYblROvw2kV7jYAkLtjdAF9fmifoT/j3VnKh2kx4n5kjNebLi/Ti9eErstRI
 EJ58HxW6O+Tow==
Message-ID: <sashiko-outbox-278810@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 39/70] pmdomain: qcom: cpr3-gfx: add MSM8998 support
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-39-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-39-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:35:00 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] pmdomain: qcom: wrong mem-acc fuse_corner in
  cpr_gfx_binning_override()
- [High] pmdomain: qcom: cpr_gfx_binning_override() skips corner 1 on
  fuse corner 1
- [Medium] pmdomain: qcom: unclamped fused_uV monotonicity inflates
  higher corners
--

commit 7264da35e74ac3bab2a28b2c43a5ee24da41de21
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

pmdomain: qcom: cpr3-gfx: add MSM8998 support

This commit extends the GFX CPR3 driver to support the MSM8998 CPR4
controller, adding per-revision reference voltages and ceilings, linear
voltage interpolation between fuse corners, partial binning overrides, and
the MSM8998 platform data.

> diff --git a/drivers/pmdomain/qcom/cpr3-gfx.c b/drivers/pmdomain/qcom/cpr=
3-gfx.c
> index 6fb4435f3e642..d0322ac871219 100644
> --- a/drivers/pmdomain/qcom/cpr3-gfx.c
> +++ b/drivers/pmdomain/qcom/cpr3-gfx.c

[ ... ]

> @@ -622,6 +675,82 @@ static void cpr_cl_apply_offsets(struct cpr_thread *=
thread)
>  	}
>  }
> =20
[ ... ]
> +static void cpr_gfx_binning_override(struct cpr_thread *thread,
> +				     const unsigned int *fmax)
> +{
[ ... ]
> +	for (f =3D 0; f <=3D max_fc; f++) {
> +		if (!cpr_gfx_partially_binned(drv, f))
> +			continue;
> +
> +		for (j =3D f + 1; j <=3D max_fc; j++)
> +			if (!cpr_gfx_partially_binned(drv, j))
> +				break;
> +		safe =3D j;
> +		src =3D drv->init_fuse[f] =3D=3D CPR_GFX_BINNING_NEXT_CORNER ?
> +		      f + 1 : safe;
> +
> +		/* The OPP table stops before the corners to copy from */
> +		if (!fmax[f + 1] || !fmax[safe])
> +			break;
> +
> +		low =3D f ? fmax[f] : 0;
> +		high =3D fmax[f + 1] - 1;

[Severity: High]
Does this skip corner 1 when fuse corner 1 is partially binned?

On MSM8998, corner 0 (180 MHz) maps to fuse corner 0 (fmax[0] =3D=3D 0) and
corners 1-2 (257/342 MHz) map to fuse corner 1 (fmax[1] =3D=3D 2).  When on=
ly
init_fuse[1] is flagged, cpr_fuse_corner_init() lowers
fuse_corners[1].fused_uV to the 180 MHz voltage, which corner 1 inherits.

With low =3D fmax[1], the loop starts at corner 2 and leaves 257 MHz
undervolted at the 180 MHz voltage, risking GPU instability or hangs.
Should low be f ? fmax[f - 1] + 1 : 0?

> +
> +		dev_info(drv->dev, "partial binning: corners %u-%u use quotients of %u=
, voltages of %u\n",
> +			 low, high, fmax[src], fmax[safe]);
> +
> +		for (c =3D low; c <=3D high; c++) {
> +			cpr_gfx_copy_corner(&corners[c], &corners[fmax[src]]);
> +			corners[c].corner.uV =3D corners[fmax[safe]].corner.uV;
> +			corners[c].corner.min_uV =3D corners[fmax[safe]].corner.min_uV;
> +			corners[c].corner.max_uV =3D corners[fmax[safe]].corner.max_uV;
> +			corners[c].last_uV =3D corners[fmax[safe]].last_uV;
> +			corners[c].cl_floor_uV =3D corners[fmax[safe]].cl_floor_uV;
> +		}

[Severity: High]
Should corners[c].corner.fuse_corner also be copied from fmax[safe] here?

When init_fuse[0] is CPR_GFX_BINNING_NEXT_CORNER and init_fuse[1] is also
partially binned, src is 1 while safe is 2.  cpr_gfx_copy_corner() sets
corner.fuse_corner from fmax[1] (fuse corner 1), while the voltage fields
are overwritten from fmax[2] (fuse corner 2).

cpr_commit_state() derives the mem-acc table index from
corner->corner.fuse_corner, and msm8998_gfx_acc_settings[] writes 0x1 for
fuse corner 1 versus 0x0 for fuse corner 2.  Running fuse corner 2
voltages with the low-voltage mem-acc setting risks GPU SRAM instability.

[ ... ]

> @@ -721,24 +852,50 @@ static int cpr3_corner_init(struct cpr_thread *thre=
ad)
>  		return -EINVAL;
>  	}
> =20
[ ... ]
>  	for (i =3D 0; corner <=3D end; corner++, i++) {
> +		int uV, floor, ceiling;
> +
>  		fnum =3D cdata[i].fuse_corner;
>  		fuse =3D &thread->fuse_corners[fnum];
> +		prev_fuse =3D fnum ? &thread->fuse_corners[fnum - 1] : NULL;
> +		fmax[fnum] =3D i;
> =20
>  		corner->corner.fuse_corner =3D fuse;
>  		corner->corner.freq =3D cdata[i].freq;
> -		corner->corner.uV =3D fuse->uV;
> =20
> -		corner->corner.max_uV =3D fuse->max_uV;
> -		corner->corner.min_uV =3D fuse->min_uV;
> -		corner->corner.uV =3D clamp(corner->corner.uV,
> -					  corner->corner.min_uV,
> -					  corner->corner.max_uV);
> +		if (interpolate && prev_fuse)
> +			uV =3D cpr_interpolate_linear(prev_fuse->max_freq,
> +						    prev_fuse->fused_uV,
> +						    fuse->max_freq, fuse->fused_uV,
> +						    corner->corner.freq);
> +		else
> +			uV =3D fuse->fused_uV;
> =20
>  		/* Open-loop voltages must not decrease with the corner */
> -		if (corner->corner.uV < prev_corner->corner.uV)
> -			corner->corner.uV =3D prev_corner->corner.uV;
> -
> +		if (i)
> +			uV =3D max(uV, prev_uV);
> +		prev_uV =3D uV;
> +
> +		floor =3D desc->floor ? desc->floor[i] : fuse->min_uV;
> +		ceiling =3D desc->ceiling ?
> +			  desc->ceiling[group * desc->num_corners + i] :
> +			  fuse->max_uV;
> +
> +		corner->corner.min_uV =3D floor;
> +		corner->corner.max_uV =3D ceiling;
> +		corner->corner.uV =3D clamp(roundup(uV, (int)drv->vreg_step),
> +					  floor, ceiling);

[Severity: Medium]
Can enforcing monotonicity on unclamped fuse->fused_uV and prev_uV inflate
higher corners?

Previously, cpr_fuse_corner_init() and cpr3_corner_init() only propagated
monotonicity on the clamped voltages.  Now, unclamped overshoot above a
lower corner's ceiling leaks into higher corners through fuse->fused_uV in
cpr_fuse_corner_init() and prev_uV here before clamping to [floor, ceiling].

On MSM8996 rev 0, fuse corner 2 has ref_uV =3D=3D max_uV =3D=3D 905000 uV a=
nd
oloop_adjust =3D=3D +30000 uV, so fused_uV is 935000 uV at step 0.  If fuse
corner 3 is fused at 925000 uV, that unclamped overshoot inflates its
open-loop voltage and closed-loop ceiling to 935000 uV.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D39
