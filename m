Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4190A606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GUBH9tNU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9A52F112BEC;
	Thu, 10 Dec 2026 15:45:06 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D93CA112BEC
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:45:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 11EC262F1E;
 Thu, 10 Dec 2026 15:45:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60C671F0092B;
 Thu, 10 Dec 2026 15:44:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796917499;
 bh=3diEMic9fmGGVQBCtpBqTkXzXtPvhzN1s2kZezRrxb8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=GUBH9tNULJEeJyuQePmyt6EdXZOSpOirZhPHb4JWf37jMh+V+OWIQPQDXyNDdQ3tZ
 Dbk6RbFFu3AOhPGmNlqyGNoiVLbTemx7W6BklguZm/p6diJNA54Mbfa4EkgVBpglO5
 rIuUHYugiJPpEYG6Zn+YQGoOeb+gRaI/YvUeQnOn8p4tRmgaeC8GXze16qb+ME+dfU
 w5R1CVM0dbeCijop2bf45eIB6sihXzFqiEJXquW4ahkzOHuDnxfSOMh2g0jFfyOS4X
 AO7wRZxgGFkBanwRHZovd6L1MVBU3ydWE3X9ivk0XzY8vOvBPdMs8Q+z4lSo4D/rFG
 lsNDui9BUFhcg==
Message-ID: <sashiko-outbox-261493@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 04/21] phy: cadence-torrent: make cdns,num-lanes
 optional again
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-4-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-4-2ccdd4be45dd@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 15:44:59 +0000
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
- [Medium] phy: cadence-torrent: default lane count mismatch with
  phy-j721e-wiz
--

commit 345dc54b5c3b846fd86a89b42471274ef5825065
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: make cdns,num-lanes optional again

This commit restores the default of 4 lanes when a Torrent PHY child node
omits the cdns,num-lanes property, instead of failing probe with -EINVAL.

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
Does restoring the 4-lane default here leave a mismatch with
wiz_get_lane_phy_types() in drivers/phy/ti/phy-j721e-wiz.c?

On TI K3 platforms using ti,j721e-serdes-10g or ti,j7200-serdes-10g wrapped
by phy-j721e-wiz, wiz_get_lane_phy_types() reads the same cdns,num-lanes
property on the child serdes subnode but defaults num_lanes to 1:

drivers/phy/ti/phy-j721e-wiz.c:wiz_get_lane_phy_types() {
	...
	for_each_child_of_node_scoped(serdes, subnode) {
		u32 reg, num_lanes =3D 1, phy_type =3D PHY_NONE;
		...
		of_property_read_u32(subnode, "cdns,num-lanes", &num_lanes);
		...
		for (i =3D reg; i < reg + num_lanes; i++) {
			wiz->master_lane_num[i] =3D reg;
			wiz->lane_phy_type[i] =3D phy_type;
		}
	}
}

When a device tree omits cdns,num-lanes on a 4-lane Torrent subnode,
cdns_torrent_phy_probe() configures all 4 lanes while
wiz->lane_phy_type[1..3] stay PHY_NONE.  As a result, wiz_mode_select()
and wiz_phy_reset_deassert() misconfigure lanes 1..3, breaking multi-lane.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-phy-cadenc=
e-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com?part=3D4
