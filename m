Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CDD3606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 17:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gtv+uWep
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DDDDA10FB86;
	Tue, 22 Dec 2026 17:07:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B168210FB7D
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 17:07:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 79DEF40539;
 Tue, 22 Dec 2026 17:07:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0B891F000D9;
 Tue, 22 Dec 2026 17:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797959272;
 bh=yEaeZMVF8kurZj8W7/xnE/rU5/bOm7oQ4JstWNdlmuc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Gtv+uWepyp4U9nnfWW61SjAgbB12memUjNIaesl/Ya3I/LfX9EbSwZxtsycA/S1Yx
 /Gz+14ypX30SEWErW1MKetmCjON24a06ltdm1h5QPcLD1r7K5fGWZs68pcMNvlOSO/
 C3yjdJsbgEy5Am+KIoL5N9K6b30fupuh82zCpmyXunOqRUIOnZkGw2Hue66ZZEsNJZ
 uJqEiJhRc/HZJIFYOjuhwJTeeXfEw1h5UB/t4tLzvLBhMZXrPqsIx9NVO1xTO4AYMV
 A6n2I3mBCQarLti1th8IkyfRAN1u+8eqQEY7K92GU+sodEnEDRSElR/nG9mPQ5sp7V
 XLyd6tPunLs1Q==
Message-ID: <sashiko-outbox-284677@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 04/22] phy: cadence-torrent: make cdns,num-lanes
 optional again
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261222-phy-cadence-torrent-ng-v4-4-5319a401a2e0@bootlin.com>
References: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
 <20261222-phy-cadence-torrent-ng-v4-4-5319a401a2e0@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 17:07:51 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] phy: cadence-torrent: default num-lanes mismatches
  wiz_get_lane_phy_types()
--

commit 7a11d6d472e6aec0e50feec4d55732caab709967
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: make cdns,num-lanes optional again

This commit restores the default of four lanes in cdns_torrent_phy_probe()
when a PHY child node omits the cdns,num-lanes property instead of failing
probe with -EINVAL.

> diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cade=
nce/phy-cadence-torrent.c
> index 1e178aa2ffd76..42d60102c0f8c 100644
> --- a/drivers/phy/cadence/phy-cadence-torrent.c
> +++ b/drivers/phy/cadence/phy-cadence-torrent.c

[ ... ]

> @@ -3033,13 +3034,8 @@ static int cdns_torrent_phy_probe(struct platform_=
device *pdev)
>  			goto put_child;
>  		}
> =20
> -		if (of_property_read_u32(child, "cdns,num-lanes",
> -					 &cdns_phy->phys[node].num_lanes)) {
> -			dev_err(dev, "%s: No \"cdns,num-lanes\"-property.\n",
> -				child->full_name);
> -			ret =3D -EINVAL;
> -			goto put_child;
> -		}
> +		cdns_phy->phys[node].num_lanes =3D DEFAULT_NUM_LANES;
> +		of_property_read_u32(child, "cdns,num-lanes", &cdns_phy->phys[node].nu=
m_lanes);
> =20
>  		total_num_lanes +=3D cdns_phy->phys[node].num_lanes;

[Severity: Medium]
Does defaulting to 4 lanes here mismatch wiz_get_lane_phy_types() in
drivers/phy/ti/phy-j721e-wiz.c?

On TI K3 platforms using phy-j721e-wiz as the wrapper around a Torrent
SERDES, wiz_get_lane_phy_types() still defaults to 1 lane when
cdns,num-lanes is omitted:

drivers/phy/ti/phy-j721e-wiz.c:wiz_get_lane_phy_types() {
    ...
	for_each_child_of_node_scoped(serdes, subnode) {
		u32 reg, num_lanes =3D 1, phy_type =3D PHY_NONE;
    ...
		of_property_read_u32(subnode, "cdns,num-lanes", &num_lanes);
    ...
}

When cdns,num-lanes is omitted on a Torrent child node, Torrent
configures 4 lanes while phy-j721e-wiz leaves wiz->lane_phy_type[1..3]
as PHY_NONE.  wiz_mode_select() and wiz_phy_reset_deassert() then skip
or misconfigure lanes 1..3, breaking multi-lane operation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-phy-cadenc=
e-torrent-ng-v4-0-5319a401a2e0@bootlin.com?part=3D4
