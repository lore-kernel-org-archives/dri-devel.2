Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C484E606A331
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 17:01:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CF0tiGZw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 35215112B0E;
	Wed, 16 Dec 2026 17:01:45 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E93A5112B27
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 17:01:37 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 5AF724E419EC;
 Wed, 16 Dec 2026 17:01:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 21C0E60887;
 Wed, 16 Dec 2026 17:01:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id CA925103C1F9F; Wed, 16 Dec 2026 18:01:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797440493; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=Qy/pGK8CIk/A7d2YtnRr+44U/3KBmtOgtKtYOp+MMcY=;
 b=CF0tiGZwHWkUI9imjcoTJThMw/U1Asl6G/VEKLPB2s/bTIx5407HgD9oxM2P1UbWVUT/P8
 LJekl/56u8CgKhAEtkTaSeshLXFjtBGe2I8LUTQf8K4+TrThVKNPDXS6X+Yx33W3xA6GZZ
 oirsPkj+KZYkq9OyN+BDv1pk+d3bpMVvF/2gAzGCOmSryzAdQePtSoHVybQ2wFDrg6yOci
 kV2OgvtNAGm3ouJrHWuOS+eZkwgS29WA7wGp/2aPbDEqMcx7s9MwcwbMXO1tS9JPsKO63F
 agsi0LU1EcgaULHDWD3Li7V3n4OASrHMJXM1CBVF7UcCSAQe3X0a+Em9H1eJUQ==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>,
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, Andrew Davis <afd@ti.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Swapnil Jakhade <sjakhade@cadence.com>, Milind Parab <mparab@cadence.com>,
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: thomas.petazzoni@bootlin.com, Abhash Kumar Jha <a-kumar2@ti.com>,
 Thomas Richard <thomas.richard@bootlin.com>,
 Gregory CLEMENT <gregory.clement@bootlin.com>,
 =?UTF-8?B?VGjDqW8=?= Lebrun <theo.lebrun@bootlin.com>,
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org
Subject: Re: [PATCH v3 12/21] phy: cadence-torrent: store clock and reset
 handles only on success
Date: Wed, 16 Dec 2026 18:01:19 +0100
Message-ID: <q4AqVlWFShyPT7omRhD7xg@bootlin.com>
In-Reply-To: <a8949d00f80fbd3ecce46d83f8b4542b6b497bb6.camel@pengutronix.de>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <_ao7WgY_SiibppvX0AKGQg@bootlin.com>
 <a8949d00f80fbd3ecce46d83f8b4542b6b497bb6.camel@pengutronix.de>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thursday, December 10, 2026 at 5:39=E2=80=AFPM, Philipp Zabel wrote:
> On Do, 2026-12-10 at 16:33 +0100, Benjamin Robin wrote:
> > On Thursday, December 10, 2026 at 4:20=E2=80=AFPM, Philipp Zabel wrote:
> > > On Do, 2026-12-10 at 15:57 +0100, Benjamin Robin wrote:
> > > > Retrieve clock and reset handles into local variables in tp_of_get_=
clk()
> > > > and tp_of_get_reset(), and store them in tp_data only after a succe=
ssful
> > > > lookup. A failed lookup then leaves the corresponding zero-initiali=
zed
> > > > field NULL instead of storing an error pointer, simplifying subsequ=
ent
> > > > error handling.
> > > >=20
> > > > No functional change intended.
> > > >=20
> > > > Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
> > > > ---
> > > >  drivers/phy/cadence/phy-cadence-torrent.c | 42 +++++++++++++++++--=
=2D-----------
> > > >  1 file changed, 23 insertions(+), 19 deletions(-)
> > > >=20
> > > > diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/ph=
y/cadence/phy-cadence-torrent.c
> > > > index 05ebed86c5db..62fc47e15de7 100644
> > > > --- a/drivers/phy/cadence/phy-cadence-torrent.c
> > > > +++ b/drivers/phy/cadence/phy-cadence-torrent.c
> > > > @@ -2422,38 +2422,42 @@ static int tp_clk_register(struct tp_data *=
tp_data)
> > > >  static int tp_of_get_reset(struct tp_data *tp_data)
> > > >  {
> > > >  	struct device *dev =3D tp_data->dev;
> > > > +	struct reset_control *rst;
> > > > =20
> > > > -	tp_data->phy_rst =3D devm_reset_control_get_exclusive_by_index(de=
v, 0);
> > > > -	if (IS_ERR(tp_data->phy_rst)) {
> > > > -		dev_err(dev, "%s: failed to get reset\n",
> > > > -			dev->of_node->full_name);
> > > > -		return PTR_ERR(tp_data->phy_rst);
> > > > +	rst =3D devm_reset_control_get_exclusive_by_index(dev, 0);
> > >=20
> > > Is there a reason this reset control is not requested by its name
> > > "torrent_reset"?
> >=20
> > Hello, yes, it is simply for compatibility reasons. In most device
> > trees, the reset has no name since it is the only reset. Only the device
> > trees with "torrent_reset" and "torrent_apb" resets have names specifie=
d.
>=20
> Makes sense, thanks. Could you replace this with:
>=20
> 	rst =3D devm_reset_control_get_exclusive(dev, NULL);
>=20
> ? It maps to the same call:
>=20
> 	__devm_reset_control_get(dev, NULL, 0, RESET_CONTROL_EXCLUSIVE);
>=20
> I'd like to remove the _by_index() API once all users are moved away
> from it.

I may have spoken too soon: I was convinced that `reset-names` was
optional in the past.

In v5.10, commit 4feac940ec14 ("dt-bindings: phy: cdns,torrent-phy: add
reset-names") made reset-names a required property, and every Torrent PHY
node in the upstream device trees, all added after this commit, declares
the "torrent_reset" reset.

So I will get the reset by name in v4 since it is cleaner and it is not
going to break any user.

=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



