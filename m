Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6851B606A330
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 15:17:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=AC2P/0Vv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B3BC610E14F;
	Thu,  3 Dec 2026 15:17:07 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EE58711299A
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 15:17:00 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id CE14DC0133F;
 Thu,  3 Dec 2026 15:17:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 33922604ED;
 Thu,  3 Dec 2026 15:16:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9D64711EA174D; Thu, 03 Dec 2026 16:16:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796311013; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=pBANsWrHiFs90wuQB33+W4Ao3us5rj+Yk9zML3BJYW4=;
 b=AC2P/0Vvm80WrA7eK7geGHaYTUIiUONZccFG/LX3Yda5enQyuz61cangjdV28cfDILOGcH
 VpYxyQ14N0/5Z+/Bg0VeatnEj1eWGlTely1Qb9wb5eFv38DIUraGL5CfOKiBHdaTien87T
 rfhVpkzKO/SwnWMOqPnbJEczJ7CkYsV3Q/DF83sUADqkw5uHlfCtwCvRivYy6RoXskDcHc
 2Sk1bqni4ClNnehhSKMFRlvRTdRy4jXwJDRIHw55jQcrrGAM+2uHANAD8DFw0SbuWwZCet
 66D/35L7CveW62K8/QFJ6p58k1y9YK7NYZoF9XgyVznFWqrnbKyhmHnxaf06/A==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
Subject: Re: [PATCH v2 22/22] phy: cadence-torrent: support 8 lanes on the
 sd0801 PHY
Date: Thu, 03 Dec 2026 16:16:50 +0100
Message-ID: <HLRI7mRBSmytOHg5raECzw@bootlin.com>
In-Reply-To: <sashiko-outbox-246107@kernel.org>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
 <20261202-phy-cadence-torrent-ng-v2-22-0b493387347b@bootlin.com>
 <sashiko-outbox-246107@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wednesday, December 2, 2026 at 4:30=E2=80=AFPM, sashiko-bot@kernel.org w=
rote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] phy: cadence-torrent: mask_available_lanes 0x0F blocks 8-lane
>   support
> --
>=20
> commit 4cd07b2392984febe0d7ed29322fdd4014b9aee3
> Author: Benjamin Robin <benjamin.robin@bootlin.com>
>=20
> phy: cadence-torrent: support 8 lanes on the sd0801 PHY
>=20
> This commit raises MAX_NUM_LANES from 4 to 8 to support up to 8 lanes on
> the Cadence Torrent SD0801 PHY.
>=20
> > diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/ca=
dence/phy-cadence-torrent.c
> > index 21ad6c30a3f20..5a3e307f6c969 100644
> > --- a/drivers/phy/cadence/phy-cadence-torrent.c
> > +++ b/drivers/phy/cadence/phy-cadence-torrent.c
> > @@ -22,7 +22,7 @@
> >  #include <linux/reset.h>
> > =20
> >  #define DEFAULT_NUM_LANES	4
> > -#define MAX_NUM_LANES		4
> > +#define MAX_NUM_LANES		8
>=20
> [Severity: High]
> Does cdns_map_torrent.mask_available_lanes also need to be updated from
> 0x0F to 0xFF?

No, it should not be updated to 0xFF, since the hardware associated with
these compatibles only has 4 lanes. This commit could be dropped for now,
since there is no hardware I'm aware of that has 8 lanes.
=20
> tp_set_used_lanes() checks mask_lanes against
> tp_data->init_data->mask_available_lanes, which is still 0x0F in
> cdns_map_torrent, so probing any subnode that uses lanes 4..7 will fail
> with -EINVAL.
>=20
>=20


=2D-=20
Benjamin Robin, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com



