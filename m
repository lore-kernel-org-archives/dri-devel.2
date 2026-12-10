Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C13606A329
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:39:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Yt0V2hss
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF8F7112C70;
	Thu, 10 Dec 2026 16:39:39 +0000 (UTC)
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de
 [185.203.200.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2EF80112C70
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 16:39:33 +0000 (UTC)
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de
 [IPv6:2a0a:edc0:0:900:1d::4e])
 (Authenticated sender: pza@pengutronix.de)
 by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 8942920013F;
 Thu, 10 Dec 2026 17:39:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
 s=20260414; t=1796920767;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=iUSrvYl0fVHXEVVHc7fx0Gf2XtivroujnZg4ekDwQuo=;
 b=Yt0V2hssflOvmZYCavY433DbRpFDMtZW0YAsPpLOphGcW5zrzwn3H0Xv1Z5abXwDyV4z3C
 sso0rw4o3rmLeLVpTSaB/D1obQ2BiLqv09CK1NsLVv8c9mZ5G13x22pWkfJYYPAxDZs/wf
 ug5V7z0YrMq9X3W0gVZ5JSi/hE4TQ1k7DVRkeuu5+5OR1s/SsF6LKlkyoRXbXNM7Qq8F6C
 aNBntI7QiAh3MwmXm6ansO0VePi9XYsOws6iIspye0LZomrx07x0YgBayc9fe6/pkgoA85
 rHD0KXsnWJwKO/y324tBpiD9iWXPBPK6AAxLtl0WXM9z5CD70WTL34675WWodQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de; 
 s=20260414; t=1796920767;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=iUSrvYl0fVHXEVVHc7fx0Gf2XtivroujnZg4ekDwQuo=;
 b=fn9ispQbnNbUnPQlzSIPRscIwHr4/VYbHeUVvpRDm7jkcGdZmIJIvdFVLEOeKOXTYq15zp
 3JelAYs7ILzPQpbw4r3qfm2fbDw1IIcUEPQ/AOscJKjEDRC1iH4/F43Wh321fmuEeubl2Y
 FYYNyyk5EFgtt5g3sFK3xVyl3Us90M30rm77nXeGCfmFhfO0KItdmL6LTz9QfRs1c7Ojyl
 nfIipo0wDSJmJgLNV05o92NxpPnpG4k8Nj+1Oa+I1SbqwzY0+v76/LSYiGP8XlS2OJJ/HX
 cKMXxH1xLU7fpe0mHKq74HbpEXp1VXdSMIlRr8wppoCAAT6QixNhacFE5ENbIQ==
ARC-Authentication-Results: i=1; ORIGINATING;
 auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796920767; a=rsa-sha256;
 cv=none;
 b=fwAnVmzgtSp5tu0owuGXJhpFP5gsPde4YUS6Qvyi+vtr9bOoP77xG3oJwgBtLzB/9da13y
 makcioecb2ezKzMQQtmzAvYue8XnLLugoNNbFSiv22nDFpCFDoufcpBmxNP4GpFeqfg0Lc
 qBq3DQnfSse+CLwnoijtauItXiCbK186cp2U1jYaznIhIPlgkIW3v8KUV5EmT2d2PHVKyB
 LScDmK2DiWeNWJ3z+nh2hoAAZz3D7WgdeNlUhAU3m+Oaw06lII0L+emmDyv0rG22h/WLB9
 dhUeiWdIlw6JOuVQkgphw1lmQ66fEDGbCnN6nMh8DY5Zs+r/TOpWv9WlCnnNTQ==
