Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CCE0606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n0KXWu/S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6DF1410E574;
	Wed, 23 Dec 2026 12:52:53 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D9D2510F127
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:52:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5DCDE60CF5;
 Wed, 23 Dec 2026 12:52:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 019451F000D9;
 Wed, 23 Dec 2026 12:52:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798030367;
 bh=DQf9AA5ZECgbjLShAntwjxNM75hzFkNB1CSWbuQhvi0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=n0KXWu/S00IsnM8U5pLB3ZehEGFE8Nt0S/JJXsGZegBEqJI78+zPDmoDmnZ8QzdHb
 cCY7mj5pgNe2/HzMAMzi1zWwyQPNYxcsMcgQF4lDdR/FztvFlZiYtEVMPtIT1sZGGP
 5YmSaN0RbJPQOcf104kJHdRzqz/EVPQXLLhoyRJ5UKwSrYajrFDFbr+XFuz1FCN3/b
 yIlba9fsVeVTrtcPo3XFnzKvo8o25nDCveHDqULOK4T1DtASrVNINlGTelOj80Bq/R
 2dHlqz/PMQWRoxi70MT2jUNkcY9U2ILZuxUkkkDhkSJmrphStqXkrhdQ0uo4wNNmPC
 qK57BOU6920pA==
Message-ID: <sashiko-outbox-286154@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 01/27] video/hdmi: Add HDMI 2.1+ FRL constants and helpers
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261223-hdmi21-frl-v1-1-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
 <20261223-hdmi21-frl-v1-1-ec4c74878c2e@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 12:52:46 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] video/hdmi: hdmi_frl_bandwidth_range_from_clock() rejects
  standard 4K/8K modes
- [Low] video/hdmi: missing HDMI 2.2 maximum TxFFE level constant in
  hdmi.h
--

commit 43b32dca19049af5522dc25e48f261177957ada3
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

video/hdmi: Add HDMI 2.1+ FRL constants and helpers

This commit adds HDMI 2.1 and 2.2 FRL lane rate, lane count, and TxFFE
level constants along with helpers to validate FRL configurations,
decompose total FRL bandwidths, and compute the usable FRL bandwidth
range for a given TMDS character rate.

> diff --git a/drivers/video/hdmi.c b/drivers/video/hdmi.c
> index 7eeadac2de696..55036b6870ebb 100644
> --- a/drivers/video/hdmi.c
> +++ b/drivers/video/hdmi.c

[ ... ]

> +int hdmi_frl_bandwidth_range_from_clock(unsigned long long clock,
> +					unsigned int source_max_gbps,
> +					unsigned int sink_max_gbps,
> +					unsigned int *min_gbps,
> +					unsigned int *max_gbps)
> +{
> +	unsigned long long mode_frl_bps =3D clock * (24 * 18 / 16);
> +	unsigned int cap_max_gbps =3D min(source_max_gbps, sink_max_gbps);
> +	unsigned int found_min =3D 0, found_max =3D 0;
> +	int i;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(hdmi_frl_configs); i++) {
> +		unsigned int gbps =3D hdmi_frl_configs[i].rate_per_lane *
> +				    hdmi_frl_configs[i].lanes;
> +
> +		if (gbps > cap_max_gbps)
> +			break;
> +
> +		found_max =3D gbps;
> +
> +		if (!found_min && mode_frl_bps <=3D gbps * 1000000000ULL)
> +			found_min =3D gbps;
> +	}

[Severity: Medium]
Does scaling the full TMDS character rate by 27 reject standard 4K and 8K
CTA-861 modes that fit within their FRL tiers?

Standard CTA-861 modes use pixel clocks that are multiples of 297 MHz, and
297 MHz * 27 is 8.019 Gbps.  For VIC 118 (3840x2160@120Hz) at 12bpc RGB, the
1782 MHz character rate yields 48.114 Gbps, so this returns -EINVAL even on
a 48 Gbps HDMI 2.1 link (and similarly above 32/40/96 Gbps for other tiers).

In HDMI FRL, horizontal blanking uses 1 FRL character minus Repeat Count
savings rather than 1.5 characters, as in
frl_capacity_computations_uncompressed_video(), so those modes fit well
within their spec tiers.

Conversely, for tight reduced-blanking modes such as CVT-RBv2, ignoring FRL
link-layer overhead can underestimate the required bandwidth.

> diff --git a/include/linux/hdmi.h b/include/linux/hdmi.h
> index 7d96821b486d0..8952d214c7a64 100644
> --- a/include/linux/hdmi.h
> +++ b/include/linux/hdmi.h
> @@ -68,6 +68,60 @@ enum hdmi_infoframe_type {
>  #define HDMI_1_3_TMDS_CHAR_RATE_MAX_HZ    340000000
>  #define HDMI_2_0_TMDS_CHAR_RATE_MAX_HZ    600000000
> =20
> +/* HDMI spec min/max FRL lane rates, in Gbps */
> +#define HDMI_2_1_FRL_LANE_RATE_MIN_GBPS		  3
> +#define HDMI_2_1_FRL_LANE_RATE_MAX_GBPS		 12
> +#define HDMI_2_2_FRL_LANE_RATE_MAX_GBPS		 24
> +/* HDMI spec min/max FRL lane counts */
> +#define HDMI_2_1_FRL_LANE_COUNT_MIN		  3
> +#define HDMI_2_1_FRL_LANE_COUNT_MAX		  4
> +/* HDMI spec min/max TxFFE level */
> +#define HDMI_2_1_FRL_FFE_LEVEL_MIN		  0
> +#define HDMI_2_1_FRL_FFE_LEVEL_MAX		  3

[Severity: Low]
Should HDMI_2_2_FRL_FFE_LEVEL_MAX (7) also be defined here?

The commit message says this defines HDMI 2.1 and 2.2 TxFFE level limits,
but only HDMI_2_1_FRL_FFE_LEVEL_MAX (3) is present.  HDMI 2.2 allows TxFFE
levels 0..7 above 12 Gbps/lane (see hdmi_frl_get_max_ffe_level() in
link_hdmi_frl.c), so omitting it leaves callers capping HDMI 2.2 at level 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-hdmi21-frl=
-v1-0-ec4c74878c2e@collabora.com?part=3D1
