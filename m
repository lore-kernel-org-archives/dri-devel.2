Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DBA4606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 13:56:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fA8P0XoC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6D4B510EA13;
	Sun, 20 Dec 2026 13:56:38 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6EFF010EA13
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:56:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 37E84416B5;
 Sun, 20 Dec 2026 13:56:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A9521F000D9;
 Sun, 20 Dec 2026 13:56:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797774992;
 bh=MMy6xAQpdjO5s6xejUbgc174eKri9RmMIm7BewwA3Gs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fA8P0XoCTCsMLYsBltx6uhDfakaBbMXsSyP0/k7Eq9CNKrExYttEfG6VmAwYn1tg/
 gvFEZkRfeZyhyyJ/cfyCJPBEjjEfTQtFLnaMMzcpwMhKisivmDn9WvytSlh+DDBggb
 rWqcB0WG4vTJf23xu2+KbEIzoUD9yjqvNexr4JSVJ8mVyBPHgyQ82A0A7I/CHv6IJB
 qMQ2IlU418AMzJYMeT5Siz0h9wzFBi3AKMhRMKwB4oOZPKcsBjckFKsoWiF92OcyQx
 NiNMK+xr9BIeWubIuNJWTz+V4U93AGDZJGIondCBK5GmnDXv7hxOkYIOJnrbZ2SJ2O
 eATn97FsXu4Sg==
Message-ID: <sashiko-outbox-280404@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 06/15] drm/msm/dp: use DSC transport bytes in the TU
 calculation
To: "Balaji Kalkonda" <balaji.kalkonda@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261220-dp-dsc-v2-mst-v10-v2-6-2b43ad5759f6@oss.qualcomm.com>
References: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
 <20261220-dp-dsc-v2-mst-v10-v2-6-2b43ad5759f6@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 13:56:31 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/msm/dp: build failure in msm_dp_ctrl_on_stream() calling
  removed helper
- [Low] drm/msm/dp: unclamped ratio_fp > 1.0 under DSC+FEC yields
  valid_boundary > tu
--

commit 512884d4b9b5f02dcbfd7b3da6afed419619429a
Author: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>

drm/msm/dp: use DSC transport bytes in the TU calculation

This commit feeds the byte-accurate DSC transport line length from
msm_dp_dsc_line_bytes() into the DP TU calculation when DSC is enabled,
modeling every three compressed bytes as one synthetic RGB888 pixel.

> diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp=
_ctrl.c
> index 8a6c600b1242d..de0aabdda68ba 100644
> --- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
> +++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c

[Severity: High]
Does dp_ctrl.c fail to compile at this commit when CONFIG_DRM_MSM_DP is
enabled?

Earlier in this series, commit "drm/msm/dp: program the DSC PPS and data
transfer offset" replaced msm_dp_panel_clear_dsc_dto() with
msm_dp_panel_config_dsc(), but msm_dp_ctrl_on_stream() still calls
msm_dp_panel_clear_dsc_dto(panel) here.

This breaks kernel builds and git bisectability until commit "drm/msm/dp:
sequence FEC and DSC with stream startup and teardown" updates the call
site later in the series.  Either keep msm_dp_panel_clear_dsc_dto() until
the caller is converted or update msm_dp_ctrl_on_stream() when removing it.

[ ... ]

> @@ -1506,6 +1520,13 @@ static void msm_dp_ctrl_calc_tu_parameters(struct =
msm_dp_ctrl_private *ctrl,
>  	in.fec_en =3D 0;
>  	in.num_of_dsc_slices =3D 0;
>  	in.compress_ratio =3D 100;
> +	in.dsc_transport_bytes =3D 0;
> +	if (panel->msm_dp_mode.dsc_enabled) {
> +		in.dsc_en =3D 1;
> +		in.fec_en =3D 1;
> +		in.dsc_transport_bytes =3D
> +			msm_dp_dsc_line_bytes(&panel->msm_dp_mode.dsc, in.nlanes);
> +	}
> =20
>  	_dp_ctrl_calc_tu(ctrl, &in, tu_table);
>  }

[Severity: Low]
Can enabling DSC and FEC here leave tu->ratio_fp slightly above 1.0 and
program valid_boundary_link greater than tu_size?

msm_dp_dsc_fits_link() allows exact link-capacity equality
(required <=3D available), but multiplying tu->lclk_fp by 976/1000 in
msm_dp_panel_update_tu_timings() and dividing in _dp_ctrl_calc_tu()
truncates downward, leaving tu->ratio_fp slightly above 1.0.
_dp_ctrl_calc_tu() caps integer tu->ratio to 1 without clamping
tu->ratio_fp.

When tight horizontal blanking sets min_hblank_violated and enters
_tu_valid_boundary_calc() for tu_size 32..63, that excess rounds up to
new_valid_boundary_link =3D tu_size + 1 (filler_size_tmp =3D -1), which gets
written to REG_DP_VALID_BOUNDARY and REG_DP_TU and breaks DP video output.

Clamping tu->ratio_fp to drm_fixp_from_fraction(1, 1) whenever
tu->ratio >=3D 1 prevents this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-dp-dsc-v2-=
mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com?part=3D6
