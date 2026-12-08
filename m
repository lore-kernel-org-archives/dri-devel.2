Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27841606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:33:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bqVlXaCh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 926C610E684;
	Tue,  8 Dec 2026 11:33:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8907810E684
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:32:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9F3136062A;
 Tue,  8 Dec 2026 11:32:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 438541F0092B;
 Tue,  8 Dec 2026 11:32:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796729572;
 bh=eB3MTsbs1IP86TW+XJ5V/7iLgMhh2dgmzLD3NgaOO48=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=bqVlXaChSWvMB5SqJ5SVDN8iIWWKg4V776Du1IHmtyLp19kJRTKvDqwH8mi70SRHE
 jP/x8ohFcFNvP6OswdrHz05QW/JQW9rS2Po4Ra4pOWQBDAOLyZ5ozdvj85myufmA4E
 irYYZoSku+1SjSRMTWbqGlYXxpf4RzTxDJVxj2KHPo5xzKG78VrwKm2yzh6Ztdass3
 ux1l90My2cj4KhzvJJ7iVKj+/hIIooKM+Lx+FTyVlvJ4v72XGwmXUWqT97W4v3L4Tq
 ir7tAHFuwrQENxrci6pSwbdiAVYsuU8OsDntQoLTlRwyK/LF8mTfAS0zfS+a/J9xWo
 FkY9btgmYox6g==
Message-ID: <sashiko-outbox-256287@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 07/31] drm/msm/dp: add support for MST channel slot
 allocation
To: "Yongxing Mou" <yongxing.mou@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208-msm-dp-mst-v10-7-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
 <20261208-msm-dp-mst-v10-7-22c4606f51ac@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 11:32:51 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/msm/dp: msm_dp_ctrl_mst_calculate_rg() omits YUV420 pixel
  rate halving
--

commit 2edbab0ab5d22cbac76df4b1bfd1df8e3e22d1bd
Author: Abhinav Kumar <quic_abhinavk@quicinc.com>

drm/msm/dp: add support for MST channel slot allocation

This commit adds MST rate governor calculation, per-stream timeslot
programming, and slot setup hooks to the DP controller.

> diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp=
_ctrl.c
> index dc89df73abe38..8919e721184e4 100644
> --- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
> +++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c

[ ... ]

> @@ -2710,6 +2741,100 @@ static void msm_dp_ctrl_config_msa(struct msm_dp_=
ctrl_private *ctrl,

[ ... ]

> +static void msm_dp_ctrl_mst_calculate_rg(struct msm_dp_ctrl_private *ctr=
l,
> +					 struct msm_dp_panel *panel,
> +					 const struct msm_dp_mst_slot_info *slots,
> +					 u32 *p_x_int, u32 *p_y_frac_enum)
> +{
> +	u64 min_slot_cnt, max_slot_cnt;
> +	u64 raw_target_sc, target_sc_fixp, scale_fixp;
> +	u64 pclk =3D panel->msm_dp_mode.drm_mode.clock;
> +	u64 lclk =3D 0;
> +	u64 lanes =3D ctrl->link->link_params.num_lanes;
> +	u64 bpp =3D panel->msm_dp_mode.bpp;
> +	u64 pbn =3D slots[panel->stream_id].pbn;
> +	u64 numerator, denominator, temp, temp1, scaled_target_sc;
> +	u32 x_int =3D 0, y_frac_enum =3D 0;
> +	u64 target_strm_sym, y_frac_enum_fixp;
> +
> +	lclk =3D ctrl->link->link_params.rate;
> +
> +	/* min_slot_cnt */
> +	numerator =3D pclk * bpp * 64 * 1000;
> +	denominator =3D lclk * lanes * 8 * 1000;
> +	min_slot_cnt =3D drm_fixp_from_fraction(numerator, denominator);

[Severity: Medium]
Should msm_dp_ctrl_mst_calculate_rg() halve pclk when
panel->msm_dp_mode.out_fmt_is_yuv_420 is set?

msm_dp_panel_init_panel_info() keeps drm_mode.clock and bpp unhalved for
YUV420 modes and relies on dp_ctrl helpers to halve the rate, as
_dp_ctrl_calc_tu(), msm_dp_ctrl_config_msa(), and msm_dp_ctrl_on_stream()
do.

Using the unhalved pclk here overestimates min_slot_cnt by 2x.  That
programs REG_DP_DP0_RG with a target symbol rate per MTP that mismatches
the halved pixel clock and MVID, risking MST async FIFO underflow or
broken video output on YUV420-only modes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-msm-dp-mst=
-v10-0-22c4606f51ac@oss.qualcomm.com?part=3D7
