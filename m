Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25F6E606A333
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 04:33:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZBlswvw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 890DE10E8CB;
	Wed, 23 Dec 2026 04:33:43 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 92B0810E5E7;
 Wed, 23 Dec 2026 04:33:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1791260D57;
 Wed, 23 Dec 2026 04:33:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98EF21F000D9;
 Wed, 23 Dec 2026 04:33:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798000415;
 bh=4JJEE4Avw0mHqFsLEEIjJZ2gDW593Ch+dFcYlWjExzg=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=kZBlswvwV9H54FWmTjwb+IcuY5wUw2LCI7dYsAni/D4RJk2YabcY/ecpFTvd5ZiEc
 AFyBP+0+mDgAGA4Pzr6nFB9jYkoXODJmAFNydyyJ0HkhzvhGhDXvwLRxSskBnYqN6Z
 A/9DTaSA3Tdb+NGHoCeRgOByvCi5fyztdtqiefHhlM3S7aF7NSzT+MTKMc82urjOZo
 j73YUCJQILfYAbZd3pas2ahxIxUv7FWQEKACZR8AyZUdvt50JV2qWXlg9qrWipP2Et
 mys31TUMSLcwHCWaLl/s4ooVIL1o1TYvLFMD6MlxlJmyOwJ9M/5Prptk+8pZ9HMOFC
 WUMflhgE7LWaw==
Message-ID: <sashiko-outbox-285500@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] drm/i915/dp: Filter UHBR13.5 on Type-C ports
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261223-uhbr13-v2-2-b75b5c02e0bf@intel.com>
References: <20261223-uhbr13-v2-0-b75b5c02e0bf@intel.com>
 <20261223-uhbr13-v2-2-b75b5c02e0bf@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 04:33:35 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/i915/dp: stale UHBR13.5 rate reaches TBT clock select on
  link reset
- [Medium] drm/i915/dp: unlocked tc->mode and cable_uhbr13_5 reads in
  rate filter
- [Medium] drm/i915/tc: stale cable_uhbr13_5 cached across DP-alt swaps
--

commit 9eb87c29ce0922a479f6704e356418535d945de9
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/dp: Filter UHBR13.5 on Type-C ports

This patch reads the TCSS_DDI_STATUS cable UHBR13.5 bit when connecting a
Type-C port in DP-alt mode and filters 1350000 out of the common DP link
rates when the port is in TBT-alt mode or the DP-alt cable does not report
UHBR13.5 support.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index d7a7435866a82..e144b567e6af0 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -651,7 +651,27 @@ intel_dp_set_source_rates(struct intel_dp *intel_dp)
>  	intel_dp->num_source_rates =3D size;
>  }
> =20
> -static int intersect_rates(const int *source_rates, int source_len,
> +static bool intel_dp_source_rate_allowed(struct intel_dp *intel_dp, int =
rate)
> +{
> +	struct intel_digital_port *dig_port =3D dp_to_dig_port(intel_dp);
> +
> +	if (rate !=3D 1350000)
> +		return true;
> +
> +	/* There is no TBT PLL clock for UHBR13.5, only for UHBR10 and UHBR20 */
> +	if (intel_tc_port_in_tbt_alt_mode(dig_port))
> +		return false;

[Severity: Medium]
As reported by Kandpal, Suraj on v1 [1], can a stale 1350000 rate still
reach TBT clock selection across a DP-alt to TBT-alt transition?

When a CRTC is active at 1350000 in DP-alt mode and the cable is unplugged,
intel_dp_detect() leaves 1350000 cached in intel_dp->link.caps while
intel_tc_port_link_reset() queues link_reset_work.  During
reset_link_commit(), atomic check still sees TC_PORT_DP_ALT and keeps 13500=
00.

During commit tail, intel_ddi_post_pll_disable() drops the DP-alt link and
intel_ddi_pre_pll_enable() reconnects in TC_PORT_TBT_ALT.  Then
intel_mtl_pll_enable_clock() -> intel_mtl_tbt_clock_select() gets 1350000,
hitting MISSING_CASE(clock) and selecting XELPDP_DDI_CLOCK_SELECT_TBT_162.

> +
> +	/* The cable has to report UHBR13.5 support for DP-alt mode */
> +	if (intel_tc_port_in_dp_alt_mode(dig_port) &&
> +	    !intel_tc_port_cable_supports_uhbr13_5(dig_port))
> +		return false;
> +
> +	return true;
> +}

[Severity: Medium]
Does intel_dp_source_rate_allowed() race with Type-C mode updates by
reading tc->mode and tc->cable_uhbr13_5 without holding tc->lock?

intel_dp_detect() releases tc->lock (and queues disconnect_phy_work when
tc->link_refcount is zero) before intel_dp_detect_dpcd() reaches
intel_dp_source_rate_allowed().  If disconnect_phy_work runs in between,
both mode checks return false and 1350000 is allowed:

CPU0                              kworker
intel_dp_detect()
  intel_digital_port_connected()
    /* unlocks tc->lock, queues
       disconnect_phy_work */
  intel_dp_detect_dpcd()
    ...
                                  intel_tc_port_disconnect_phy_work()
                                    mutex_lock(&tc->lock)
                                    tc->mode =3D TC_PORT_DISCONNECTED
                                    mutex_unlock(&tc->lock)
    intel_dp_source_rate_allowed()
      in_tbt_alt_mode() -> false
      in_dp_alt_mode()  -> false
      return true;  <-- data race, fails open

tc->mode is also read twice across the TBT-alt and DP-alt checks, so a
mode change between them lets both return false.  In addition,
tc_phy_connect() sets tc->mode before read_pin_configuration() refreshes
tc->cable_uhbr13_5, while tc_phy_disconnect() never clears it.

Admitting 1350000 wrongly can fail link training on a non-UHBR13.5 DP-alt
cable or hit MISSING_CASE(clock) in intel_mtl_tbt_clock_select() on a TBT
link.  Checking mode and cable_uhbr13_5 together under tc->lock and
failing closed when disconnected would avoid these races.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_tc.c b/drivers/gpu/drm/i9=
15/display/intel_tc.c
> index f878494bcb388..921806ebde207 100644
> --- a/drivers/gpu/drm/i915/display/intel_tc.c
> +++ b/drivers/gpu/drm/i915/display/intel_tc.c

[ ... ]

>  static void read_pin_configuration(struct intel_tc_port *tc)
>  {
>  	tc->pin_assignment =3D get_pin_assignment(tc);
>  	tc->max_lane_count =3D get_max_lane_count(tc);
> +	tc->cable_uhbr13_5 =3D get_cable_uhbr13_5(tc);
>  }

[Severity: Medium]
Can tc->cable_uhbr13_5 stay stale across a DP-alt to DP-alt cable swap?

tc->cable_uhbr13_5 is only refreshed in read_pin_configuration() on PHY
connect or readout.  If a DP-alt cable is swapped while tc->link_refcount
is non-zero before link_reset_work runs, intel_tc_port_needs_reset() sees
tc_phy_get_target_mode(tc) =3D=3D tc->mode and skips resetting the PHY.

intel_dp_detect() -> intel_dp_update_sink_caps() then caches link rates in
intel_dp->link.caps using the previous cable's flag.  This either allows
UHBR13.5 on an unsupported cable, failing link training, or blocks
UHBR13.5 on a capable cable.

[1] https://lore.kernel.org/r/DS4PPFE901A304FA3BA7439BF2C2091C3E1E35D2@DS4P=
PFE901A304F.namprd11.prod.outlook.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-uhbr13-v2-=
0-b75b5c02e0bf@intel.com?part=3D2
