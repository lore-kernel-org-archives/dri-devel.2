Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89379606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:49:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YkwpFwo8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D2F1A10EBD6;
	Thu, 10 Dec 2026 16:49:31 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C7BD10EBD6
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 16:49:25 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id CB4384E41939;
 Thu, 10 Dec 2026 16:49:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 7E72A60861;
 Thu, 10 Dec 2026 16:49:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id B795611ED12B8; Thu, 10 Dec 2026 17:49:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796921358; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=l0ij4RIXpVvqF14Ia9LAPwe/CzeqXZK/G21oT0ZibyU=;
 b=YkwpFwo82Od33a/TtavYqH53oHHxad0kgIO5OsbQuw+jHxWze+XvRXuRSdkEd2sMxcozq6
 CkQaRuvHQ6WgciSRfXGgcMAf9P4BTe5wvEgNBx1XD1Vc4qV/K6K5qShZqC606b+fUFOG6J
 fFGupW6AOxcpzB5S792c44rzHhNVsS88JeDLvmmwAn5z5XF8qJg2K+L1Qk/Mkz9EerFup8
 nK1BwtvIsjLbjmN1FKm0j8WEgAb5k7aV6LK+/N+Gr6WyxAdO+vCvjLpbLwyV63XZAyR66I
 CLV6nbAZPSU3Qc3/RRjgCvkvGxLEVzvQarCri1Kz7M1N6mpdnxeTDI6ftV/wuA==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject: Re: [PATCH v3 09/21] phy: cadence-torrent: use link lane count and
 mlane for DP config
Date: Thu, 10 Dec 2026 17:49:14 +0100
Message-ID: <dkdgHliiQ6uHCFdD_hp-4w@bootlin.com>
In-Reply-To: <sashiko-outbox-261626@kernel.org>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-9-2ccdd4be45dd@bootlin.com>
 <sashiko-outbox-261626@kernel.org>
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

On Thursday, December 10, 2026 at 5:40=E2=80=AFPM, sashiko-bot@kernel.org w=
rote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] phy: cadence-torrent: unlocked num_lanes read in
>   cdns_torrent_phy_probe()
> --
>=20
> commit 65157df11dfad0b222469fa6a4bd77da08644b89
> Author: Benjamin Robin <benjamin.robin@bootlin.com>
>=20
> phy: cadence-torrent: use link lane count and mlane for DP config
>=20
> This commit splits the Torrent link lane count into max_lanes and a
> runtime-updated num_lanes, validates DP lane configuration against
> max_lanes, and shifts outgoing per-lane DP register accesses by
> link->mlane.
>=20
> > diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/ca=
dence/phy-cadence-torrent.c
> > index 383d834e70ea0..50f5b8442f5f3 100644
> > --- a/drivers/phy/cadence/phy-cadence-torrent.c
> > +++ b/drivers/phy/cadence/phy-cadence-torrent.c
>=20
> [ ... ]
>=20
> > @@ -1315,58 +1318,53 @@ static void cdns_torrent_dp_set_a0_pll(struct t=
p_data *tp_data,
> >  }
> > =20
> >  /* Configure lane count as required. */
> > -static int tp_dp_set_lanes(struct tp_data *tp_data, struct tp_link *li=
nk,
> > -			   struct phy_configure_opts_dp *dp)
> > +static int tp_dp_set_lanes(struct tp_data *tp_data, struct tp_link *li=
nk, u32 num_lanes)
>=20
> [ ... ]
>=20
> > +	/* update the number of used lanes */
> > +	link->num_lanes =3D num_lanes;
>=20
> [Severity: Low]
> Can updating link->num_lanes here race with the dev_dbg() loop at the end
> of cdns_torrent_phy_probe()?
>=20
> Because cdns_torrent_phy_probe() prints tp_data->links[i].num_lanes after
> devm_of_phy_provider_register() has already published the PHY provider,
> the unlocked read can overlap with a consumer calling phy_configure():
>=20
> drivers/phy/cadence/phy-cadence-torrent.c:cdns_torrent_phy_probe() {
> 	...
> 	phy_provider =3D devm_of_phy_provider_register(dev, of_phy_simple_xlate);
> 	...
> 	for (i =3D 0; i < tp_data->nb_links; i++)
> 		dev_dbg(dev, "%s (%d lanes)",
> 			cdns_torrent_get_phy_type(tp_data->links[i].phy_type),
> 			tp_data->links[i].num_lanes);
> }
>=20
> CPU0                                 CPU1
> cdns_torrent_phy_probe()
>   devm_of_phy_provider_register()
>                                      cdns_mhdp_probe()
>                                        ...
>                                          cdns_mhdp_link_training_init()
>                                            phy_configure()
>                                              mutex_lock(&phy->mutex)
>                                              tp_dp_set_lanes()
>                                                link->num_lanes =3D num_la=
nes
>   dev_dbg(..., links[i].num_lanes)
>     <-- data race
>=20
> With fw_devlink=3Doff or fw_devlink=3Dpermissive, a DP consumer such as
> cdns-mhdp8546 can probe and trigger link training before probe returns.
> This causes a KCSAN data race when dynamic debug is enabled and can log
> the reconfigured lane count instead of the probe-time count.
>=20
> Printing tp_data->links[i].max_lanes or moving the dev_dbg() loop before
> devm_of_phy_provider_register() would avoid the race.

This is very theoretical, and it is only a debug message. However, since
the fix is very simple and does not impact anything, I will call
devm_of_phy_provider_register after the dev_dbg() loop.


=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



