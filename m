Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECBD9606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 18:34:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RNQ/slHq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B95710ED8E;
	Thu, 10 Dec 2026 18:34:04 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A4F2112DA9
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 18:33:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0E03E61B70;
 Thu, 10 Dec 2026 18:33:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FBDF1F00936;
 Thu, 10 Dec 2026 18:33:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796927637;
 bh=b6e6gYdk/zlBev+vfEU5jp2Dl2k3m/V2c7/ifpfkWDQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=RNQ/slHqw1QsOnX0IPjEE3MACoJyusqoeEXE+Ph7ytneMNtqoCj0NCXLqv78TCy/w
 eT3Y6tQqJp6Jhe+pvwWHj5j3WwMnjuS0/rOVBbGn306vkQ1zbsLwugWQ3UbgJi3chz
 wSo0n00eELJ+2odDPQz+LQLY8Iuhgr9a0CKARjwNZH+sPClZWkbaN950F4YK0MrW1Y
 Vaj3otvqYZPvdVLihn7x37MjpreTBQxfffpnDeczPxJ/QkKY97awmF7EpV11QisDdf
 YcPdw9sEQHmepcv+7CikfxGw7jWGo0lKQes2x3NxyEEBBITLWEBUtTPko+zJIRqM+k
 fr5AtX5poWy4g==
Message-ID: <sashiko-outbox-261855@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 17/21] phy: cadence-torrent: track current DP link
 bit rate
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-17-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-17-2ccdd4be45dd@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 18:33:57 +0000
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
- [Medium] phy: cadence-torrent: tp_phy_configure() drops DP bit_rate
  before clk init
--

commit 9c2bddde9c48d78a38a971c80959eeef969da782
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: track current DP link bit rate

This commit renames max_bit_rate to bit_rate in struct tp_link, records
the programmed DisplayPort link rate in tp_dp_configure_rate(), and uses
that stored rate in tp_configure_links() so suspend/resume restores the
configured rate rather than always using the maximum.

> diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cade=
nce/phy-cadence-torrent.c
> index f9ca0d1f6699d..6e36a19053dfa 100644
> --- a/drivers/phy/cadence/phy-cadence-torrent.c
> +++ b/drivers/phy/cadence/phy-cadence-torrent.c

[ ... ]

> @@ -1292,6 +1292,8 @@ static int tp_dp_configure_rate(struct tp_data *tp_=
data, struct tp_link *link,
> =20
>  	/* Reconfigure registers associated with link rate */
>  	tp_dp_update_pll_freq(tp_data, link, dp->link_rate, dp->ssc);
> +
> +	link->bit_rate =3D dp->link_rate;
>  	return 0;
>  }

[Severity: Medium]
Can link->bit_rate remain stuck at max_bit_rate when the PHY was
pre-configured by the bootloader?

When cdns_torrent_phy_probe() detects an already-configured PHY, it skips
tp_ref_clks_init() and leaves tp_data->ref_clks_initialized false and
link->bit_rate at max_bit_rate.

If a consumer then calls phy_configure() with opts->dp.set_rate set to a
lower rate, tp_phy_configure() skips tp_dp_set_rate() and returns 0
without recording the rate:

drivers/phy/cadence/phy-cadence-torrent.c:tp_phy_configure() {
    ...
	if (opts->dp.set_rate && tp_data->ref_clks_initialized) {
		ret =3D tp_dp_set_rate(tp_data, link, &opts->dp);
    ...
}

On the first suspend/resume cycle, tp_resume_noirq() initializes the
reference clocks and calls tp_configure_links(), reprogramming the DP PLL
to the stale max_bit_rate.

With cdns-mhdp8546, HPD can bring the link up before a CRTC is enabled
and leave mhdp->link_up true across suspend/resume.  When the display is
later enabled, cdns_mhdp_atomic_enable() skips retraining and streams at
the lower rate while the PHY PLL runs at max_bit_rate, breaking output.

Recording link->bit_rate in tp_phy_configure() whenever opts->dp.set_rate
is set (after tp_dp_verify_config() succeeds) would avoid restoring the
wrong rate on resume.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-phy-cadenc=
e-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com?part=3D17
