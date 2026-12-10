Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF31D606A330
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 18:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NKyY5nnW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3033110E199;
	Thu, 10 Dec 2026 18:03:19 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8983310E199
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 18:03:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 50D2944D52;
 Thu, 10 Dec 2026 18:03:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D28AA1F0092B;
 Thu, 10 Dec 2026 18:03:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796925793;
 bh=LHWknqXT1kNr+pK6OrXIoLxlR9zhQcchwqk5Yw+M9Dg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=NKyY5nnWyCV+5+V6kBcU60vprm0ySA0nk+JmIUjwfX70QsPNGCQ4kcDkf9SqQpj4p
 vnKZj4JOecq6fHkSIvtiyuT+jCcMoeQiIBjhCJVCfyDsjgsmqxjon8S/Q3bvE6kHm+
 9JBnAKnS46cduQ2fP8gqJqgwUZenVS4pOQAqxB3ddhhVb8VMsAQGRbtjMbiMtcJcX8
 ZIwu7UHq0b7Ii4Qn4AGx/W4jh7UABU0i2qO6UGw8kDHL2woQgmBXCozzfA+DuFWmNP
 GmBZJzytrA3GrhtmjzxkkSctkcVIPDklsftMDYwLLOiuOkkUVntLFCkZszZ7MrQ7gq
 UvlApdy6xfriw==
Message-ID: <sashiko-outbox-261802@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 15/21] phy: cadence-torrent: unify link configuration
 in the probe
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-15-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-15-2ccdd4be45dd@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 18:03:12 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] phy: cadence-torrent: tp_phy_off() resets already_configured
  shared SERDES
- [High] phy: cadence-torrent: tp_phy_configure() runs set_rate on reset
  lanes
- [Medium] phy: cadence-torrent: tp_phy_off() leaves lnk_rst asserted on
  phy_rst error
- [Medium] phy: cadence-torrent: tp_phy_configure() polls PMA while link
  is in reset
- [Medium] phy: cadence-torrent: tp_dptx_set_power_state() masks skipped
  reset lanes
- [Low] phy: cadence-torrent: tp_phy_on() mixes guard(mutex) with goto
  unwinding
--

commit eab06f2a3608587c40852053b82c73596feff381
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: unify link configuration in the probe

This commit moves single-link PHY register configuration from phy_init()
into probe and resume via tp_configure_links(), restricts reset handling
to tp_phy_on() and tp_phy_off() using a mutex-protected nb_phy_on counter,
and reworks DisplayPort bring-up so tp_dp_run() runs from phy_power_on()
and active reconfigurations.

> diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cade=
nce/phy-cadence-torrent.c
> index 2c8971388688b..40ebddcce821a 100644
> --- a/drivers/phy/cadence/phy-cadence-torrent.c
> +++ b/drivers/phy/cadence/phy-cadence-torrent.c

[ ... ]

