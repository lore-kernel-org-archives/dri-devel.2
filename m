Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C6C9606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 18:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ntxxoPmR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D833710FC1D;
	Tue, 22 Dec 2026 18:49:04 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2059E10FC0D;
 Tue, 22 Dec 2026 18:48:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0269D451F2;
 Tue, 22 Dec 2026 18:48:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B54461F000DE;
 Tue, 22 Dec 2026 18:48:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797965334;
 bh=nrs/hU+ZPeCuzmHfMzbzZxkibImypjUWVw+XhT2r1+w=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ntxxoPmRysW1ML/QQqJks8s2kT30rP62bFjo6TxIK6sd63/syFf89XQZTPe5UIQvs
 bsVkZukNcUgMaaTC+FJt51OL/n+3nKT56VOIEaOP0AwiusW6oKeeki885bzh8WlVa7
 U4QTTZIPkCe8gtAO1CUExxkdt+k/hy4WuHf7g/KZCKqyZZKWL41ie4twDUqDIABhhG
 iX2aPSdqtuOFT+yPL14PrimJOYNrZkbJd4LHAL/TsfTNXFWtT9Y6jmE30K1kfJbxyy
 nsZLVc3almq8mDuq05n30AwQ8SBZ7R7q81gpeRBnjFWc71Ae6GQ73VaukODkQRAhdD
 rYCYFJTK5Geww==
Message-ID: <sashiko-outbox-284846@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 15/20] drm/i915/alpm: Enable MAC Transmitting LFPS
 for LT PHY
To: "Animesh Manna" <animesh.manna@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222183110.3466923-16-animesh.manna@intel.com>
References: <20261222183110.3466923-1-animesh.manna@intel.com>
 <20261222183110.3466923-16-animesh.manna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:48:54 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915: missing TBT alt mode guard in
  intel_lt_mac_transmit_lfps()
--

commit 712fabf0602c7e9421c9c39e49e41617af80457d
Author: Animesh Manna <animesh.manna@intel.com>

drm/i915/alpm: Enable MAC Transmitting LFPS for LT PHY

This commit adds intel_lt_mac_transmit_lfps() to set
LT_PHY_CMN_MAC_TRANSMIT_LFPS in LT_PHY_CMN_CTL_0 during link retraining
when AUX-less ALPM is enabled on LT PHY platforms.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_lt_phy.c b/drivers/gpu/dr=
m/i915/display/intel_lt_phy.c
> index 86492651b01d5..5b26957d7fb9b 100644
> --- a/drivers/gpu/drm/i915/display/intel_lt_phy.c
> +++ b/drivers/gpu/drm/i915/display/intel_lt_phy.c

[ ... ]

> @@ -2357,3 +2358,29 @@ void intel_lt_phy_verify_plls(struct intel_display=
 *display)
>  	intel_lt_phy_pll_verify_tables(display, xe3plpd_lt_edp_tables);
>  	intel_lt_phy_pll_verify_tables(display, xe3plpd_lt_hdmi_tables);
>  }
> +
> +/*
> + * According to HAS we need to enable MAC Transmitting LFPS in the "PHY =
Common
> + * Control 0" PIPE register in case of AUX Less ALPM is going to be used=
. This
> + * function is doing that and is called by link retrain sequence.
> + */
> +void intel_lt_mac_transmit_lfps(struct intel_encoder *encoder,
> +				const struct intel_crtc_state *crtc_state)
> +{
> +	struct intel_dp *intel_dp =3D enc_to_intel_dp(encoder);
> +	struct ref_tracker *wakeref;
> +	u8 owned_lane_mask;
> +
> +	if (!intel_alpm_is_alpm_aux_less(intel_dp, crtc_state))
> +		return;
> +
> +	wakeref =3D intel_lt_phy_transaction_begin(encoder);
> +
> +	owned_lane_mask =3D intel_lt_phy_get_owned_lane_mask(encoder);
> +
> +	intel_lt_phy_rmw(encoder, owned_lane_mask, LT_PHY_CMN_CTL_0,
> +			 LT_PHY_CMN_MAC_TRANSMIT_LFPS,
> +			 LT_PHY_CMN_MAC_TRANSMIT_LFPS, MB_WRITE_COMMITTED);
> +
> +	intel_lt_phy_transaction_end(encoder, wakeref);
> +}

[Severity: Medium]
Should intel_lt_mac_transmit_lfps() return early when
intel_tc_port_in_tbt_alt_mode() is true?

In TC_PORT_TBT_ALT mode, xelpdp_tc_phy_connect() returns without taking TC
PHY ownership, so sibling helpers like intel_lt_phy_set_signal_levels() skip
LT PHY message bus accesses.

Here, intel_lt_phy_get_owned_lane_mask() returns INTEL_LT_PHY_BOTH_LANES for
any port not in DP alt mode.  intel_lt_phy_rmw() then issues retried reads,
writes, and bus resets on both lanes of an unowned PHY, stalling link
training with timeouts and logging message bus errors.

While intel_alpm_is_alpm_aux_less() is still gated on eDP at this commit,
later patches in this series such as commit "drm/i915/alpm: Replace is_edp()
with alpm_is_possible()" enable AUX-less ALPM for external DP over USB4/TBT
without adding a TBT alt mode check here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222183110.3466=
923-1-animesh.manna@intel.com?part=3D15
