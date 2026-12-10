Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 100B7606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 19:26:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BaZ3ZiaW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 47A25112DEB;
	Thu, 10 Dec 2026 19:26:03 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A58A5112DEB
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 19:25:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 171E5448B7;
 Thu, 10 Dec 2026 19:25:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 984511F0092B;
 Thu, 10 Dec 2026 19:25:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796930756;
 bh=AIyRQTXsqbZvXmd/HV0Z/Q6HGZzOQtPPYLYXGXWcT1w=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=BaZ3ZiaWYthZP5RopCRcYxRA/vBrMikX/WNDxbR0BrgtHgv+7zQRyBkfGg4bYPJGc
 jC5EpcCmmfWSih0B2u696YbPMeYLzQd7CT0XuSXZl5WMbj/cyPCAorlhnlG5rFAsTF
 ADsdD4vMuWRbZo6PgPOnmFL7Siq944Dt1QZ6cwuFtfhmURxeBgtqjvfnOF2g8/vnhY
 Ndvze46Vg/XTKSetGrXKoXe/HTXhnSMsVJfbKE2lslLcZ/Plfdq7/8y/8FCvwlt9zi
 4yeK7E3rCj/romSOJkQJmy30Ms4DnndFB3RRCoqV5p915auknscagyQLAcvbBgpbIR
 l9OP7wVc5IA0A==
Message-ID: <sashiko-outbox-261917@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 20/21] phy: cadence-torrent: support 8 lanes on the
 sd0801 PHY
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-20-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-20-2ccdd4be45dd@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 19:25:55 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] phy: cadence-torrent: 8-lane MAX_NUM_LANES breaks 4-lane DPTX
  helpers
- [Medium] phy: cadence-torrent: u32 addition overflow in
  tp_set_used_lanes() bypasses bounds
--

commit fa935a159a360657fb617a95d0fc7fb7d2e4d0ef
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: support 8 lanes on the sd0801 PHY

This commit raises MAX_NUM_LANES from 4 to 8 in the Cadence Torrent PHY
driver to enlarge the links and per-lane register base arrays for 8-lane
sd0801 support.

> diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cade=
nce/phy-cadence-torrent.c
> index eecdc4b49c473..fb5bacdda3afa 100644
> --- a/drivers/phy/cadence/phy-cadence-torrent.c
> +++ b/drivers/phy/cadence/phy-cadence-torrent.c
> @@ -22,7 +22,7 @@
>  #include <linux/reset.h>
>
>  #define DEFAULT_NUM_LANES	4
> -#define MAX_NUM_LANES		4
> +#define MAX_NUM_LANES		8
>  #define DEFAULT_MAX_BIT_RATE	8100 /* in Mbps */
>
>  #define POLL_TIMEOUT_US		5000

[Severity: Medium]
Does raising MAX_NUM_LANES to 8 break the DisplayPort helpers when a
PHY_TYPE_DP link uses lanes 4..7?

tp_set_used_lanes() is the only upper-bound check on mlane + num_lanes,
and tp_add_phy_from_of_subnode() only checks that num_lanes is 1, 2, or
4 for PHY_TYPE_DP.

If a DisplayPort subnode uses lanes 4..7 on an 8-lane compatible,
tp_dptx_set_power_state() ignores them (reset_msk =3D 0x0F) and shifts
the 32-bit PMA_XCVR_POWER_STATE_REQ_LN_MASK by >=3D 32 bits, causing
shift-out-of-bounds undefined behavior.

In tp_dp_set_lanes(), lane reset masks spill into TX electrical-idle
bits 4..7 of PHY_RESET, pma_tx_elec_idle_mask clobbers common PHY reset
bit 8 (0x0100), and clearing PHY_PMA_XCVR_POWER_STATE_REQ hits the same
>=3D 32-bit shift.

tp_dp_find_used_lanes() also miscomputes link->num_lanes from those
overlapping PHY_RESET bits, and tp_dptx_set_pll_en() writes bits 4..7
of PHY_PMA_XCVR_PLLCLK_EN.  Should tp_add_phy_from_of_subnode() reject
mlane + num_lanes > 4 for PHY_TYPE_DP, or update the DPTX helpers?

[Severity: Medium]
Can 32-bit unsigned overflow in tp_set_used_lanes() bypass the lane
bounds check and cause out-of-bounds accesses in reg_base[]?

tp_add_phy_from_of_subnode() reads unconstrained u32 values for mlane
and num_lanes from DT and passes them to tp_set_used_lanes():

drivers/phy/cadence/phy-cadence-torrent.c:tp_set_used_lanes() {
	...
	if (((mlane + num_lanes) > MAX_NUM_LANES) || num_lanes =3D=3D 0)
		goto invalid_lanes;

	mask_lanes =3D GENMASK_U8(mlane + num_lanes - 1, mlane);
	...
}

With malformed DT values such as mlane =3D 2 and num_lanes =3D 0xFFFFFFFF,
mlane + num_lanes wraps to 1 (<=3D MAX_NUM_LANES) and GENMASK_U8(0, 2)
evaluates to 0, passing both the available-lanes and used-lanes checks.

tp_add_phy_from_of_subnode() then truncates num_lanes into the u8 field
link->num_lanes (255), so tp_configure_links() -> tp_write_lanes_reg()
indexes reg_base[mlane + i] past MAX_NUM_LANES and writes to invalid
iomem pointers during probe.

Checking mlane >=3D MAX_NUM_LANES || num_lanes =3D=3D 0 ||
num_lanes > MAX_NUM_LANES - mlane prevents the 32-bit wrap-around.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-phy-cadenc=
e-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com?part=3D20
