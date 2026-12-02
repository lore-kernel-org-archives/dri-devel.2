Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73572606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 15:37:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=loeD3Scc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D83FC112258;
	Wed,  2 Dec 2026 15:37:35 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 854261122F3
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 15:37:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2D34841371;
 Wed,  2 Dec 2026 15:37:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48A8A1F00925;
 Wed,  2 Dec 2026 15:37:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796225848;
 bh=b0KLj/mHp8CFMP89ybdE/d340mwioMWq5I2pR7L5flA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=loeD3Scct8oKsTS/0TL95L9ddQHh0E4Ll2kBGW/oym6X8BrE1fwvVOeMPey8cofzK
 JaQG1I2XgJbCIpjHULSPpB82nG9hy460sFJ6eLBu827aevxh7s0c+KHtcK7O0GKYZE
 BgIBKfEN+p599rfh2Nhlmrjd7HQ3MW518L876ILKJim4yFqSdJnGA+ivb2ZANrVv27
 NYlRgiOlheTztIlx4bZBDr/YQLgCRKXwdvU6yn1APGuySCk+sxsoXBKOya26UqemlW
 1uJpr+QzKCUnfF49O4tKI41LgjWa4eVlQ258ljBFSV+Nc2BmlpLGZBbnf7F15rLh95
 MB6Yu7jltE/Fw==
Message-ID: <sashiko-outbox-246115@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 17/22] phy: cadence-torrent: unify link configuration
 in the probe
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261202-phy-cadence-torrent-ng-v2-17-0b493387347b@bootlin.com>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
 <20261202-phy-cadence-torrent-ng-v2-17-0b493387347b@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 15:37:27 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] phy: cadence-torrent: missing return statement in
  tp_configure_links()
- [High] phy: cadence-torrent: A3 power-state timeout in
  tp_dp_set_rate()
- [Medium] phy: cadence-torrent: tp_phy_off() leaves PHY in reset when
  already_configured
--

commit d9682d304dc8f77ceb7780c5aacc3465f1589265
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: unify link configuration in the probe

This commit moves PHY register configuration for both single-link and
multi-link setups into probe and resume, and moves reset and DisplayPort
link startup handling into the PHY power_on and power_off callbacks.

> diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cade=
nce/phy-cadence-torrent.c
> index 9a2621fb3ac74..3b4d52ee7a531 100644
> --- a/drivers/phy/cadence/phy-cadence-torrent.c
> +++ b/drivers/phy/cadence/phy-cadence-torrent.c
[ ... ]
> @@ -1065,6 +1089,13 @@ static int tp_dptx_set_power_state(const struct tp=
_data *tp_data, u32 mlane, u32
>  		mask |=3D PMA_XCVR_POWER_STATE_REQ_LN_MASK << PHY_POWER_STATE_LN(mlane=
 + i);
>  	}
> =20
> +	/* Do not got to power state A3 if already off */
> +	if (powerstate =3D=3D POWERSTATE_A3) {
> +		read_val =3D tp_reg_dptx_read(tp_data, PHY_PMA_XCVR_POWER_STATE_ACK);
> +		if ((read_val & mask) =3D=3D 0)
> +			return 0;
> +	}
> +
>  	/* Set power state A<n>. */
>  	tp_reg_dptx_write(tp_data, PHY_PMA_XCVR_POWER_STATE_REQ, value);
[ ... ]
> @@ -1353,55 +1368,29 @@ static int tp_dp_set_lanes(struct tp_data *tp_dat=
a, struct tp_link *link, u32 nu
>  	/* update the number of used lanes */
>  	link->num_lanes =3D num_lanes;
[ ... ]
>  }
> =20
>  /* Configure link rate as required. */
>  static int tp_dp_set_rate(struct tp_data *tp_data, struct tp_link *link,
> -			  struct phy_configure_opts_dp *dp)
> +			  const struct phy_configure_opts_dp *dp)
>  {
>  	int ret;
> =20
> -	ret =3D tp_dptx_set_power_state(tp_data, link->mlane, link->num_lanes, =
POWERSTATE_A3);
> +	ret =3D tp_dptx_set_power_state(tp_data, link->mlane, link->max_lanes, =
POWERSTATE_A3);
>  	if (ret)
>  		return ret;

[Severity: High]
Will tp_dptx_set_power_state() time out waiting for POWERSTATE_A3 when a
running DisplayPort link uses fewer than link->max_lanes lanes?

tp_dp_set_lanes() holds unused lanes (link->num_lanes .. link->max_lanes - =
1)
in reset with PHY_PMA_XCVR_PLLCLK_EN cleared, and tp_dp_run() only brings
up link->num_lanes lanes to POWERSTATE_A0.  When tp_dp_set_rate() passes
link->max_lanes on an active link, the active lanes have non-zero bits in
PHY_PMA_XCVR_POWER_STATE_ACK, so the early return in
tp_dptx_set_power_state() is not taken.  readl_poll_timeout() then waits
for all link->max_lanes lanes to acknowledge POWERSTATE_A3 (0x08), which
unused lanes held in reset never do, failing link rate changes for 1-lane
or 2-lane configs on a 4-lane PHY with -ETIMEDOUT.

Also, when tp_phy_configure() is called on a running link with both
set_lanes and set_rate set, tp_dp_set_lanes() runs first and clears
PHY_PMA_XCVR_PLLCLK_EN on all lanes and puts newly disabled lanes into
reset before tp_dp_set_rate() requests POWERSTATE_A3.

[ ... ]

> @@ -1479,46 +1476,65 @@ static int tp_phy_on(struct phy *phy)
>  	u16 val;
>  	int ret;
> =20
> +	guard(mutex)(&tp_data->lock);
> +
>  	if (tp_data->already_configured) {
>  		/* Give 5ms to 10ms delay for the PIPE clock to be stable */
>  		usleep_range(5000, 10000);
> +		tp_data->nb_phy_on++;
>  		return 0;
>  	}
[ ... ]
>  static int tp_phy_off(struct phy *phy)
> @@ -1527,112 +1543,79 @@ static int tp_phy_off(struct phy *phy)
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
> +
> +	tp_data->nb_phy_on--;
> +	return 0;
>  }

[Severity: Medium]
If tp_data->already_configured is true, does a runtime phy_power_off()
followed by phy_power_on() leave the PHY held in reset?

tp_phy_off() unconditionally asserts link->lnk_rst and tp_data->phy_rst,
but tp_phy_on() returns early when tp_data->already_configured is set
without deasserting either reset (and probe skipped tp_ref_clks_init() and
tp_configure_links()).

[ ... ]

> +static int tp_configure_links(struct tp_data *tp_data)
> +{
> +	int ret;
> +
> +	if (tp_data->nb_links > 1)
> +		ret =3D cdns_torrent_phy_configure_multilink(tp_data);
> +	else
> +		ret =3D tp_configure_single_link(tp_data, &tp_data->links[0]);
> +
>  	if (ret)
>  		return ret;
> =20
> -	return 0;
> +	/*
> +	 * PHY PMA registers configuration functions
> +	 * Initialize PHY with max supported link rate, without SSC.
> +	 */
> +	for (u8 i =3D 0; i < tp_data->nb_links; ++i) {
> +		struct tp_link *link =3D &tp_data->links[i];
> +
> +		if (link->phy_type =3D=3D TYPE_DP)
> +			tp_dp_update_pll_freq(tp_data, link, link->max_bit_rate, false);
> +	}
>  }

[Severity: High]
Does tp_configure_links() fall off the end without returning 0 on the
success path?

This breaks bisection by failing the build with -Werror=3Dreturn-type until
commit "phy: cadence-torrent: rewrite Torrent PHY driver" later in the
series adds the return statement.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202-phy-cadenc=
e-torrent-ng-v2-0-0b493387347b@bootlin.com?part=3D17
