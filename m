Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C18606A33F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 12:07:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E8IEufIN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A1F4D10E792;
	Sat, 19 Dec 2026 12:07:18 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A952E10E792
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 12:07:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7E52340F17;
 Sat, 19 Dec 2026 12:07:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FD401F000D9;
 Sat, 19 Dec 2026 12:07:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797682032;
 bh=b0yXt7SNpANPFz7rD3L9BMR79qyL/nw/e6wkJazLCjo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=E8IEufIN7H0bEiBdTR6vLNoTFNCvdPLxU/9l47XRgWpICQ7lHbQBDWdsYwZOL8HAP
 H4pGLfB3IEbvMzh1ABJPSsnaIX3W4kvZur9N1uW9EQ1oge/wQpAaLy6AagxpRlNfb9
 AX7d7qaOhsfoJ5VC0fubpKQBKngi0oBMU/YLNoopdBkYw3+bdSIDq9XsvJ2wsm5loU
 JgezSCQxFexx/akhPLzIdcVWzUBMcT/lsdMgHJPV1IZO5dCswlpC11OnVn+wv7PdAK
 SmnVuVh5wnWHIga7+2Czz0lzKZ+kvQZWbVS3rU2WlkbPR+ndXmyt4oc5qFXcVKKWEH
 WhZKOPzJ/gwsw==
Message-ID: <sashiko-outbox-279429@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] gpu: host1x: mipi: Release the clock on power down
To: "Alexandre Hamamdjian" <azkali.limited@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261219-tegra-mipi-clk-leak-v1-1-92b329c6a8c2@gmail.com>
References: <20261219-tegra-mipi-clk-leak-v1-1-92b329c6a8c2@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 12:07:11 +0000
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
- [Medium] gpu: host1x: mipi: tegra114_mipi_power_down() lacks APB flush
  on clk_disable
--

commit e267bf615cc473dcea854d402e5e7f9549d649b2
Author: Alexandre Hamamdjian <azkali.limited@gmail.com>

gpu: host1x: mipi: Release the clock on power down

This commit adds a clk_disable() call at the end of
tegra114_mipi_power_down() to balance the clk_enable() at the start of
the function.

> diff --git a/drivers/gpu/host1x/tegra114-mipi.c b/drivers/gpu/host1x/tegr=
a114-mipi.c
> index 49ed05d1a623e..06130d453b9e0 100644
> --- a/drivers/gpu/host1x/tegra114-mipi.c
> +++ b/drivers/gpu/host1x/tegra114-mipi.c
> @@ -197,6 +197,8 @@ static int tegra114_mipi_power_down(struct tegra_mipi=
 *mipi)
>  	value |=3D MIPI_CAL_BIAS_PAD_PDVCLAMP;
>  	tegra_mipi_writel(mipi, value, MIPI_CAL_BIAS_PAD_CFG0);
> =20
> +	clk_disable(mipi->clk);
> +
>  	return 0;
>  }

[Severity: Medium]
Can clk_disable(mipi->clk) gate the mipi-cal clock before the posted write
to MIPI_CAL_BIAS_PAD_CFG0 reaches the peripheral?

The MIPI calibration block sits on the APB bus while the clock controller
(CAR) sits on the separate PPSB bus.  tegra_mipi_writel() issues a posted
write, leaving it buffered in the AXI-to-APB bridge while clk_disable()
clears the clock enable in CAR.

clk_periph_disable_locked() does not flush it either: mipi-cal is
registered without TEGRA_PERIPH_ON_APB in both clk-tegra114.c and
clk-tegra-periph.c, and tegra_read_chipid() caches the chip ID in RAM
after the first read instead of issuing a new APB read.

If the clock is gated while the write is still in flight, the write to
MIPI_CAL_BIAS_PAD_CFG0 is either silently dropped (leaving the bias
regulator powered) or triggers an APB bus hang or external abort.

Reading back MIPI_CAL_BIAS_PAD_CFG0 with tegra_mipi_readl() before calling
clk_disable() would flush the posted write first.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-tegra-mipi=
-clk-leak-v1-1-92b329c6a8c2@gmail.com?part=3D1
