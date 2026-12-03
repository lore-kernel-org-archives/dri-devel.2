Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B14606A32C
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 17:05:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=FwBJNeoz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D0EB112AC2;
	Thu,  3 Dec 2026 17:05:12 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B04E3112AC5
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 17:05:05 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 9F31F4E4186C;
 Thu,  3 Dec 2026 17:05:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 5D8C4604C0;
 Thu,  3 Dec 2026 17:05:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6BA7C11EA18F5; Thu, 03 Dec 2026 18:05:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796317502; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=Goj5V9EaYWSaVppV0EGDlHja4StUBieZ2LJ/TgpmNPU=;
 b=FwBJNeozl2QfGiicw+uzWUGgjN0ug/pIZOjkPOgk7y8gLw5/3OEzG8KwTeaPSdF0PTL3PR
 7736c4szOY+nwqRhX3qFrtrM0BuNJ6iqf7o6pLjwonsYAQQe/5zOSJXSsxopD/KWupd+/9
 bU8+OnQ2dXNrnIEqpqr9ZaaFLAfBODtHu3BkOjfUt//3dhrEf7MjJu5dwfWHzxeJMKvAhi
 bNruW5niZGLss6Ibhm6CYOW7u6cQDRHvSWCVZ+wdThfmMejaUpXAqGyTvxeJdu9NDhZPOJ
 AfwFCsvEY1n6WyF8Sge2pCfNnGokNT6K+ttNUhPRggo5tKAHOHID8nLhpn5Lig==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject: Re: [PATCH v2 20/22] phy: cadence-torrent: rework suspend/resume to
 restore link config
Date: Thu, 03 Dec 2026 18:04:59 +0100
Message-ID: <LOe-Ji7lQYOB1SJj4z1VMQ@bootlin.com>
In-Reply-To: <sashiko-outbox-246111@kernel.org>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
 <20261202-phy-cadence-torrent-ng-v2-20-0b493387347b@bootlin.com>
 <sashiko-outbox-246111@kernel.org>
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wednesday, December 2, 2026 at 4:34=E2=80=AFPM, sashiko-bot@kernel.org w=
rote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] phy: cadence-torrent: uninitialized rst_asserted breaks
>   resume reset state
> - [Medium] phy: cadence-torrent: incomplete reset and link restoration
>   in tp_resume_noirq()
> --
>=20
> commit a2bcc09aba1dcb8fcf52a6ca3d4a6b96ba68afa6
> Author: Benjamin Robin <benjamin.robin@bootlin.com>
>=20
> phy: cadence-torrent: rework suspend/resume to restore link config
>=20
> This commit reworks suspend and resume to track per-link reset state, keep
> reference clocks enabled across suspend when links remain powered on, and
> re-program the PHY on resume when its configuration was lost.
>=20
> > diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/ca=
dence/phy-cadence-torrent.c
> > index 02e3c91316d56..7c4c20b005a95 100644
> > --- a/drivers/phy/cadence/phy-cadence-torrent.c
> > +++ b/drivers/phy/cadence/phy-cadence-torrent.c
> > @@ -348,6 +348,7 @@ struct tp_link {
> >  	u8 num_lanes;
> >  	u8 max_lanes;
> >  	u16 bit_rate; /* in Mb/s */
> > +	bool rst_asserted;
> >  	enum cdns_torrent_ssc_mode ssc_mode;
> >  };
>=20
> [Severity: Medium]
> Should link->rst_asserted be initialized when each link is set up at probe
> time?
>=20
> cdns_torrent_phy_probe() zero-allocates tp_data via devm_kzalloc_obj(), so
> link->rst_asserted starts as false for all links even though unpowered
> links remain in reset until tp_phy_on() is called.  In a multi-link setup
> where one link is powered on (nb_phy_on > 0) and another link has never
> been powered on, a state-losing suspend and resume takes the
> restore_resets path in tp_resume_noirq() and sees !link->rst_asserted on
> the never-powered link, deasserting link->lnk_rst on an unpowered link.

In v3 when already_configured is false, all reset lines are asserted before
configuring the torrent PHY. So it should initialize this variable in this
case.

When already_configured is true, we should assume that the reset lines
are deasserted. So the default value should be OK.

> Also, if link->rst_asserted is initialized to true at probe time when
> !tp_data->already_configured, note that the tp_data->already_configured
> early return in tp_phy_on() increments nb_phy_on without calling
> tp_control_link_reset(link, false), so rst_asserted needs to reflect
> whether the link was already out of reset.

In v3 the reset lines are deasserted unconditionally in tp_phy_on(),
so even if already_configured is true.

