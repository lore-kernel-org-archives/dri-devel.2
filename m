Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4CC606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 17:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hI8pxFFA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 90F0810E2F3;
	Thu, 10 Dec 2026 17:34:18 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5BEF310E2F3
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 17:34:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 44D5240AA9;
 Thu, 10 Dec 2026 17:34:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C337C1F00936;
 Thu, 10 Dec 2026 17:34:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796924052;
 bh=5eErOgl2/5hdiJefRWAAzy3naZFNdvOioH7S1wC4/lM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hI8pxFFADaBOep2DnbmKxYvNKu5vmqKqtO/6bCtdLVuwAtpPbkAr4PYGuqkG2ZhN3
 TNcXsLrG3X1mxkQ9aajpDEFEh2LCNfoywNdIWqV00ugHDiJF/tbypI7Q0cVxxsmbHo
 EBc6g/4SYaW61P6syBd8VfsNKmZC9m67GXMmylRqXvGNKLfoznPJouiLfNyfyeFvr0
 4hP+hKexDyE0GMYif1P8Gjrp3z1fkdJL77EtoQoF6TY4DFYS7ra3l8xV+6XAngn7CF
 TxqnFt6knqtQOvUjN87bi2P6J146tpV2I1qsrfEfvYUvB0VfOPRN2BFJ4Dtaw7klVV
 hFdaF5ASBTM1g==
Message-ID: <sashiko-outbox-261756@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 13/21] phy: cadence-torrent: rework ref clock init
 and probe cleanup
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-13-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-13-2ccdd4be45dd@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 17:34:10 +0000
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
- [Low] phy: cadence-torrent: tp_ref_clk_init() truncates rate and omits
  name
--

commit ac05e894e0a2cd4e0dc088a35c81ab91e2096dc2
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: rework ref clock init and probe cleanup

This commit factors reference clock setup into tp_ref_clk_init() and
tp_ref_clks_init(), defers enabling the ref clocks until after PHY subnode
parsing and APB reset deassertion, and simplifies probe cleanup and remove
reset ordering.

> diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cade=
nce/phy-cadence-torrent.c
> index 62fc47e15de70..92f8c7ab55f14 100644
> --- a/drivers/phy/cadence/phy-cadence-torrent.c
> +++ b/drivers/phy/cadence/phy-cadence-torrent.c

[ ... ]

> @@ -2461,87 +2466,84 @@ static int tp_of_get_clk(struct tp_data *tp_data)
>  	return 0;
>  }
> =20
> -static int cdns_torrent_clk(struct tp_data *tp_data)
> +static int tp_ref_clk_init(const struct tp_data *tp_data, struct clk *cl=
k, const char *name,
> +			   enum cdns_torrent_ref_clk *p_ref_clk_rate)
>  {
> -	unsigned long ref_clk1_rate;
> -	unsigned long ref_clk_rate;
> +	struct device *dev =3D tp_data->dev;
> +	u32 ref_clk_rate;
>  	int ret;
> =20
> -	ret =3D clk_prepare_enable(tp_data->clk);
> +	ret =3D clk_prepare_enable(clk);
>  	if (ret) {
> -		dev_err(tp_data->dev, "Failed to prepare ref clock: %d\n", ret);
> +		dev_err(dev, "Failed to prepare %s ref clock: %d\n", name, ret);
>  		return ret;
>  	}
> =20
> -	ref_clk_rate =3D clk_get_rate(tp_data->clk);
> +	ref_clk_rate =3D clk_get_rate(clk);
>  	if (!ref_clk_rate) {
> -		dev_err(tp_data->dev, "Failed to get ref clock rate\n");
> +		dev_err(dev, "Failed to get %s ref clock rate\n", name);
>  		ret =3D -EINVAL;
>  		goto disable_clk;
>  	}
> =20
>  	switch (ref_clk_rate) {
>  	case REF_CLK_19_2MHZ:
> -		tp_data->ref_clk_rate =3D CLK_19_2_MHZ;
> +		*p_ref_clk_rate =3D CLK_19_2_MHZ;
>  		break;
>  	case REF_CLK_25MHZ:
> -		tp_data->ref_clk_rate =3D CLK_25_MHZ;
> +		*p_ref_clk_rate =3D CLK_25_MHZ;
>  		break;
>  	case REF_CLK_100MHZ:
> -		tp_data->ref_clk_rate =3D CLK_100_MHZ;
> +		*p_ref_clk_rate =3D CLK_100_MHZ;
>  		break;
>  	case REF_CLK_156_25MHZ:
> -		tp_data->ref_clk_rate =3D CLK_156_25_MHZ;
> +		*p_ref_clk_rate =3D CLK_156_25_MHZ;
>  		break;
>  	default:
> -		dev_err(tp_data->dev, "Invalid ref clock rate\n");
> +		dev_err(dev, "Invalid ref clock rate: %u Hz\n", ref_clk_rate);
>  		ret =3D -EINVAL;
>  		goto disable_clk;
>  	}

[Severity: Low]
Should ref_clk_rate remain unsigned long to match clk_get_rate()?  On 64-bit
platforms, narrowing it to u32 truncates any misconfigured rate >=3D 2^32 H=
z,
which could silently match a valid REF_CLK_* case or log a wrong frequency.

Also, the default branch omits name from the error message, losing the
distinction between the main and PLL1 reference clocks.  Using unsigned long
for ref_clk_rate and printing name with %lu Hz would address both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-phy-cadenc=
e-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com?part=3D13
