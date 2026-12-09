Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1287606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 10:29:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=hl0jU4uR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2011D10E665;
	Wed,  9 Dec 2026 10:29:43 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E486E10E665
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 10:29:36 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 1D1604E41925;
 Wed,  9 Dec 2026 10:29:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id DF578601DE;
 Wed,  9 Dec 2026 10:29:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 609C711ED0617; Wed, 09 Dec 2026 11:29:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796812172; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=aIUizm6ad3fvTxl1g3kFREjnfkHjyOHFZnTZ2oy8CgI=;
 b=hl0jU4uROLzo8ndHnUqA4TmzNdO8wsLLzTgDQ0i1JAr74CC4HMN7jZ9JBhslSn5yIWAvYj
 cB2V2Rn3z7Y2Acv4GcZXpL2sTLXGxaf9mb27WTx+3LaNj2mZsbVC5iS46T3LddZejeD63x
 ZaexO9Og4zulPGDLCYvZ/0DelPqzFz1haO+o0uwc6xCmvELpxg7NcawnmyQ3Y1Vui0/BRh
 uXfyLz2XyQn1MjaCpHB7KMksZvhGzpLGEx89HvGnGbNfwkNYX79Cdeiyx02I9qfP0JrPX/
 Ip8JOE9RXbESLTLTFKgQMqh0fqH+Mxqa1Y6YB51LGJ+95pmGMaQnnwYkWesJfA==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: Rob Herring <robh@kernel.org>
Cc: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>,
 Tero Kristo <kristo@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Siddharth Vadapalli <s-vadapalli@ti.com>, 
 Andrew Davis <afd@ti.com>, Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Swapnil Jakhade <sjakhade@cadence.com>, Yuti Amonkar <yamonkar@cadence.com>,
 Philipp Zabel <p.zabel@pengutronix.de>, thomas.petazzoni@bootlin.com,
 Chintan Vankar <c-vankar@ti.com>, Abhash Kumar Jha <a-kumar2@ti.com>,
 Thomas Richard <thomas.richard@bootlin.com>,
 Gregory CLEMENT <gregory.clement@bootlin.com>,
 =?UTF-8?B?VGjDqW8=?= Lebrun <theo.lebrun@bootlin.com>,
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org
Subject: Re: [PATCH v2 04/22] dt-bindings: phy: cadence-torrent: add phy-mode
 constants
Date: Wed, 09 Dec 2026 11:29:21 +0100
Message-ID: <XY2ynMXDQVKJL5c-WDXU_Q@bootlin.com>
In-Reply-To: <20261208185500.GA1019618-robh@kernel.org>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
 <20261202-phy-cadence-torrent-ng-v2-4-0b493387347b@bootlin.com>
 <20261208185500.GA1019618-robh@kernel.org>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tuesday, December 8, 2026 at 7:55=E2=80=AFPM, Rob Herring wrote:
> On Wed, Dec 02, 2026 at 04:08:49PM +0100, Benjamin Robin wrote:
> > Add the CDNS_TORRENT_MODE_* constants to
> > `include/dt-bindings/phy/phy-cadence.h`. They are used by the Cadence
> > Torrent PHY driver and referenced by the "cdns,phy-mode" property to
> > select an optional configuration for a given PHY standard.
> >=20
> > The Torrent PHY supports multiple standards (PCIe, USB, SATA, XAUI,
> > SGMII, ...). Some of them expose additional configuration options,
> > each encoded as a bit in "cdns,phy-mode":
> >=20
> > - USB:
> >   CDNS_TORRENT_MODE_USB_IO_11V selects the 1.1 V I/O supply voltage
> >   (instead of 1.2 V), which affects the TX full-swing magnitude
> >   multiplier configuration for the USB TX/RX pad supply.
> >=20
> >   CDNS_TORRENT_MODE_USB_G1 limits the link to SuperSpeed Gen 1 (5 Gb/s)
> >   instead of Gen 2 (10 Gb/s, SuperSpeed+) to reduce power.
> >=20
> > - SATA:
> >   CDNS_TORRENT_MODE_SATA_LP limits the link to SATA Gen 2 (3 Gb/s)
> >   instead of allowing Gen 3 (6 Gb/s), to reduce power.
> >=20
> > - XAUI:
> >   CDNS_TORRENT_MODE_XAUI_LP restricts the link to 1X operation
> >   (3.125 Gb/s lane rate), dropping the 2X rate (6.25 Gb/s), again to
> >   reduce power.
>=20
> Limiting the link speed for power is policy which I don't think should=20
> be in DT. But you may need to limit because a board can't support a=20
> higher speed. We already have 'max-link-speed' for PCIe for example.=20
> It could be reused for other cases possibly. In any case, the need for=20
> this is not Cadence specific.

Thank you for the suggestion.
=20
> >=20
> > - SGMII:
> >   CDNS_TORRENT_MODE_2500_BASEX overclocks the link to 2500BASE-X
> >   (called "SGMII+" in the user guide) instead of 1 Gb/s.
>=20
> Wouldn't 'phy-connection-type =3D "2500base-x"' cover this case? That=20
> property goes in the ethernet controller though. I think generally the=20
> controller needs to know about the speed, so I think that's the right=20
> place for such a property. We just need a way to communicate that to the=
=20
> phy, but that's a Linux problem, not DT.

You are right: for that, I need to implement the set_mode() function for
the PHY registered by the Torrent driver. The initial goal was to
configure it statically, and then add dynamic configuration later (as
explained in the cover letter). However, I agree with you that this is
not the right approach.
So, for now, to keep this series as simple as possible, I will remove
this change from the series and submit it later in a separate series.
The same applies to the 'max-link-speed' property.

=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



