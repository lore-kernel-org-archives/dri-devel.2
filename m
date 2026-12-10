Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5821606A339
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 18:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CtO9n/IS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3BC33112D99;
	Thu, 10 Dec 2026 18:21:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0D2ED112D98
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 18:21:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4C7DE61B71;
 Thu, 10 Dec 2026 18:21:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0326F1F0092B;
 Thu, 10 Dec 2026 18:21:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796926863;
 bh=AML4IN5EH4RfVgLeKaCr9V6bUR6WSKMl7IDY5PCmdEo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=CtO9n/ISfzIWNl/OvzMiY0QApvlCwEzh8P2oMl7+424ls1sVNzr+Qvlb3G5KzqA21
 iGIx6QjdWj+YNej47lhz+Rk2+CHeVtJ616sc3w3ybmdq/6g3DwrKwpnD49OFvXsZVv
 fbQA/6tdZH9116Gz1HCodiaVhbEsyQ0myPsNO1adIaweWRNSQtIt/lMzLjRg324aKJ
 zEjuS5IQzFFFl/2hSvOV1Au7npZkkhXeZr+iPP0WPom99DYek8HpX8ZcGIbCZ8At84
 S956exbE9Es9M2rKF+jK9dJ0dTwBR9sgV2yN/dfbSWMeyQuZY3mdHeacQP4hBrBE9s
 0JuKDXdU6Cb+g==
Message-ID: <sashiko-outbox-261830@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 16/21] phy: cadence-torrent: allow config on an
 already-configured DP link
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-16-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-16-2ccdd4be45dd@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 18:21:01 +0000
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
- [High] phy: cadence-torrent: unpowered DPTX PHY_RESET read during
  probe
- [Medium] phy: cadence-torrent: tp_dp_find_used_lanes() can store
  invalid num_lanes
--

commit bb1430d76586f3c3bcfa50cb993fa295bcbd3d24
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: allow config on an already-configured DP link

This commit allows DisplayPort phy_configure() calls when the PHY was
already configured by the bootloader, and recovers the active DP lane
count from PHY_RESET during probe.

> diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cade=
nce/phy-cadence-torrent.c
> index 40ebddcce821a..f9ca0d1f6699d 100644
> --- a/drivers/phy/cadence/phy-cadence-torrent.c
> +++ b/drivers/phy/cadence/phy-cadence-torrent.c
> @@ -1338,6 +1338,27 @@ static int tp_dp_verify_config(const struct tp_lin=
k *link,
>  	return 0;
>  }
> =20
> +static void tp_dp_find_used_lanes(const struct tp_data *tp_data, struct =
tp_link *link)
> +{
> +	u32 mlane =3D link->mlane;
> +	u32 used_lanes_mask;
> +	u32 all_lane_mask;
> +	u32 value;
> +
> +	all_lane_mask =3D ((1U << link->max_lanes) - 1) << mlane;
> +	value =3D tp_reg_dptx_read(tp_data, PHY_RESET);
> +
> +	/* only keep the lanes not in reset */
> +	used_lanes_mask =3D value & all_lane_mask;
> +
> +	/* only keep the lanes with Tx differential output not into electrical =
idle */
> +	used_lanes_mask &=3D (~(value >> PMA_TX_ELEC_IDLE_SHIFT)) & all_lane_ma=
sk;
> +
> +	/* update the number of used lanes */
> +	used_lanes_mask >>=3D mlane;
> +	link->num_lanes =3D __ffs(~used_lanes_mask);
> +}

[Severity: Medium]
Can tp_dp_find_used_lanes() store an invalid lane count in link->num_lanes?

tp_is_already_configured() checks the controller-wide PHY_PMA_CMN_CTRL1[0]
bit, so a multilink SERDES where the bootloader only brought up a non-DP
link leaves all DP lanes in reset or electrical idle.  __ffs(~0U) then
overwrites link->num_lanes with 0 (or 3 for partial masks).

If the system suspends and resumes before phy_configure() sets lanes,
tp_dp_phy_init() calls tp_dp_set_lanes(tp_data, link, 0), leaving all DP
lanes in electrical idle, and tp_dp_run() enables 0 lanes while returning 0.

In that same multilink case, tp_phy_init() also skips tp_dp_phy_init() when
already_configured is true, so PHY_AUX_CTRL and PHY_RESET bit 8 (0x0100) are
never programmed before tp_phy_configure() runs.

[ ... ]

> @@ -2803,6 +2831,9 @@ static int cdns_torrent_phy_probe(struct platform_d=
evice *pdev)
>  		ret =3D tp_configure_links(tp_data);
>  		if (ret)
>  			goto cleanup;
> +	} else {
> +		dev_dbg(dev, "already configured\n");
> +		tp_init_already_configured_links_opts(tp_data);
>  	}

[Severity: High]
Is it safe to read PHY_RESET from tp_data->base during
cdns_torrent_phy_probe()?

On TI K3 J721E (arch/arm64/boot/dts/ti/k3-j721e-main.dtsi), dptx_phy at
0x0a030a00 sits inside the mhdp/DSS_EDP0 block under exclusive power domain
k3_pds 151 and clock k3_clks 151 36, separate from serdes_wiz4 (k3_pds 297).

cdns_mhdp_probe() calls devm_of_phy_get_by_index() before
pm_runtime_enable() and pm_runtime_resume_and_get(), so Torrent PHY probe
must finish while MHDP is still powered off.

When tp_is_already_configured() is true because the bootloader initialized a
sibling non-DP link without powering on MHDP,
tp_init_already_configured_links_opts() -> tp_dp_find_used_lanes() reads
PHY_RESET unpowered and unclocked, risking an external abort or bus hang.

Deferring the PHY_RESET read to a phy_ops callback, after cdns-mhdp8546 has
powered on MHDP, would avoid touching the register window during probe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-phy-cadenc=
e-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com?part=3D16
