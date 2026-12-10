Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44203606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:51:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UTvYWL83
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B1D8F10ED46;
	Thu, 10 Dec 2026 15:51:37 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A221710ED4B
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:51:30 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 739391A1A17;
 Thu, 10 Dec 2026 15:51:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 3F01E60861;
 Thu, 10 Dec 2026 15:51:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id E314911ED1308; Thu, 10 Dec 2026 16:51:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796917884; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=dLX+9yNCwFxvLg5EgVhNLrdPUslQy08/B2FcMmb78DM=;
 b=UTvYWL83ut6M+0qHxIiVpuQqNqED48mXNnRJrUx7LrSAhjFs+yxaD2rWM3VhxVskX4Xiyf
 iZBG1qJu8dUPsHLcpjpooPj6/Wzd/vjHSh4wUm4+m1Dla/a3DDz/JSO9cDywXC6/KJVMtn
 sUlL5nNkGYh/kOXwvCvtMjvKSQnmCp94LGAfQ9F/qQDmyeSSDEqlsk03ks91ZSYRLcG4j/
 bBEljf7He9uoaZDYzukH8CBuNUJJYBFiOCOvC7A1GIGn7txmc1/2FHCiHqYIvvaseOSqCk
 9yWE1qBmF1Vw3QzFHCbJjuVd6nE0QSGYBD+UUdVUhMjh4ZfMwW2EvNUmPEklbg==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject: Re: [PATCH v3 04/21] phy: cadence-torrent: make cdns,
 num-lanes optional again
Date: Thu, 10 Dec 2026 16:51:20 +0100
Message-ID: <Oqh6ETkOTXio9kf5qDUYcw@bootlin.com>
In-Reply-To: <sashiko-outbox-261493@kernel.org>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-4-2ccdd4be45dd@bootlin.com>
 <sashiko-outbox-261493@kernel.org>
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thursday, December 10, 2026 at 4:44=E2=80=AFPM, sashiko-bot@kernel.org w=
rote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] phy: cadence-torrent: default lane count mismatch with
>   phy-j721e-wiz
> --
>=20
> commit 345dc54b5c3b846fd86a89b42471274ef5825065
> Author: Benjamin Robin <benjamin.robin@bootlin.com>
>=20
> phy: cadence-torrent: make cdns,num-lanes optional again
>=20
> This commit restores the default of 4 lanes when a Torrent PHY child node
> omits the cdns,num-lanes property, instead of failing probe with -EINVAL.
>=20
> > diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/ca=
dence/phy-cadence-torrent.c
> > index 1e178aa2ffd76..42d60102c0f8c 100644
> > --- a/drivers/phy/cadence/phy-cadence-torrent.c
> > +++ b/drivers/phy/cadence/phy-cadence-torrent.c
>=20
> [ ... ]
>=20
> > @@ -3033,13 +3034,8 @@ static int cdns_torrent_phy_probe(struct platfor=
m_device *pdev)
> >  			goto put_child;
> >  		}
> > =20
> > -		if (of_property_read_u32(child, "cdns,num-lanes",
> > -					 &cdns_phy->phys[node].num_lanes)) {
> > -			dev_err(dev, "%s: No \"cdns,num-lanes\"-property.\n",
> > -				child->full_name);
> > -			ret =3D -EINVAL;
> > -			goto put_child;
> > -		}
> > +		cdns_phy->phys[node].num_lanes =3D DEFAULT_NUM_LANES;
> > +		of_property_read_u32(child, "cdns,num-lanes", &cdns_phy->phys[node].=
num_lanes);
> > =20
> >  		total_num_lanes +=3D cdns_phy->phys[node].num_lanes;
>=20
> [Severity: Medium]
> Does restoring the 4-lane default here leave a mismatch with
> wiz_get_lane_phy_types() in drivers/phy/ti/phy-j721e-wiz.c?
>=20
> On TI K3 platforms using ti,j721e-serdes-10g or ti,j7200-serdes-10g wrapp=
ed
> by phy-j721e-wiz, wiz_get_lane_phy_types() reads the same cdns,num-lanes
> property on the child serdes subnode but defaults num_lanes to 1:
>=20
> drivers/phy/ti/phy-j721e-wiz.c:wiz_get_lane_phy_types() {
> 	...
> 	for_each_child_of_node_scoped(serdes, subnode) {
> 		u32 reg, num_lanes =3D 1, phy_type =3D PHY_NONE;
> 		...
> 		of_property_read_u32(subnode, "cdns,num-lanes", &num_lanes);
> 		...
> 		for (i =3D reg; i < reg + num_lanes; i++) {
> 			wiz->master_lane_num[i] =3D reg;
> 			wiz->lane_phy_type[i] =3D phy_type;
> 		}
> 	}
> }
>=20
> When a device tree omits cdns,num-lanes on a 4-lane Torrent subnode,
> cdns_torrent_phy_probe() configures all 4 lanes while
> wiz->lane_phy_type[1..3] stay PHY_NONE.  As a result, wiz_mode_select()
> and wiz_phy_reset_deassert() misconfigure lanes 1..3, breaking multi-lane.

I agree that 1 lane (instead of 4 lanes) would be a better default.
However, I cannot break compatibility: before v5.9, the default value
was 4 lanes. If someone has an "old" device tree that is missing
`cdns,num-lanes`, they expect it to default to 4 lanes.

This commit just restore the behavior pre-v5.9

=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



