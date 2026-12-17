Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92715606A32E
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 15:14:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=VnZXjRK5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC4A710E073;
	Thu, 17 Dec 2026 15:14:22 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 75DE310E073
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 15:14:16 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 8BB824E419FF;
 Thu, 17 Dec 2026 15:14:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 5E670604ED;
 Thu, 17 Dec 2026 15:14:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 945B1103C1F34; Thu, 17 Dec 2026 16:14:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797520449; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=2a4NqL0tox6XRSX7/EFxUu4qid0zj4TzzPmzp/e4w8Y=;
 b=VnZXjRK5xT/s76enV67ukx+G9MX3XuP3dfT/WX7MTDJBgjAKys41tMHEf58/E388uGbSg4
 qCFr9HrnQ3TWSAgLAbRIt+3BFV5QjYrwHJGEwO5MlRShYr/VWs6TmxYODcn8fvuXr5Ss/+
 oja7vecxfOQA9hYWb7vcd2R+dk5x5ExxK3C7ab+oWcBUm+CcQ0lpEhdzRkZIRMlsuCn/iR
 wXee7JMNph0kuL6ZQnYDuAaUmrmosdZegXsCq+FrqbInBTAtbx2DqEN45BdlFZk1z9IOID
 TEc+AZFWu4ijBfaGjSNOBdBtikUerACZyikkg6R+XE1YOBtwE2ntxH+tq139Og==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject: Re: [PATCH v3 16/21] phy: cadence-torrent: allow config on an
 already-configured DP link
Date: Thu, 17 Dec 2026 16:14:06 +0100
Message-ID: <kArCUN7XTVqGfo0caBNO4w@bootlin.com>
In-Reply-To: <sashiko-outbox-261830@kernel.org>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-16-2ccdd4be45dd@bootlin.com>
 <sashiko-outbox-261830@kernel.org>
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

On Thursday, December 10, 2026 at 7:21=E2=80=AFPM, sashiko-bot@kernel.org w=
rote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] phy: cadence-torrent: unpowered DPTX PHY_RESET read during
>   probe
> - [Medium] phy: cadence-torrent: tp_dp_find_used_lanes() can store
>   invalid num_lanes
> --
>=20
> commit bb1430d76586f3c3bcfa50cb993fa295bcbd3d24
> Author: Benjamin Robin <benjamin.robin@bootlin.com>
>=20
> phy: cadence-torrent: allow config on an already-configured DP link
>=20
> This commit allows DisplayPort phy_configure() calls when the PHY was
> already configured by the bootloader, and recovers the active DP lane
> count from PHY_RESET during probe.
>=20
> > diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/ca=
dence/phy-cadence-torrent.c
> > index 40ebddcce821a..f9ca0d1f6699d 100644
> > --- a/drivers/phy/cadence/phy-cadence-torrent.c
> > +++ b/drivers/phy/cadence/phy-cadence-torrent.c
> > @@ -1338,6 +1338,27 @@ static int tp_dp_verify_config(const struct tp_l=
ink *link,
> >  	return 0;
> >  }
> > =20
> > +static void tp_dp_find_used_lanes(const struct tp_data *tp_data, struc=
t tp_link *link)
> > +{
> > +	u32 mlane =3D link->mlane;
> > +	u32 used_lanes_mask;
> > +	u32 all_lane_mask;
> > +	u32 value;
> > +
> > +	all_lane_mask =3D ((1U << link->max_lanes) - 1) << mlane;
> > +	value =3D tp_reg_dptx_read(tp_data, PHY_RESET);
> > +
> > +	/* only keep the lanes not in reset */
> > +	used_lanes_mask =3D value & all_lane_mask;
> > +
> > +	/* only keep the lanes with Tx differential output not into electrica=
l idle */
> > +	used_lanes_mask &=3D (~(value >> PMA_TX_ELEC_IDLE_SHIFT)) & all_lane_=
mask;
> > +
> > +	/* update the number of used lanes */
> > +	used_lanes_mask >>=3D mlane;
> > +	link->num_lanes =3D __ffs(~used_lanes_mask);
> > +}
>=20
> [Severity: Medium]
> Can tp_dp_find_used_lanes() store an invalid lane count in link->num_lane=
s?
>=20
> tp_is_already_configured() checks the controller-wide PHY_PMA_CMN_CTRL1[0]
> bit, so a multilink SERDES where the bootloader only brought up a non-DP
> link leaves all DP lanes in reset or electrical idle.  __ffs(~0U) then
> overwrites link->num_lanes with 0 (or 3 for partial masks).
>=20
> If the system suspends and resumes before phy_configure() sets lanes,
> tp_dp_phy_init() calls tp_dp_set_lanes(tp_data, link, 0), leaving all DP
> lanes in electrical idle, and tp_dp_run() enables 0 lanes while returning=
 0.

If the bootloader has not configured the DisplayPort link in a multilink
SERDES case, the detected num_lanes will indeed be 0, and the DisplayPort
will remain non-operational after suspend/resume until someone sets the
lane count via phy_configure().
This is expected: if neither the bootloader nor any consumer configured
the link, it cannot work, which is normal.

> In that same multilink case, tp_phy_init() also skips tp_dp_phy_init() wh=
en
> already_configured is true, so PHY_AUX_CTRL and PHY_RESET bit 8 (0x0100) =
are
> never programmed before tp_phy_configure() runs.

There is currently no use case for that. Still, it could become an issue in
the multilink SERDES case where the bootloader configured the other link but
not the DisplayPort one. This series is not going to add support for this
use case to keep it as simple as possible.

> > @@ -2803,6 +2831,9 @@ static int cdns_torrent_phy_probe(struct platform=
_device *pdev)
> >  		ret =3D tp_configure_links(tp_data);
> >  		if (ret)
> >  			goto cleanup;
> > +	} else {
> > +		dev_dbg(dev, "already configured\n");
> > +		tp_init_already_configured_links_opts(tp_data);
> >  	}
>=20
> [Severity: High]
> Is it safe to read PHY_RESET from tp_data->base during
> cdns_torrent_phy_probe()?
>=20
> On TI K3 J721E (arch/arm64/boot/dts/ti/k3-j721e-main.dtsi), dptx_phy at
> 0x0a030a00 sits inside the mhdp/DSS_EDP0 block under exclusive power doma=
in
> k3_pds 151 and clock k3_clks 151 36, separate from serdes_wiz4 (k3_pds 29=
7).
>=20
> cdns_mhdp_probe() calls devm_of_phy_get_by_index() before
> pm_runtime_enable() and pm_runtime_resume_and_get(), so Torrent PHY probe
> must finish while MHDP is still powered off.
>=20
> When tp_is_already_configured() is true because the bootloader initialize=
d a
> sibling non-DP link without powering on MHDP,
> tp_init_already_configured_links_opts() -> tp_dp_find_used_lanes() reads
> PHY_RESET unpowered and unclocked, risking an external abort or bus hang.
>=20
> Deferring the PHY_RESET read to a phy_ops callback, after cdns-mhdp8546 h=
as
> powered on MHDP, would avoid touching the register window during probe.

Indeed this might be an issue. In v4 tp_dp_find_used_lanes() will be called
from tp_phy_init().


=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



