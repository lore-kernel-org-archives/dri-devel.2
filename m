Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7115606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=WMfO9VEv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B0DC112ADC;
	Wed, 16 Dec 2026 16:44:05 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E9420112ADC
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:43:58 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id C3DC84E419EA;
 Wed, 16 Dec 2026 16:43:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 8F69460887;
 Wed, 16 Dec 2026 16:43:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 30D0A103C1C71; Wed, 16 Dec 2026 17:43:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797439435; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=jWB6Xu0nIUFhLvSSBtQSn+S5H6vBeYpxVG/d6Jdhgfo=;
 b=WMfO9VEvj4uleE1oLlLuWUWEdj1FXnI46X7fF5otAnMGpOcRh3euz+1x0TKq5bVV9SGSnW
 jQaXjEmDYaJv1Qt1PcSwkkncBfNnWBX9o8G4Gx/V95fEGlXEOD8T+I0XvZUvKIvi5Za3yX
 ZFOJOcKBm16VG1tgMJOsZ6qPxjTOWd2EQexLkBFhIL44FXV/ejmgE9N5ZE+Zn0UcR+lEbU
 j2A8SSJ3J4bGTh4tNdlAafwm8ZF07knKjYKUU3G2IBCU1QV47BXVOfopuQO7KuXN3wuqar
 uDd5IUkbrzeVtzOgy08k+RrihWckUTql8ufaX7VL8udfT0o0lJF81+RXfgB5og==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject: Re: [PATCH v3 15/21] phy: cadence-torrent: unify link configuration
 in the probe
