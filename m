Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F03606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 04:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxHXmTNh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E196F10E3C6;
	Thu, 17 Dec 2026 04:59:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C15010E3C6;
 Thu, 17 Dec 2026 04:59:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 514B260CE5;
 Thu, 17 Dec 2026 04:59:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7F921F01564;
 Thu, 17 Dec 2026 04:59:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797483545;
 bh=OU9TYZ7sUzCtmSKZnQU+Ypb2M5XwKqzrjt0DPTPUGj8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=cxHXmTNhcfYCqi3EpQ1w3IxdPbuyh6QdcUO/qKLJFf9NpuU3f9kmwemPgJwPnFN6m
 BUvq/KYKGsV+9mUUAbBbIjrwrZSS+uJzz/UtgjmYqMZSjUaMS4DTiGqf3plP1smh4U
 QSNVjxJJSDQFPTRs+zuSBOKqi8+PEyX0eksxrMcbnZ6+/rKiIJAaD6IHqqWSr8cDJv
 JtE+cQ48BHLEgs6hOvCF7rSEadSjKnZji+7XS7+UPT6jl9IrRnWVPesAQsm4ko3xDB
 TaGUpe9T8P1Oq2TXaBpxGMjwyhjGNLQEb4YTCVMkfbz0EzeXarfLUVCnXGLWuz5BFY
 I3cg1lqKddTWw==
Message-ID: <sashiko-outbox-274482@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/i915/dp: Add UHBR13.5 to the source rates on
 display version 30+
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261217-uhbr13-v1-2-d8998fc6717d@intel.com>
References: <20261217-uhbr13-v1-0-d8998fc6717d@intel.com>
 <20261217-uhbr13-v1-2-d8998fc6717d@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 04:59:04 +0000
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
- [High] drm/i915/dp: UHBR13.5 hits MISSING_CASE in
  intel_mtl_tbt_clock_select()
- [Medium] drm/i915/dp: Nova Lake LT PHY eDP exposes UHBR13.5 without
  PLL table entry
--

commit 9658ca2f76aae1aee129ef6dda778ba8fc7c9dbe
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/dp: Add UHBR13.5 to the source rates on display version 30+

This commit adds a ptl_rates[] array containing 1350000 (UHBR13.5) and
selects it in intel_dp_set_source_rates() for display version 30 and
newer.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index 6e3a20c723ffa..4ba150c271685 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c

[ ... ]

> @@ -602,7 +606,11 @@ intel_dp_set_source_rates(struct intel_dp *intel_dp)
>  	drm_WARN_ON(display->drm,
>  		    intel_dp->source_rates || intel_dp->num_source_rates);
> =20
> -	if (DISPLAY_VER(display) >=3D 14) {
> +	if (DISPLAY_VER(display) >=3D 30) {
> +		source_rates =3D ptl_rates;
> +		size =3D ARRAY_SIZE(ptl_rates);
> +		max_rate =3D mtl_max_source_rate(intel_dp);

[Severity: High]
Can a Type-C port in TBT-alt mode now select 1350000 and hit
MISSING_CASE() in intel_mtl_tbt_clock_select()?

When a DP 2.1 sink or USB4/TBT tunnel advertises UHBR13.5, neither rate
selection nor TBT PLL calculation filters out 1350000.  At modeset enable,
intel_mtl_pll_enable_clock() -> intel_mtl_tbt_clock_select() has no case
for 1350000 and falls back to XELPDP_DDI_CLOCK_SELECT_TBT_162.

That misprograms the port clock to 1.62 Gbps, breaking display bring-up
over TBT and causing a port_clock state mismatch in
intel_mtl_tbt_calc_port_clock().

Should UHBR13.5 be filtered out for TBT-alt links, or do
intel_mtl_tbt_clock_select() and intel_mtl_tbt_calc_port_clock() need a
UHBR13.5 encoding?

[Severity: Medium]
Does this expose 1350000 on Nova Lake LT PHY eDP connectors where
xe3plpd_lt_edp_tables[] has no UHBR13.5 entry?

Because intel_encoder_is_c10phy() is false on Nova Lake,
mtl_max_source_rate() returns 2000000 for eDP encoders, while
intel_lt_phy_pll_tables_get() routes INTEL_OUTPUT_EDP to
xe3plpd_lt_edp_tables[], which stops at 810000.

If an eDP panel without a VBT rate cap advertises UHBR13.5, atomic
modeset fails with -EINVAL in intel_lt_phy_pll_calc_state().  Should
mtl_max_source_rate() cap LT PHY eDP to 810000, or does
xe3plpd_lt_edp_tables[] need a UHBR13.5 entry?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-uhbr13-v1-=
0-d8998fc6717d@intel.com?part=3D2
