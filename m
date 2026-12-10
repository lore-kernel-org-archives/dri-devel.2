Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7629A606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:20:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=e2eDRlrD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DC09D10ECCD;
	Thu, 10 Dec 2026 15:20:50 +0000 (UTC)
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de
 [185.203.200.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B87A510ECCD
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:20:44 +0000 (UTC)
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de
 [IPv6:2a0a:edc0:0:900:1d::4e])
 (Authenticated sender: pza@pengutronix.de)
 by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 56B8F20128A;
 Thu, 10 Dec 2026 16:20:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
 s=20260414; t=1796916039;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=xs8NRWVEAU2pLLD5aNx5b0u7mXayMLTjswrWtDMqtPM=;
 b=e2eDRlrD8+Mu+ttNYRUWhthTx4l786bHHq1fjUlP/pjC3qmx+CTDCoonvkItiQ2e7UrkOG
 /JtljuHuNqlXOJkpqb5R/ss+wov/ECXP8TY7JtfoxDm0lIIQh0aFp2mjxs8nKVX83RuWhX
 6igk2QkrPAJeoQncHKDKt0HYuDoIQFZu9XZy2KQ4VKF4TaSHRghPFWeMd5luTkY2aODgh+
 eFa92LpsTRfDaz6HK+80GhiKv02wWV8xx6jt1+ze5pXhJJYY/qHL986/+tWOEcpnzpNmAx
 EFD+Q1ltMEzBQIiAkYb63RYPRtXP0kq9Zc787NUfTMcBhfZxtt36BEsphnkF+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de; 
 s=20260414; t=1796916039;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=xs8NRWVEAU2pLLD5aNx5b0u7mXayMLTjswrWtDMqtPM=;
 b=NELR9257ETeRyQYYPOvT7q1p9XTsy03InSew2IGYDYBgVvwp5bzA7vhhtuoK8lNEcLt+vF
 ezIlaANGrUU+cX3TaIQKbJQB8MWdgGq06Ao6+vyz3vQ85kCBL/iL5A5RUoVz+55vThWs2z
 vzX4C7BaZtKbC28Bj0RK2IqppAfNreUAR3BHp2okl2+hxF4e2P8z2QmcoiPMWHMQ+jqa3m
 AT+ULn/2FtOmcapM9JqxQtx3xZC6bhkd2e3e425FvAEx29gr3majZyfts5FOEIa8Ay0jfQ
 aE1tSddpal6MuOaOb2hOo5SOyJQ2KZV4ZZYBJMX1RMSSwXM0CnP/rnlpY48/Mw==
ARC-Authentication-Results: i=1; ORIGINATING;
 auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796916039; a=rsa-sha256;
 cv=none;
 b=BltxtZ3bzA3Ssr9ubCqgjIhpf6QBjy049+gmam0lge3qhKh4aEedNy3h9BofQii+VxfifO
 5fJfLZd/Ko1kzaqfENFe4FcUgIpLp0u+5TqXpZVyGdRHmn+vS9iYgC8/IWvcJ7U/AMUqq9
 d8bNW4qkjnCxT593K2ruHDgtwyDlqmnXoZkMADTAgRHRKTtJ08RT8UYazy3yJl44soX1Ix
 hza/j5Wi2qGsI4ZshSxYx6iD1rTKPplz2tDG5kzIRkUQ8jxFdLusiBZIptbUYatEGmjrME
 Fz2Cj44Kjy2G7bY9mRTZ2hNblP7av5h01hEdo1jSeTE6cUEWvFrfNFROE3lviQ==
Message-ID: <0174bdcc48395c8365acaebda66e65ce240dcb8f.camel@pengutronix.de>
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
Date: Thu, 10 Dec 2026 16:20:36 +0100
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-12-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-12-2ccdd4be45dd@bootlin.com>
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

On Do, 2026-12-10 at 15:57 +0100, Benjamin Robin wrote:
> Retrieve clock and reset handles into local variables in tp_of_get_clk()
> and tp_of_get_reset(), and store them in tp_data only after a successful
> lookup. A failed lookup then leaves the corresponding zero-initialized
> field NULL instead of storing an error pointer, simplifying subsequent
> error handling.
>=20
> No functional change intended.
>=20
> Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
> ---
>  drivers/phy/cadence/phy-cadence-torrent.c | 42 +++++++++++++++++--------=
------
>  1 file changed, 23 insertions(+), 19 deletions(-)
>=20
> diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cade=
nce/phy-cadence-torrent.c
> index 05ebed86c5db..62fc47e15de7 100644
> --- a/drivers/phy/cadence/phy-cadence-torrent.c
> +++ b/drivers/phy/cadence/phy-cadence-torrent.c
> @@ -2422,38 +2422,42 @@ static int tp_clk_register(struct tp_data *tp_dat=
a)
>  static int tp_of_get_reset(struct tp_data *tp_data)
>  {
>  	struct device *dev =3D tp_data->dev;
> +	struct reset_control *rst;
> =20
> -	tp_data->phy_rst =3D devm_reset_control_get_exclusive_by_index(dev, 0);
> -	if (IS_ERR(tp_data->phy_rst)) {
> -		dev_err(dev, "%s: failed to get reset\n",
> -			dev->of_node->full_name);
> -		return PTR_ERR(tp_data->phy_rst);
> +	rst =3D devm_reset_control_get_exclusive_by_index(dev, 0);

Is there a reason this reset control is not requested by its name
"torrent_reset"?

regards
Philipp
