Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7AFC606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 13:53:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HeqXm3ms
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4CE4810E8C7;
	Sun, 20 Dec 2026 13:53:03 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1ABDA10E8C7
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:52:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 02E35447E1;
 Sun, 20 Dec 2026 13:52:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C828D1F000D9;
 Sun, 20 Dec 2026 13:52:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797774776;
 bh=k/ojuLscQTksoXW4Q5CAJ3ghacrJid4OELkw/xNFGfo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=HeqXm3msq8JMgiJD2JSuEuhlcS5a6kayO8TlZUCVlXvYQQa0AcEd6S2gJ3VLXDHIo
 s/E7YvvzpufCBQ8ZjMi/ZH17slNsWz/9Z4zBPg5roG2Kl2Js+xc1z9xAj0z5ws4wjC
 W7Rir/FE7DLl0fGYp0fzb43BCK95AjJ9bLgXwpcGKn4bB0eJbFQ1vLLoIqWCJ7N3Bx
 NK+Utye0NIIq8XeAHeOv/CDQOrTpzuJJLy5JpJfpBPzO8Skayt03aGNKTxL68pcLTc
 XqujMHJ8tQdDynSPs96UaT0pSonzKOp5j6R5aN/HLl1vu60IkfRbHgNYjQKH2HarnL
 oCO+6r+upVxYA==
Message-ID: <sashiko-outbox-280395@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/15] drm/msm/dpu: program DP DSC compressed
 interface timing
To: "Balaji Kalkonda" <balaji.kalkonda@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261220-dp-dsc-v2-mst-v10-v2-10-2b43ad5759f6@oss.qualcomm.com>
References: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
 <20261220-dp-dsc-v2-mst-v10-v2-10-2b43ad5759f6@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 13:52:56 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/msm/dpu: drm_mode_to_intf_timing_params() drops
  extra_pclk from DP HCTL
- [Medium] drm/msm/dpu: adding extra_pclk to h_back_porch inflates DP
  INTF hsync_period
- [Low] drm/msm/dpu: open-coded bytes-per-line duplicates
  msm_dsc_get_bytes_per_line()
--

commit af3f397b9312c919c80f0110a34e997d5395dff8
Author: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>

drm/msm/dpu: program DP DSC compressed interface timing

This commit passes the DP DSC compressed bytes per line and DTO tail clock
count from the encoder to the DPU video-mode timing setup, and enables DCE
compression data-window programming for DP on DPU 7+ hardware.

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c b/drive=
rs/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c
> index 2ac517db50fcd..74518f8ff0559 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c
> @@ -122,6 +122,16 @@ static void drm_mode_to_intf_timing_params(
>  		timing->hsync_pulse_width =3D timing->hsync_pulse_width >> 1;
>  	}
> =20
> +	if (phys_enc->hw_intf->cap->type =3D=3D INTF_DP && timing->compression_=
en) {
> +		struct drm_dsc_config *dsc =3D dpu_encoder_get_dsc_config(phys_enc->pa=
rent);
> +		u32 extra_pclk =3D dpu_encoder_get_dsc_extra_pclk(phys_enc->parent);
> +
> +		/* The tail is in source wide-bus clocks, not compressed bytes. */
> +		timing->width +=3D extra_pclk;

[Severity: Medium]
Does this leave extra_pclk out of INTF_ACTIVE_HCTL and INTF_DISPLAY_HCTL?

timing->xres is left unchanged here, unlike in the DSI DSC branch below.
In dpu_hw_intf_setup_timing_engine(), the dp_intf path computes
active_h_end from p->xres and then assigns display_hctl =3D active_hctl.

When extra_pclk is non-zero, both registers omit the DTO tail clocks and
leave them as trailing blanking instead of extending the active window.
Updating timing->xres alongside timing->width would keep both registers
consistent.

> +		timing->h_back_porch +=3D extra_pclk;

[Severity: Medium]
Can adding extra_pclk to both timing->width and timing->h_back_porch
inflate hsync_period by 2 * extra_pclk per scanline?

dpu_hw_intf_setup_timing_engine() sums p->width and p->h_back_porch into
hsync_period, which also scales the vertical timing registers.  Meanwhile,
msm_dp_panel_timing_cfg() keeps REG_DP_TOTAL_HOR_VER at drm_mode->htotal
and msm_dp_ctrl_on_stream() keeps pixel_rate at drm_mode.clock >> 1.

When extra_pclk is non-zero, the DPU line rate drifts below the DP link
rate, risking FIFO underflow or sync loss.  Borrowing extra_pclk from
h_back_porch (with an underflow check) instead of adding it would keep
hsync_period aligned with drm_mode->htotal / 2.

> +		timing->dce_bytes_per_line =3D dsc->slice_chunk_size * dsc->slice_coun=
t;

[Severity: Low]
Could this reuse msm_dsc_get_bytes_per_line(dsc), like the non-DP DSC
branch below in drm_mode_to_intf_timing_params()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-dp-dsc-v2-=
mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com?part=3D10