Date: Wed, 16 Dec 2026 17:43:52 +0100
Message-ID: <eDVOSQJDT0OzFbf_4_L9xw@bootlin.com>
In-Reply-To: <sashiko-outbox-261802@kernel.org>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-15-2ccdd4be45dd@bootlin.com>
 <sashiko-outbox-261802@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Last-TLS-Session-Version: TLSv1.3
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thursday, December 10, 2026 at 7:03=E2=80=AFPM, sashiko-bot@kernel.org w=
rote:
> phy: cadence-torrent: unify link configuration in the probe
>=20
> This commit moves single-link PHY register configuration from phy_init()
> into probe and resume via tp_configure_links(), restricts reset handling
> to tp_phy_on() and tp_phy_off() using a mutex-protected nb_phy_on counter,
> and reworks DisplayPort bring-up so tp_dp_run() runs from phy_power_on()
> and active reconfigurations.
>=20
> > diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/ca=
dence/phy-cadence-torrent.c
> > index 2c8971388688b..40ebddcce821a 100644
> > --- a/drivers/phy/cadence/phy-cadence-torrent.c
> > +++ b/drivers/phy/cadence/phy-cadence-torrent.c
>=20
> [ ... ]
>=20
> > @@ -1069,15 +1108,25 @@ static int tp_dptx_set_power_state(const struct=
 tp_data *tp_data, u32 mlane, u32
> >  		break;
> >  	}
> > =20
> > +	/* Do not got to power state A3 if the associated lanes are in reset =
*/
> > +	reset_msk =3D 0x0F;
> > +	if (powerstate =3D=3D POWERSTATE_A3)
> > +		reset_msk &=3D tp_reg_dptx_read(tp_data, PHY_RESET);
> > +
> >  	/* Select values of registers and mask, depending on enabled lane cou=
nt. */
> >  	for (u32 i =3D 0; i < num_lanes; ++i) {
> > -		value |=3D value_part << PHY_POWER_STATE_LN(mlane + i);
> > +		if (reset_msk & BIT(mlane + i))
> > +			value |=3D value_part << PHY_POWER_STATE_LN(mlane + i);
> >  		mask |=3D PMA_XCVR_POWER_STATE_REQ_LN_MASK << PHY_POWER_STATE_LN(mla=
ne + i);
> >  	}
> > =20
> >  	/* Set power state A<n>. */
> >  	tp_reg_dptx_write(tp_data, PHY_PMA_XCVR_POWER_STATE_REQ, value);
> > =20
> > +	/* If not power state change was requested */
> > +	if (!value)
> > +		return 0;
> > +
> >  	/* Wait, until PHY acknowledges power state completion. */
> >  	addr =3D tp_data->base + PHY_PMA_XCVR_POWER_STATE_ACK;
> >  	ret =3D readl_poll_timeout(addr, read_val, (read_val & mask) =3D=3D v=
alue, 0,
>=20
> [Severity: Medium]
> Should the mask update also be inside the if (reset_msk & BIT(mlane + i))
> block?

No, it should not be.

> tp_dp_set_rate() now passes link->max_lanes here.  When link->num_lanes is
> less than link->max_lanes, lanes held in reset in PHY_RESET are omitted
> from value, but mask still includes them.  readl_poll_timeout() then
> requires PHY_PMA_XCVR_POWER_STATE_ACK to read 0 on those skipped lanes,
> which would time out with -ETIMEDOUT if a reset lane reports non-zero bit=
s.

When a lane is in reset, the associated bit in PHY_PMA_XCVR_POWER_STATE_ACK
is equal to 0. So this is not a bug, this is intended, and was tested.

> > @@ -1460,25 +1454,28 @@ static void tp_dp_set_voltages(const struct tp_=
data *tp_data, const struct tp_li
> > =20
> >  static int tp_phy_configure(struct phy *phy, union phy_configure_opts =
*opts)
> >  {
> > -	struct tp_link *link =3D phy_get_drvdata(phy);
> >  	struct tp_data *tp_data =3D dev_get_drvdata(phy->dev.parent);
> > +	struct tp_link *link =3D phy_get_drvdata(phy);
> > +	bool run_needed =3D false;
> >  	int ret;
> > =20
> > +	guard(mutex)(&tp_data->lock);
> > +
> >  	if (tp_data->already_configured)
> >  		return 0;
> > =20
> > +	if (link->phy_type !=3D TYPE_DP)
> > +		return -EINVAL;
> > +
> >  	ret =3D tp_dp_verify_config(link, &opts->dp);
> >  	if (ret) {
> >  		dev_err(&phy->dev, "invalid params for phy configure\n");
> >  		return ret;
> >  	}
> > =20
> > -	if (opts->dp.set_lanes) {
> > -		ret =3D tp_dp_set_lanes(tp_data, link, opts->dp.lanes);
> > -		if (ret) {
> > -			dev_err(&phy->dev, "tp_dp_set_lanes failed\n");
> > -			return ret;
> > -		}
> > +	if (opts->dp.set_lanes && opts->dp.lanes !=3D link->num_lanes) {
> > +		tp_dp_set_lanes(tp_data, link, opts->dp.lanes);
> > +		run_needed =3D true;
> >  	}
> > =20
> >  	/* ignore rate configuration if the reference clock frequency is unkn=
own
> > @@ -1487,14 +1484,19 @@ static int tp_phy_configure(struct phy *phy, un=
ion phy_configure_opts *opts)
> >  	if (opts->dp.set_rate && tp_data->ref_clks_initialized) {
> >  		ret =3D tp_dp_set_rate(tp_data, link, &opts->dp);
> >  		if (ret) {
> > -			dev_err(&phy->dev, "tp_dp_set_rate failed\n");
> > +			dev_err(&phy->dev, "Set rate failed\n");
> >  			return ret;
> >  		}
> > +		run_needed =3D true;
> >  	}
>=20
> [Severity: High]
> Can tp_dp_set_rate() succeed right after tp_dp_set_lanes() resets the
> lanes and clears PHY_PMA_XCVR_PLLCLK_EN?
>=20
> cdns_mhdp_link_training_init() sets both set_lanes and set_rate in a
> single phy_configure() call.  When the lane count changes,
> tp_dp_set_lanes() now resets the lanes, leaves active PHY_RESET bits at 1,
> and clears PHY_PMA_XCVR_PLLCLK_EN without waiting for PHY_PMA_CMN_READY.

This change was clearly intended. The lanes are restarted in tp_dp_run(),
which enable the PLL back and wait for PHY_PMA_CMN_READY.
=20
> tp_dp_set_rate() then requests POWERSTATE_A3 on those freshly reset,
> unclocked lanes and times out polling PHY_PMA_XCVR_POWER_STATE_ACK,
> breaking DisplayPort link training.  Running tp_dp_set_rate() before
> tp_dp_set_lanes() or skipping the A3 teardown after a reset avoids this.

When POWERSTATE_A3 is requested, we first check whether the lanes are in
reset. If they are, there is no need to go to POWERSTATE_A3, and this
part is skipped.
This remarks looks wrong. This was properly tested on hardware.
Maybe you are confused by PHY_RESET bits. If the associated lane bit is
equal to 0, then the lane is in reset, when the bit is equal to 1 the
lane is no longer in reset.

> [Severity: Medium]
> Does tp_phy_configure() work when called with set_rate while
> phy->power_count is 0?
>
> After tp_dp_phy_init(), active lane bits in DPTX PHY_RESET are 1 while
> link->lnk_rst and tp_data->phy_rst are still asserted.  tp_dp_set_rate()
> still runs and polls PHY_PMA_XCVR_POWER_STATE_ACK and PHY_PMA_CMN_CTRL2
> while the PHY is in reset, timing out with -ETIMEDOUT.
>=20
> When phy->power_count is 0, reprogramming the PLL directly with
> tp_dp_update_pll_freq() without the live PMA handshakes avoids this.

Indeed, that part currently does not work.

This will not be fixed in this commit in v4, but in a later commit of the
series after commit "rework suspend/resume to restore link config" which
provide the `rst_asserted` field which is a better check that relying on
phy->power_count value.

This should not be an issue since the only consumer of that DisplayPort
phy is cdns-mhdp8546 and the phy_power_on() is realized before calling
phy_configure().


> [Severity: Low]
> This isn't a bug, but tp_phy_on() introduces both guard(mutex) and
> goto-based error handling in the same function, which goes against the
> cleanup.h convention.  Using explicit mutex_lock()/mutex_unlock() or
> moving the locked body into a helper would avoid mixing the two styles.

In v4 tp_phy_on() will be refactored to prevent mixing guard(mutex)
and goto-based error handling.

> > @@ -1553,112 +1574,79 @@ static int tp_phy_off(struct phy *phy)
> >  	struct tp_data *tp_data =3D dev_get_drvdata(phy->dev.parent);
> >  	int ret;
> > =20
> > -	if (tp_data->nb_links !=3D 1)
> > -		return 0;
> > +	guard(mutex)(&tp_data->lock);
> > =20
> > -	ret =3D reset_control_assert(tp_data->phy_rst);
> > +	ret =3D reset_control_assert(link->lnk_rst);
> >  	if (ret)
> >  		return ret;
> > =20
> > -	return reset_control_assert(link->lnk_rst);
> > +	if (tp_data->nb_phy_on =3D=3D 1) {
> > +		ret =3D reset_control_assert(tp_data->phy_rst);
> > +		if (ret)
> > +			return ret;
> > +	}
>=20
> [Severity: High]
> Won't asserting link->lnk_rst and tp_data->phy_rst when
> tp_data->already_configured is true break pre-configured SERDES links?

Asserting the reset does not un-configure the torrent PHY. All the
registers keep their configuration.

> nb_phy_on only counts links powered on by Linux, so powering off the last
> Linux link on a shared TI K3 SERDES asserts phy_rst (driving phy_reset_n
> low across all lanes) and tears down active remote-core links.  tp_phy_on=
()
> likewise deasserts both resets before checking already_configured.

`nb_phy_on` is also incremented in tp_phy_on() if the phy is already
configured. phy_power_off() cannot be called if phy_power_on() was
not previously called.
I really do not understand this remarks, which looks wrong.

> Even without a remote core, tp_phy_off() leaves already_configured set, so
> a later tp_phy_on() jumps to started and skips tp_dp_run() and
> PHY_PCS_ISO_LINK_CTRL polling after the reset.

Indeed this could be an issue. In v4, the already_configured flag will
be cleared in tp_phy_off().
=20
> > +
> > +	tp_data->nb_phy_on--;
> > +	return 0;
> >  }
>=20
> [Severity: Medium]
> If reset_control_assert(tp_data->phy_rst) fails when nb_phy_on is 1, does
> tp_phy_off() leave link->lnk_rst asserted while software still treats the
> link as powered on?
>=20
> Returning the error skips both decrementing nb_phy_on and decrementing
> phy->power_count in phy_power_off(), without rolling back the earlier
> reset_control_assert(link->lnk_rst).

Rolling back the link reset action is not that simple. Yes the link is
going to be "broken" after this, but I prefer to keep the code as simple
as possible. A later phy_power_off() might successfully put everything in
reset.

> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-phy-cade=
nce-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com?part=3D15

=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



