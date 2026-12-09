Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C9F8606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 08:38:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OgCm5THG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ECF97112018;
	Wed,  9 Dec 2026 08:38:16 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 669F7112018
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 08:38:11 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id C44FAC08C9F;
 Wed,  9 Dec 2026 08:38:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B5892601DE;
 Wed,  9 Dec 2026 08:38:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id B2DB911ED065C; Wed, 09 Dec 2026 09:37:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796805486; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=fmZnETiT83F3SLxybP33JVY+t4St0MdXDGlDVPLWKhQ=;
 b=OgCm5THGQiwMFALrHn6fsV1Uz+z+2Qh7iQ+flTR9+l65b9Ej/cRWblxOFOalFBjNHy5Alv
 iysC57HIZFq0vr1S230jMv9MQ7adULmy/HQdSnW9aZldPk3xoFM2qxT0IAZvui1au1m+Gq
 nDINftGCXzTb7hHpIUhxz+eIF6R6Di0OP5Jhb6xRY2NTVyoj9g6ors2XaaAkN1s5CKuApT
 fiE4EG00hXtzsTwmKqdiM6Ja0XO5LYtm+YE92vSwA27XspA2N5eVHLQbr4oa/n33uzSPN6
 AwBWYzFlFkU5OkiyNGLKZkP+rD4GxTMAj5rjaQ+vtogn+8hkOWy+bgK3XU/jSQ==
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
 linux-phy@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 03/22] dt-bindings: phy: cadence-torrent: make cdns,
 num-lanes optional again
Date: Wed, 09 Dec 2026 09:37:55 +0100
Message-ID: <vu8NViMlRySeCKjr0_25CQ@bootlin.com>
In-Reply-To: <20261208171801.GA972052-robh@kernel.org>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
 <20261202-phy-cadence-torrent-ng-v2-3-0b493387347b@bootlin.com>
 <20261208171801.GA972052-robh@kernel.org>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tuesday, December 8, 2026 at 6:18=E2=80=AFPM, Rob Herring wrote:
> On Wed, Dec 02, 2026 at 04:08:48PM +0100, Benjamin Robin wrote:
> > Make the cdns,num-lanes property optional again by defaulting to 4 lanes
> > when it is absent from the PHY node, restoring the behavior before it
> > was made mandatory in a previous commit.
>=20
> Why?

I am confused. Because you clearly confirmed to go that way:
https://lore.kernel.org/all/20261201205904.GA3870511-robh@kernel.org/

Or do you mean that the commit message should be improved?
=20
> > Fixes: 074e99153594 ("dt-bindings: phy: cadence-torrent: Update Torrent=
 PHY bindings for generic use")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
> > ---
> >  Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml | 1 -
> >  1 file changed, 1 deletion(-)
> >=20
> > diff --git a/Documentation/devicetree/bindings/phy/phy-cadence-torrent.=
yaml b/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml
> > index 9af39b33646a..827f76e5edba 100644
> > --- a/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml
> > +++ b/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml
> > @@ -129,7 +129,6 @@ patternProperties:
> >        - resets
> >        - "#phy-cells"
> >        - cdns,phy-type
> > -      - cdns,num-lanes
> > =20
> >      additionalProperties: false
> > =20
> >=20
>=20


=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



