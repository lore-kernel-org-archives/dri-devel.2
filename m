Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9EDD606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 17:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gOp4yQ7V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6EFA4112CCD;
	Thu, 10 Dec 2026 17:11:48 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 322BF112CAF
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 17:11:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E01474108E;
 Thu, 10 Dec 2026 17:11:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AC2D1F0092B;
 Thu, 10 Dec 2026 17:11:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796922702;
 bh=fnjzUUxZTtoJNlt8fZozWHZ0Yz90bMKlhxIM9kRHt4s=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gOp4yQ7V+FmD5mV07WGC2hUINNKyJGszPpQiKOf0J8CVscLRc8iPDCJ5GZpjzwNlX
 7QErwZjFn1UFYhoJKRcsXxHNrs6eDzC8CBEMI7kVtFgrtIygDgTfv4lVqbqjrGBJu7
 HwTr+4Bfh1L//FRDoyJtZ3kCa/nqjCggkX4K9oLZg8dcAJdiiF9cNLUSVsZp9eXOEX
 1nBrOJrrtYzAitc0+h6MJlbvDhiLZyOcL+hOk5P6pEdFz1Vnqi3ZP9vd51qBI5sN57
 MdoUWyFeJ+hj7Cq7WJCsCWeXBI3nDYy9l0Ewan+raYQn7+4z/FATaOZ0hOmF1ebiIg
 utnLmWQqBnLyg==
Message-ID: <sashiko-outbox-261713@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 11/21] phy: cadence-torrent: rework subnode parsing
 and lane validation
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-11-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-11-2ccdd4be45dd@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 17:11:41 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] phy: cadence-torrent: integer overflow in tp_set_used_lanes()
  lane check
--

commit a24a9b1238e2c1abd7cd1bbefe12fac6023593e8
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: rework subnode parsing and lane validation

This commit extracts per-subnode PHY setup into tp_add_phy_from_of_subnode(=
),
replaces the total lane count check with available and used lane bitmasks,
moves max_bit_rate into struct tp_link, and maps the DPTX register resource
once when a DP link is present.

> diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cade=
nce/phy-cadence-torrent.c
> index a9cc6fef87c7d..05ebed86c5dbd 100644
> --- a/drivers/phy/cadence/phy-cadence-torrent.c
> +++ b/drivers/phy/cadence/phy-cadence-torrent.c

[ ... ]

> @@ -2544,6 +2540,173 @@ static int cdns_torrent_clk(struct tp_data *tp_da=
ta)
>  	return ret;
>  }
> =20
> +static int tp_set_used_lanes(struct tp_data *tp_data, u32 mlane, u32 num=
_lanes)
> +{
> +	u8 mask_available_lanes;
> +	u8 mask_lanes;
> +
> +	if (((mlane + num_lanes) > MAX_NUM_LANES) || num_lanes =3D=3D 0)
> +		goto invalid_lanes;
> +
> +	mask_lanes =3D GENMASK_U8(mlane + num_lanes - 1, mlane);
> +	mask_available_lanes =3D tp_data->init_data->mask_available_lanes;
> +
> +	if ((mask_lanes & mask_available_lanes) !=3D mask_lanes)
> +		goto invalid_lanes;
> +
> +	if (mask_lanes & tp_data->mask_used_lanes)
> +		goto invalid_lanes;
> +
> +	tp_data->mask_used_lanes |=3D mask_lanes;
> +	return 0;

[Severity: Medium]
Can mlane + num_lanes overflow u32 and bypass the lane validation here?

tp_add_phy_from_of_subnode() passes the u32 devicetree properties reg and
cdns,num-lanes directly to tp_set_used_lanes().  With mlane =3D 2 and
num_lanes =3D 0xffffffff, mlane + num_lanes wraps to 1, GENMASK_U8(0, 2)
evaluates to 0, and both bitmask checks pass.

The truncated u8 values on struct tp_link (mlane =3D 2, num_lanes =3D 255)
then cause out-of-bounds indexing into the 4-element lane register arrays
such as tp_data->reg_tx_lane_cdb[] in tp_phy_init().

Checking mlane >=3D MAX_NUM_LANES || num_lanes =3D=3D 0 ||
num_lanes > MAX_NUM_LANES - mlane avoids the wrap-around.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-phy-cadenc=
e-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com?part=3D11