Message-ID: <a8949d00f80fbd3ecce46d83f8b4542b6b497bb6.camel@pengutronix.de>
Subject: Re: [PATCH v3 12/21] phy: cadence-torrent: store clock and reset
 handles only on success
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Benjamin Robin <benjamin.robin@bootlin.com>, Nishanth Menon <nm@ti.com>,
 Vignesh Raghavendra	 <vigneshr@ti.com>, Tero Kristo <kristo@kernel.org>,
 Rob Herring <robh@kernel.org>,  Krzysztof Kozlowski	 <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Siddharth Vadapalli	
 <s-vadapalli@ti.com>, Andrew Davis <afd@ti.com>, Andrzej Hajda	
 <andrzej.hajda@intel.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Robert Foss <rfoss@kernel.org>, Laurent Pinchart
 <Laurent.pinchart@ideasonboard.com>, Jonas Karlman	 <jonas@kwiboo.se>,
 Jernej Skrabec <jernej.skrabec@gmail.com>, Luca Ceresoli	
 <luca.ceresoli@bootlin.com>, Maarten Lankhorst	
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Vinod Koul	 <vkoul@kernel.org>, Manivannan
 Sadhasivam <mani@kernel.org>, Swapnil Jakhade	 <sjakhade@cadence.com>,
 Milind Parab <mparab@cadence.com>
Cc: thomas.petazzoni@bootlin.com, Abhash Kumar Jha <a-kumar2@ti.com>, Thomas
 Richard <thomas.richard@bootlin.com>, Gregory CLEMENT
 <gregory.clement@bootlin.com>,  =?ISO-8859-1?Q?Th=E9o?= Lebrun	
 <theo.lebrun@bootlin.com>, Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-phy@lists.infradead.org
Date: Thu, 10 Dec 2026 17:39:27 +0100
In-Reply-To: <_ao7WgY_SiibppvX0AKGQg@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-12-2ccdd4be45dd@bootlin.com>
 <0174bdcc48395c8365acaebda66e65ce240dcb8f.camel@pengutronix.de>
 <_ao7WgY_SiibppvX0AKGQg@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Do, 2026-12-10 at 16:33 +0100, Benjamin Robin wrote:
> On Thursday, December 10, 2026 at 4:20=E2=80=AFPM, Philipp Zabel wrote:
> > On Do, 2026-12-10 at 15:57 +0100, Benjamin Robin wrote:
> > > Retrieve clock and reset handles into local variables in tp_of_get_cl=
k()
> > > and tp_of_get_reset(), and store them in tp_data only after a success=
ful
> > > lookup. A failed lookup then leaves the corresponding zero-initialize=
d
> > > field NULL instead of storing an error pointer, simplifying subsequen=
t
> > > error handling.
> > >=20
> > > No functional change intended.
> > >=20
> > > Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
> > > ---
> > >  drivers/phy/cadence/phy-cadence-torrent.c | 42 +++++++++++++++++----=
----------
> > >  1 file changed, 23 insertions(+), 19 deletions(-)
> > >=20
> > > diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/=
cadence/phy-cadence-torrent.c
> > > index 05ebed86c5db..62fc47e15de7 100644
> > > --- a/drivers/phy/cadence/phy-cadence-torrent.c
> > > +++ b/drivers/phy/cadence/phy-cadence-torrent.c
> > > @@ -2422,38 +2422,42 @@ static int tp_clk_register(struct tp_data *tp=
_data)
> > >  static int tp_of_get_reset(struct tp_data *tp_data)
> > >  {
> > >  	struct device *dev =3D tp_data->dev;
> > > +	struct reset_control *rst;
> > > =20
> > > -	tp_data->phy_rst =3D devm_reset_control_get_exclusive_by_index(dev,=
 0);
> > > -	if (IS_ERR(tp_data->phy_rst)) {
> > > -		dev_err(dev, "%s: failed to get reset\n",
> > > -			dev->of_node->full_name);
> > > -		return PTR_ERR(tp_data->phy_rst);
> > > +	rst =3D devm_reset_control_get_exclusive_by_index(dev, 0);
> >=20
> > Is there a reason this reset control is not requested by its name
> > "torrent_reset"?
>=20
> Hello, yes, it is simply for compatibility reasons. In most device
> trees, the reset has no name since it is the only reset. Only the device
> trees with "torrent_reset" and "torrent_apb" resets have names specified.

Makes sense, thanks. Could you replace this with:

	rst =3D devm_reset_control_get_exclusive(dev, NULL);

? It maps to the same call:

	__devm_reset_control_get(dev, NULL, 0, RESET_CONTROL_EXCLUSIVE);

I'd like to remove the _by_index() API once all users are moved away
from it.

regards
Philipp
