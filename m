Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A6D606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 17:02:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=meN15u9m
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A11CC10E59A;
	Tue, 22 Dec 2026 17:02:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E6E5910FBA1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 17:02:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E9A1260416;
 Tue, 22 Dec 2026 17:02:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4751C1F000D9;
 Tue, 22 Dec 2026 17:02:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797958943;
 bh=o9mpsNKmdHFw1h4VzaYPwDs5Aqc/u0cX1CQBwZoLC0k=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=meN15u9mt/twKQGkAA1+9nN3ezw+V6/ehouulWbWtbrO6wRV0ARl5tt4kMKXuZ9bI
 Xtj7J+f30/RPL0sf57ixnA4V//85I/BsVub29zbZksbqPAME3Y5iq7LAU/mayZpVm7
 R/xrINKfnX2oa949Ju8cZ4L2240s8AE46zNF7r4z5WFekZhc+88yU5s3vhca33JNbv
 p1muFxVzdTbZuC+CE+HMDF98wNWq2WT34D23d4ChFBWbVe8F/TJrR621r/VgE6G9CD
 jMkAEJF8VfiYqm0+nRgjajUk8Yfj9KrR5vTdjeg//islvjpBOANZXEOG4iMjDaV90C
 6L5UCsswug7yg==
Message-ID: <sashiko-outbox-284661@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 03/22] dt-bindings: phy: cadence-torrent: make
 cdns,num-lanes optional again
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261222-phy-cadence-torrent-ng-v4-3-5319a401a2e0@bootlin.com>
References: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
 <20261222-phy-cadence-torrent-ng-v4-3-5319a401a2e0@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 17:02:22 +0000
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
- [Medium] dt-bindings: phy: default 4 lanes conflicts with
  wiz_get_lane_phy_types()
--

commit 0cf8f0d049e47c32502ea57ae1035fbb3dfe00b7
Author: Benjamin Robin <benjamin.robin@bootlin.com>

dt-bindings: phy: cadence-torrent: make cdns,num-lanes optional again

This commit removes cdns,num-lanes from the required properties of PHY child
nodes in the Cadence Torrent binding while keeping its default of 4 lanes.

> diff --git a/Documentation/devicetree/bindings/phy/phy-cadence-torrent.ya=
ml b/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml
> index 9af39b33646ac..827f76e5edbaa 100644
> --- a/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml
> +++ b/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml
> @@ -129,7 +129,6 @@ patternProperties:
>        - resets
>        - "#phy-cells"
>        - cdns,phy-type
> -      - cdns,num-lanes
> =20
>      additionalProperties: false

[Severity: Medium]
Does allowing cdns,num-lanes to be omitted with a default of 4 conflict with
wiz_get_lane_phy_types() in drivers/phy/ti/phy-j721e-wiz.c?

This schema also covers ti,j721e-serdes-10g and ti,j7200-serdes-10g, whose
child nodes are parsed by the TI WIZ wrapper driver before the Torrent PHY
driver probes:

drivers/phy/ti/phy-j721e-wiz.c:wiz_get_lane_phy_types() {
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

When a subnode omits cdns,num-lanes, WIZ defaults num_lanes to 1 instead of
4 and leaves wiz->lane_phy_type[1..3] as PHY_NONE.  wiz_mode_select() and
wiz_phy_reset_deassert() then skip per-lane wrapper setup for lanes 1
through 3, breaking multi-lane links on TI K3 platforms.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-phy-cadenc=
e-torrent-ng-v4-0-5319a401a2e0@bootlin.com?part=3D3
