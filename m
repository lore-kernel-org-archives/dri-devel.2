Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A970606A330
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bm797Z+b
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D065910E106;
	Thu, 10 Dec 2026 16:57:06 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6292310E106
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 16:57:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 057C640E44;
 Thu, 10 Dec 2026 16:57:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EE961F00936;
 Thu, 10 Dec 2026 16:56:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796921819;
 bh=blSj0l0x/AAZw9ZNNmf0PDEt0VgF4UE1OFnA+mWJSpg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=bm797Z+b8UIOGKjLqNDQe67g3fMaA7k1bUoqqabytjV0YNETEgdoJDPwvCwTyUrs2
 7L4t5Twu2serGNiX6+AuRFcour7wqtkRgchXOQg4V54Myaokb7KaN9z/GdmFlSA96N
 J0bC2ZMUd91H27yF+qBos+3vI2H/C5GV4zJMVyh0HtKz0HsCxlNTYGG3XS58EewggY
 tPbv0nDpOQQMK7SWoJMEl6i6ru/ajbm91im2Pem732/dO1cyih7RDY23t2QnV8hsuC
 GOLFuLPIbnqK3FAG4pMbwFExYdFsQUhu4Q0ui2o+9nWh2yK7NkHmZhYizs5h0YhsmS
 oyGW2nbgu0ZTg==
Message-ID: <sashiko-outbox-261686@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 10/21] phy: cadence-torrent: use
 devm_of_clk_add_hw_provider()
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-10-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-10-2ccdd4be45dd@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 16:56:59 +0000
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
- [High] phy: cadence-torrent: devm_of_clk_add_hw_provider() shadows
  parent clk node
--

commit c8429e3c8510f91d98d5648d78b7f838bd789fe9
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: use devm_of_clk_add_hw_provider()

This commit replaces of_clk_add_hw_provider() with
devm_of_clk_add_hw_provider() in tp_clk_register() and removes the manual
cdns_torrent_clk_cleanup() helper.

> diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cade=
nce/phy-cadence-torrent.c
> index 50f5b8442f5f3..a9cc6fef87c7d 100644
> --- a/drivers/phy/cadence/phy-cadence-torrent.c
> +++ b/drivers/phy/cadence/phy-cadence-torrent.c

[ ... ]

> @@ -2422,9 +2414,9 @@ static int tp_clk_register(struct tp_data *tp_data)
>  		return ret;
>  	}
> =20
> -	ret =3D of_clk_add_hw_provider(node, of_clk_hw_onecell_get, data);
> +	ret =3D devm_of_clk_add_hw_provider(dev, of_clk_hw_onecell_get, data);
>  	if (ret) {
> -		dev_err(dev, "Failed to add clock provider: %s\n", node->name);
> +		dev_err(dev, "Failed to add clock provider\n");
>  		return ret;
>  	}

[Severity: High]
Can devm_of_clk_add_hw_provider() register on the parent device's DT node
and shadow its clock provider?

Unlike of_clk_add_hw_provider(dev->of_node, ...),
devm_of_clk_add_hw_provider() calls get_clk_provider_node(dev), which falls
back to dev->parent->of_node whenever dev->of_node omits #clock-cells and
the parent defines it.

On TI J721E (arch/arm64/boot/dts/ti/k3-j721e-main.dtsi), serdes4 omits the
optional #clock-cells property under parent serdes_wiz4, which sets
#clock-cells =3D <1> and registers its own clock provider in wiz_probe().
Torrent's provider is then prepended to of_clk_providers for serdes_wiz4.

When tp_of_get_clk() runs next, refclk (<&serdes_wiz4 TI_WIZ_PLL0_REFCLK>)
resolves to Torrent's own 0 Hz CDNS_TORRENT_REFCLK_DRIVER instead of the
WIZ clock, causing cdns_torrent_clk() to fail probe with -EINVAL.

On teardown, devm_of_clk_release_provider() also calls
of_clk_del_provider() on serdes_wiz4, clearing fwnode_dev_initialized on
the still-active parent node.

Guarding devm_of_clk_add_hw_provider() with
of_property_present(dev->of_node, "#clock-cells"), or pairing
of_clk_add_hw_provider() with devm_add_action_or_reset(), would preserve
the original behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-phy-cadenc=
e-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com?part=3D10
