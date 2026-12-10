Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A36FB606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=VSV4Vor9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1357C10ECA0;
	Thu, 10 Dec 2026 15:20:48 +0000 (UTC)
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de
 [185.203.200.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3174B10ECA0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:20:41 +0000 (UTC)
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de
 [IPv6:2a0a:edc0:0:900:1d::4e])
 (Authenticated sender: pza@pengutronix.de)
 by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 1A303205B8A;
 Thu, 10 Dec 2026 16:20:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
 s=20260414; t=1796916035;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=RpoZSkL1zP4BaRuNcGMPSdsbwBS/m6GHYbWig/2+Tdg=;
 b=VSV4Vor9lyNskyOVqC4anebtQeZPehhvxUhzy91VdKs46W3b/pSQLTFtCxoyfzViGOmSgw
 6dEB2UEVSKKDm8MAVCBnRPhr9bJP2SRoDATBxVLzEXsqm+7HBiY25HRD1YKZi0Y/8WZWSG
 nCVJP5ilqvZ9EPnw6qsbTb6lhbWShJbSp0eNj1Xj9b7QKLiEIbuPhJWRuj1w1hOnTVHxtq
 QkvUxIsea1bfxXYXIU8kSSh0Y6evDoE2m4PdFpig6NEu2e/xxpOisa9w8jbstvn2WoMGp4
 ztQWL3+G4mReVPxhbuo38zJ7AxOts2bBhjY2gUXhqA9Q7x76zyJvWWYr6LWBRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de; 
 s=20260414; t=1796916035;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=RpoZSkL1zP4BaRuNcGMPSdsbwBS/m6GHYbWig/2+Tdg=;
 b=GObv+dEPnV/6/jxrhEx8LrxCcJdXmr0tk7YXI+4pugfCgnp+ug2njQ/7FOLxIC4KeANGeU
 Bq6NUlLg0lTdvNpgLZDmSOArTUX/S23muhuiAReeTu2m9KqKu9wqDBpaWvExA4Shf/2Ncx
 ZyOdSH3TycBw3+8vt4GXMEmwjlBGCofwqvcDSxnEyDsHJIEeCVumQpQW6H6O0y6jXtyVTn
 B2amba7PHMHxkL8eKOZcqFsMIPn1IOTlAjO7G9fvMCqmQlcoEGP2iwWsAAmQbhLNXEg9fQ
 YzWPs9gv9iWEgCt/0too/B1IznZ3zavX4mKPJpltQ46jDBTjZQKxaow93lch/A==
ARC-Authentication-Results: i=1; ORIGINATING;
 auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796916035; a=rsa-sha256;
 cv=none;
 b=XV+v6FBmDKKIeIvfxP9FDXX0lhCv+rOz/tIRX/HuwtbMs3h5TSrYbEqMTJPrJwfktlMiJr
 sqRbtodW+5Um/sEEKIiLom5MSk9MYPwv1Jbdq1c73lKFiRDwqE03SD9EObL+bzka134aUE
 VzwgOWYUSNpy47BLX7ZPDA1fp/PACTob4OiT4pheyx3jMzWnj5uUtN4wnlZ3p98QLKs0A5
 BOrUSeryoPwRNasBnmkPd4NMI3EwRIRS6wyHOp/AV1J27PGxfyTe4umRa7Gw8goowLRIqN
 JOTj9bU+ewq+ruAo0tNsoWsC3FnRCwOwsutIsNYlgxMT2GviP88z4rPRFJ6LJQ==
Message-ID: <a18488183e9999a060568a07a8e87ba178319716.camel@pengutronix.de>
Subject: Re: [PATCH v3 05/21] phy: cadence-torrent: rename symbols to
 prepare for rewrite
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
Date: Thu, 10 Dec 2026 16:20:34 +0100
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-5-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-5-2ccdd4be45dd@bootlin.com>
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
> Prepare for the Torrent PHY driver rewrite by shortening and
> standardizing names and grouping related helpers. In particular, shorten
> the `cdns_torrent_` prefix to `tp_` (for "Torrent PHY"), rename the
> PHY state pointer from `cdns_phy` to `tp_data`, and rename the per-link
> instance pointer from `inst` to `link`.
>=20
> Move clock-provider, reset, power management, port configuration and
> DisplayPort helpers into functional groups to make subsequent changes
> easier to follow.
>=20
> No functional change intended.
>=20
> Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
> ---
>  drivers/phy/cadence/phy-cadence-torrent.c | 1131 ++++++++++++++---------=
------
>  1 file changed, 565 insertions(+), 566 deletions(-)
>=20
> diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cade=
nce/phy-cadence-torrent.c
> index 42d60102c0f8..6f4a3579b056 100644
> --- a/drivers/phy/cadence/phy-cadence-torrent.c
> +++ b/drivers/phy/cadence/phy-cadence-torrent.c
[...]
> @@ -344,17 +372,17 @@ enum cdns_torrent_ssc_mode {
>  			CDNS_TORRENT_KEY(CLK_ANY, CLK_ANY, \
>  					 (link0), (link1), ANY_SSC)
> =20
> -struct cdns_torrent_inst {
> +struct tp_link {
>  	struct phy *phy;
> -	u32 mlane;
> +	struct reset_control *lnk_rst;
>  	enum cdns_torrent_phy_type phy_type;
> +	u32 mlane;
>  	u32 num_lanes;
> -	struct reset_control *lnk_rst;
>  	enum cdns_torrent_ssc_mode ssc_mode;
>  };
> =20

What is this reordering for? The commit message doesn't say.

regards
Philipp