>=20
> [ ... ]
>=20
> > @@ -2994,51 +3010,80 @@ static int tp_refclk_driver_resume(struct tp_da=
ta *tp_data)
> > =20
> >  static int tp_suspend_noirq(struct device *dev)
> >  {
> > +	int ret =3D 0;
> >  	struct tp_data *tp_data =3D dev_get_drvdata(dev);
> > -	int i;
> > =20
> >  	tp_refclk_driver_suspend(tp_data);
> > =20
> > -	reset_control_assert(tp_data->phy_rst);
> > -	reset_control_assert(tp_data->apb_rst);
> > -	for (i =3D 0; i < tp_data->nb_links; i++)
> > -		reset_control_assert(tp_data->links[i].lnk_rst);
> > -
> >  	tp_data->already_configured =3D false;
> > -	tp_ref_clks_uninit(tp_data);
> > +	if (!tp_data->nb_phy_on) {
> > +		tp_ref_clks_uninit(tp_data);
> > +		ret =3D reset_control_assert(tp_data->apb_rst);
> > +	}
> > =20
> > -	return 0;
> > +	return ret;
> >  }
> > =20
> >  static int tp_resume_noirq(struct device *dev)
> >  {
> > +	int ret;
> > +	bool config_needed =3D false;
> > +	bool restore_resets =3D false;
> >  	struct tp_data *tp_data =3D dev_get_drvdata(dev);
> > -	int node =3D tp_data->nb_links;
> > -	int ret, i;
> > =20
> > -	ret =3D tp_refclk_driver_resume(tp_data);
> > +	/* Enable APB unconditionally */
> > +	ret =3D reset_control_deassert(tp_data->apb_rst);
> >  	if (ret)
> >  		return ret;
> > =20
> > +	ret =3D tp_refclk_driver_resume(tp_data);
> > +	if (ret)
> > +		goto failed;
> > +
> >  	ret =3D tp_ref_clks_init(tp_data);
> >  	if (ret)
> > -		return ret;
> > +		goto failed;
> > =20
> > -	/* Enable APB */
> > -	reset_control_deassert(tp_data->apb_rst);
> > +	/* Check if we have lost the configuration */
> > +	if (!tp_data->nb_phy_on) {
> > +		/* All the links are in reset, and the torrent PHY is in reset */
> > +		config_needed =3D true;
> > =20
> > -	ret =3D tp_configure_links(tp_data);
> > -	if (ret)
> > -		goto put_lnk_rst;
> > +	} else if (!tp_is_already_configured(tp_data)) {
> > +		/* First put all the links in reset, and the PHY in reset */
> > +		for (u8 i =3D 0; i < tp_data->nb_links; ++i)
> > +			reset_control_assert(tp_data->links[i].lnk_rst);
> > +
> > +		reset_control_assert(tp_data->phy_rst);
> > +		config_needed =3D true;
> > +		restore_resets =3D true;
> > +	}
> > +
> > +	if (config_needed) {
> > +		ret =3D tp_configure_links(tp_data);
> > +		if (ret)
> > +			goto failed;
> > +	}
> > +
> > +	if (restore_resets) {
> > +		/* Restore resets in previous state */
> > +		reset_control_deassert(tp_data->phy_rst);
> > +
> > +		for (u8 i =3D 0; i < tp_data->nb_links; ++i) {
> > +			struct tp_link *link =3D &tp_data->links[i];
> > +
> > +			if (!link->rst_asserted)
> > +				reset_control_deassert(link->lnk_rst);
> > +		}
> > +	}
>=20
> [Severity: Medium]
> Does the restore_resets path in tp_resume_noirq() leave active links
> uninitialized after deasserting phy_rst and lnk_rst?
>=20
> When nb_phy_on > 0 and the PHY lost its configuration during suspend,
> restore_resets only deasserts phy_rst and link->lnk_rst.  Unlike
> tp_phy_init() and tp_phy_on(), it does not wait for PHY_PMA_CMN_CTRL1[0]
> (CMN ready), re-run tp_dp_phy_init() and tp_dp_run() for active TYPE_DP
> links, or poll PHY_PCS_ISO_LINK_CTRL for active TYPE_PCIE and TYPE_USB
> links, leaving consumers that keep the PHY powered across suspend (such as
> cdns-mhdp8546) with an unstarted link.

This might be an issue. In v3, for each link that has a power count and
which is not in reset, will wait for the link to be "started".
=20
> In addition, when the PHY was pre-configured by the bootloader at probe
> time (tp_data->already_configured =3D=3D true) and nb_phy_on =3D=3D 0 at =
suspend,
> tp_suspend_noirq() clears already_configured without asserting phy_rst or
> lnk_rst.  On resume, the !tp_data->nb_phy_on branch assumes all links and
> the PHY are already in reset and runs tp_configure_links() while the
> resets are still deasserted.

This might be an issue. This will be addressed in v3. The resume logic
will be reworked to reconfigure the registers when the torrent PHY was
in reset, or if all PHY are OFF, or if the configuration was lost.
Before writing the register config, the reset will be asserted, then
the reset state will be restored.


=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



