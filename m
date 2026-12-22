Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27CBD606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 18:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TZLwUX2J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 88B2E10F009;
	Tue, 22 Dec 2026 18:05:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3EFAD10F009
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 18:05:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0E94A40A20;
 Tue, 22 Dec 2026 18:05:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85C7C1F000D9;
 Tue, 22 Dec 2026 18:05:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797962746;
 bh=IEEfGRY/7NWKtJ7MCHJdd1O5lSGtiJXaJ4e4kR+wWJs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=TZLwUX2J8F1FsnOAT2p0ACMzx/p9IESIQZaqe07p1BdUP4J4S41r37DpFatKCV3Tn
 Bu1byXLxu6VDOHmXBYWKi10VvdeuKmaV+LoGuVr7Vil2Zx3eKlhjDI5nH+xw6uzu0Q
 BV4HJAz1qjbfcTBpMpJn7yvrgcb/tdpmloopXBs+IgRsxmFUyXOM7OaRogE8eOOk+7
 fq/OcXyh79ryT9Udwtjjah6kWliB9klhyCyqsiXwvAvR3owhqYJp0ccddvVuTzBJa3
 ApKyeH8IaID8TPukyQ9T5mRbwC+h2dDkk0XZZtGuhI20ToWj8Zjcb6AQmaFQUwtzGE
 PdHdFAD6wehRw==
Message-ID: <sashiko-outbox-284767@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 18/22] phy: cadence-torrent: only enable internal SSC
 when no external SSC
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261222-phy-cadence-torrent-ng-v4-18-5319a401a2e0@bootlin.com>
References: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
 <20261222-phy-cadence-torrent-ng-v4-18-5319a401a2e0@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:05:46 +0000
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
- [Medium] phy: cadence-torrent: non-NO_SSC link->ssc_mode breaks DP
  table lookups
--

commit f30055c26ae215a0626ea6a26d835c72502fadd2
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: only enable internal SSC when no external SSC

This commit makes link->ssc_mode the single source of truth for DisplayPort
SSC configuration so internal SSC is not enabled when external SSC is
configured, and restores link->ssc_mode in tp_configure_links() instead of
always initializing without SSC.

> diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cade=
nce/phy-cadence-torrent.c
> index e657fdc0e1cd0..eb60ab99a678d 100644
> --- a/drivers/phy/cadence/phy-cadence-torrent.c
> +++ b/drivers/phy/cadence/phy-cadence-torrent.c
> @@ -1296,8 +1296,12 @@ static int tp_dp_configure_rate(struct tp_data *tp=
_data, struct tp_link *link,
>  	}
>  	ndelay(200);
> =20
> +	/* If spread spectrum clock (SSC) is external, do not enable internal S=
SC */
> +	if (link->ssc_mode !=3D EXTERNAL_SSC)
> +		link->ssc_mode =3D dp->ssc ? INTERNAL_SSC : NO_SSC;
> +
>  	/* Reconfigure registers associated with link rate */
> -	tp_dp_update_pll_freq(tp_data, link, dp->link_rate, dp->ssc);
> +	tp_dp_update_pll_freq(tp_data, link, dp->link_rate, link->ssc_mode =3D=
=3D INTERNAL_SSC);
>  	return 0;
>  }

[Severity: Medium]
Can setting link->ssc_mode to INTERNAL_SSC here break DisplayPort register
table lookups on resume?

When tp_resume_noirq() calls tp_configure_links(),
tp_configure_single_link() and cdns_torrent_phy_configure_multilink() pass
link->ssc_mode directly to cdns_torrent_get_tbl_vals() without clamping
TYPE_DP to NO_SSC.

All TYPE_DP entries in the driver's lookup tables are keyed only with
NO_SSC, so the lookups return NULL and silently skip PMA common, TX lane,
and RX lane register initialization.  The same miss happens at probe time
when cdns,ssc-mode is set to INTERNAL_SSC or EXTERNAL_SSC.

This is resolved later in the series by commit "phy: cadence-torrent:
rewrite Torrent PHY driver", which removes the lookup tables.  Normalizing
ssc to NO_SSC for TYPE_DP in tp_configure_single_link() and
cdns_torrent_phy_configure_multilink() would preserve bisectability.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-phy-cadenc=
e-torrent-ng-v4-0-5319a401a2e0@bootlin.com?part=3D18