> @@ -1069,15 +1108,25 @@ static int tp_dptx_set_power_state(const struct t=
p_data *tp_data, u32 mlane, u32
>  		break;
>  	}
> =20
> +	/* Do not got to power state A3 if the associated lanes are in reset */
> +	reset_msk =3D 0x0F;
> +	if (powerstate =3D=3D POWERSTATE_A3)
> +		reset_msk &=3D tp_reg_dptx_read(tp_data, PHY_RESET);
> +
>  	/* Select values of registers and mask, depending on enabled lane count=
. */
>  	for (u32 i =3D 0; i < num_lanes; ++i) {
> -		value |=3D value_part << PHY_POWER_STATE_LN(mlane + i);
> +		if (reset_msk & BIT(mlane + i))
> +			value |=3D value_part << PHY_POWER_STATE_LN(mlane + i);
>  		mask |=3D PMA_XCVR_POWER_STATE_REQ_LN_MASK << PHY_POWER_STATE_LN(mlane=
 + i);
>  	}
> =20
>  	/* Set power state A<n>. */
>  	tp_reg_dptx_write(tp_data, PHY_PMA_XCVR_POWER_STATE_REQ, value);
> =20
> +	/* If not power state change was requested */
> +	if (!value)
> +		return 0;
> +
>  	/* Wait, until PHY acknowledges power state completion. */
>  	addr =3D tp_data->base + PHY_PMA_XCVR_POWER_STATE_ACK;
>  	ret =3D readl_poll_timeout(addr, read_val, (read_val & mask) =3D=3D val=
ue, 0,

[Severity: Medium]
Should the mask update also be inside the if (reset_msk & BIT(mlane + i))
block?

tp_dp_set_rate() now passes link->max_lanes here.  When link->num_lanes is
less than link->max_lanes, lanes held in reset in PHY_RESET are omitted
from value, but mask still includes them.  readl_poll_timeout() then
requires PHY_PMA_XCVR_POWER_STATE_ACK to read 0 on those skipped lanes,
which would time out with -ETIMEDOUT if a reset lane reports non-zero bits.

[ ... ]

> @@ -1460,25 +1454,28 @@ static void tp_dp_set_voltages(const struct tp_da=
ta *tp_data, const struct tp_li
> =20
>  static int tp_phy_configure(struct phy *phy, union phy_configure_opts *o=
pts)
>  {
> -	struct tp_link *link =3D phy_get_drvdata(phy);
>  	struct tp_data *tp_data =3D dev_get_drvdata(phy->dev.parent);
> +	struct tp_link *link =3D phy_get_drvdata(phy);
> +	bool run_needed =3D false;
>  	int ret;
> =20
> +	guard(mutex)(&tp_data->lock);
> +
>  	if (tp_data->already_configured)
>  		return 0;
> =20
> +	if (link->phy_type !=3D TYPE_DP)
> +		return -EINVAL;
> +
>  	ret =3D tp_dp_verify_config(link, &opts->dp);
>  	if (ret) {
>  		dev_err(&phy->dev, "invalid params for phy configure\n");
>  		return ret;
>  	}
> =20
> -	if (opts->dp.set_lanes) {
> -		ret =3D tp_dp_set_lanes(tp_data, link, opts->dp.lanes);
> -		if (ret) {
> -			dev_err(&phy->dev, "tp_dp_set_lanes failed\n");
> -			return ret;
> -		}
> +	if (opts->dp.set_lanes && opts->dp.lanes !=3D link->num_lanes) {
> +		tp_dp_set_lanes(tp_data, link, opts->dp.lanes);
> +		run_needed =3D true;
>  	}
> =20
>  	/* ignore rate configuration if the reference clock frequency is unknown
> @@ -1487,14 +1484,19 @@ static int tp_phy_configure(struct phy *phy, unio=
n phy_configure_opts *opts)
>  	if (opts->dp.set_rate && tp_data->ref_clks_initialized) {
>  		ret =3D tp_dp_set_rate(tp_data, link, &opts->dp);
>  		if (ret) {
> -			dev_err(&phy->dev, "tp_dp_set_rate failed\n");
> +			dev_err(&phy->dev, "Set rate failed\n");
>  			return ret;
>  		}
> +		run_needed =3D true;
>  	}

[Severity: High]
Can tp_dp_set_rate() succeed right after tp_dp_set_lanes() resets the
lanes and clears PHY_PMA_XCVR_PLLCLK_EN?

cdns_mhdp_link_training_init() sets both set_lanes and set_rate in a
single phy_configure() call.  When the lane count changes,
tp_dp_set_lanes() now resets the lanes, leaves active PHY_RESET bits at 1,
and clears PHY_PMA_XCVR_PLLCLK_EN without waiting for PHY_PMA_CMN_READY.

tp_dp_set_rate() then requests POWERSTATE_A3 on those freshly reset,
unclocked lanes and times out polling PHY_PMA_XCVR_POWER_STATE_ACK,
breaking DisplayPort link training.  Running tp_dp_set_rate() before
tp_dp_set_lanes() or skipping the A3 teardown after a reset avoids this.

>  	if (opts->dp.set_voltages)
>  		tp_dp_set_voltages(tp_data, link, &opts->dp);
> =20
> +	/* Restart the link after reconfiguration if it was already running */
> +	if (phy->power_count && run_needed)
> +		ret =3D tp_dp_run(tp_data, link);
> +
>  	return ret;
>  }

[Severity: Medium]
Does tp_phy_configure() work when called with set_rate while
phy->power_count is 0?

After tp_dp_phy_init(), active lane bits in DPTX PHY_RESET are 1 while
link->lnk_rst and tp_data->phy_rst are still asserted.  tp_dp_set_rate()
still runs and polls PHY_PMA_XCVR_POWER_STATE_ACK and PHY_PMA_CMN_CTRL2
while the PHY is in reset, timing out with -ETIMEDOUT.

When phy->power_count is 0, reprogramming the PLL directly with
tp_dp_update_pll_freq() without the live PMA handshakes avoids this.

> @@ -1505,46 +1507,65 @@ static int tp_phy_on(struct phy *phy)
>  	u16 val;
>  	int ret;
> =20
> -	if (tp_data->already_configured) {
> -		/* Give 5ms to 10ms delay for the PIPE clock to be stable */
> -		usleep_range(5000, 10000);
> -		return 0;
> -	}
> -
> -	if (tp_data->nb_links =3D=3D 1) {
> -		/* Take the PHY lane group out of reset */
> -		reset_control_deassert(link->lnk_rst);
> +	guard(mutex)(&tp_data->lock);
> =20
> +	if (tp_data->nb_phy_on =3D=3D 0) {
>  		/* Take the PHY out of reset */
>  		ret =3D reset_control_deassert(tp_data->phy_rst);
>  		if (ret)
>  			return ret;
>  	}
> =20
> +	/* Take the PHY lane group out of reset */
> +	ret =3D reset_control_deassert(link->lnk_rst);
> +	if (ret)
> +		goto failed;
> +
>  	/*
>  	 * Wait for cmn_ready assertion
>  	 * PHY_PMA_CMN_CTRL1[0] =3D=3D 1
>  	 */
>  	ret =3D read_poll_timeout(tp_reg_read, val, val & 1, 1000, PLL_LOCK_TIM=
EOUT, false,
>  				&tp_data->reg_phy_pma_common_cdb, PHY_PMA_CMN_CTRL1);
> -	if (ret) {
> +	if (ret < 0) {
>  		dev_err(tp_data->dev, "Timeout waiting for CMN ready\n");
> -		return ret;
> +		goto failed;
> +	}
> +
> +	if (tp_data->already_configured) {
> +		/* Give 5ms to 10ms delay for the PIPE clock to be stable */
> +		usleep_range(5000, 10000);
> +		goto started;
>  	}

[ ... ]

> +started:
> +	tp_data->nb_phy_on++;
>  	return 0;
> +
> +failed:
> +	reset_control_assert(link->lnk_rst);
> +	if (tp_data->nb_phy_on =3D=3D 0)
> +		reset_control_assert(tp_data->phy_rst);
> +
> +	return ret;
>  }

[Severity: Low]
This isn't a bug, but tp_phy_on() introduces both guard(mutex) and
goto-based error handling in the same function, which goes against the
cleanup.h convention.  Using explicit mutex_lock()/mutex_unlock() or
moving the locked body into a helper would avoid mixing the two styles.

> @@ -1553,112 +1574,79 @@ static int tp_phy_off(struct phy *phy)
>  	struct tp_data *tp_data =3D dev_get_drvdata(phy->dev.parent);
>  	int ret;
> =20
> -	if (tp_data->nb_links !=3D 1)
> -		return 0;
> +	guard(mutex)(&tp_data->lock);
> =20
> -	ret =3D reset_control_assert(tp_data->phy_rst);
> +	ret =3D reset_control_assert(link->lnk_rst);
>  	if (ret)
>  		return ret;
> =20
> -	return reset_control_assert(link->lnk_rst);
> +	if (tp_data->nb_phy_on =3D=3D 1) {
> +		ret =3D reset_control_assert(tp_data->phy_rst);
> +		if (ret)
> +			return ret;
> +	}

[Severity: High]
Won't asserting link->lnk_rst and tp_data->phy_rst when
tp_data->already_configured is true break pre-configured SERDES links?

nb_phy_on only counts links powered on by Linux, so powering off the last
Linux link on a shared TI K3 SERDES asserts phy_rst (driving phy_reset_n
low across all lanes) and tears down active remote-core links.  tp_phy_on()
likewise deasserts both resets before checking already_configured.

Even without a remote core, tp_phy_off() leaves already_configured set, so
a later tp_phy_on() jumps to started and skips tp_dp_run() and
PHY_PCS_ISO_LINK_CTRL polling after the reset.

> +
> +	tp_data->nb_phy_on--;
> +	return 0;
>  }

[Severity: Medium]
If reset_control_assert(tp_data->phy_rst) fails when nb_phy_on is 1, does
tp_phy_off() leave link->lnk_rst asserted while software still treats the
link as powered on?

Returning the error skips both decrementing nb_phy_on and decrementing
phy->power_count in phy_power_off(), without rolling back the earlier
reset_control_assert(link->lnk_rst).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-phy-cadenc=
e-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com?part=3D15
