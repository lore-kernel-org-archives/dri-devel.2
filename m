Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B18BB606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 17:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IqOnHKsD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 27EC210EF44;
	Tue, 22 Dec 2026 17:58:20 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C150910EF44
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 17:58:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CD89660224;
 Tue, 22 Dec 2026 17:58:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BD2D1F000D9;
 Tue, 22 Dec 2026 17:58:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797962292;
 bh=ioU5KoMUprooU3T9VOhYtx9uLBsE6BCcvGnNGlOADBI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=IqOnHKsDthJbe6zXJ4AYR8qOzmkHPRAwaMXJTR553Wf/85HWRMYNV7StBxtonvyEG
 b6TzA0FKcEgDG6OywCR0JheHohuVFsGVJlFpbNO1KVxzjyDWRX8Ni2I6/EP3G9wVDt
 oHNznZeJMr/9C7YQTsb94C8OwMVAPXrbmGisBvdjywkVlfl4MrF3bUxW4MUkxFrXjo
 8JionMuk9GRbmSfo3jraflVpCeRCqC5CGKZ3mh1USXSyIEdg/jlMd2x/zZyUXRBhz6
 Vn6NkugyWy0DnIXEYy05ZDlvjmD4BGKaMU0+uzUL041ruT5Hy2cXsj/XA2BRx77eKs
 1u4ZBad8O3v7g==
Message-ID: <sashiko-outbox-284756@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 17/22] phy: cadence-torrent: allow config on an
 already-configured DP link
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261222-phy-cadence-torrent-ng-v4-17-5319a401a2e0@bootlin.com>
References: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
 <20261222-phy-cadence-torrent-ng-v4-17-5319a401a2e0@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 17:58:11 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] phy: cadence-torrent: tp_phy_on() error rollback mishandles
  already_configured
- [Medium] phy: cadence-torrent: tp_phy_on() skips tp_dp_run() after
  early lane reconfig
--

commit 5a6b2e1925aff5bd836fb12331c6906ca006a48b
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: allow config on an already-configured DP link

This commit tracks the already-configured state per link instead of per
PHY, recovers the active DP lane count from hardware in tp_phy_init(),
and allows configuring already-configured DisplayPort links.

> diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cade=
nce/phy-cadence-torrent.c
> index cbd1de72468f4..e657fdc0e1cd0 100644
> --- a/drivers/phy/cadence/phy-cadence-torrent.c
> +++ b/drivers/phy/cadence/phy-cadence-torrent.c

[ ... ]

> @@ -1572,17 +1590,13 @@ static int tp_phy_on(struct phy *phy)
>  		goto reset_link;
>  	}
> =20
> -	if (tp_data->already_configured) {
> -		/* Give 5ms to 10ms delay for the PIPE clock to be stable */
> -		usleep_range(5000, 10000);
> -		goto started;
> -	}
> -
>  	if (link->phy_type =3D=3D TYPE_DP) {
> -		ret =3D tp_dp_run(tp_data, link);
> -		if (ret < 0) {
> -			dev_err(tp_data->dev, "Failed to start DisplayPort link\n");
> -			goto reset_link;
> +		if (!link->already_configured) {
> +			ret =3D tp_dp_run(tp_data, link);
> +			if (ret < 0) {
> +				dev_err(tp_data->dev, "Failed to start DisplayPort link\n");
> +				goto reset_link;
> +			}
>  		}
>  	} else if (link->phy_type =3D=3D TYPE_PCIE || link->phy_type =3D=3D TYP=
E_USB) {

[Severity: Medium]
Can this skip tp_dp_run() after an early lane count reconfiguration?

If phy_configure() changes the lane count before the first
phy_power_on(), tp_dp_set_lanes() resets the lanes and disables their
PLL clocks, while tp_phy_configure() defers tp_dp_run() because
phy->power_count is 0.

Since link->already_configured is still true, the next tp_phy_on() skips
tp_dp_run() and returns 0, leaving the DisplayPort link disabled instead
of in POWERSTATE_A0.  Clearing link->already_configured when run_needed
is set in tp_phy_configure() would ensure tp_phy_on() starts the link.

[ ... ]

> @@ -1594,9 +1608,13 @@ static int tp_phy_on(struct phy *phy)
>  			dev_err(tp_data->dev, "Timeout waiting for PHY status ready\n");
>  			goto reset_link;
>  		}
> +	} else if (link->already_configured) {
> +		/* Give 5ms to 10ms delay for the clock to be stable */
> +		usleep_range(5000, 10000);
>  	}
> =20
> -started:
> +	/* After the first power on, use the normal startup path */
> +	link->already_configured =3D false;
>  	tp_data->nb_phy_on++;
>  	goto done;

[Severity: Medium]
Should the error path in tp_phy_on() also clear link->already_configured
and avoid asserting tp_data->phy_rst while sibling links are still
already configured?

drivers/phy/cadence/phy-cadence-torrent.c:tp_phy_on() {
	...
reset_link:
	reset_control_assert(link->lnk_rst);
phy_reset:
	if (tp_data->nb_phy_on =3D=3D 0)
		reset_control_assert(tp_data->phy_rst);
	...
}

On a multilink PHY, if the first tp_phy_on() fails (for example,
PHY_PCS_ISO_LINK_CTRL polling times out), phy_reset asserts the shared
tp_data->phy_rst because nb_phy_on is 0, bringing down still-running
bootloader-configured sibling links.

In addition, reset_link asserts link->lnk_rst while leaving
link->already_configured set.  That prevents tp_phy_off() on sibling
links from asserting tp_data->phy_rst and causes later tp_phy_on() or
tp_phy_init() retries on the reset link to skip normal DP startup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-phy-cadenc=
e-torrent-ng-v4-0-5319a401a2e0@bootlin.com?part=3D17
