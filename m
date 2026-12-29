Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC08A606A68B
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 12:35:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.net header.i=wahrenst@gmx.net header.a=rsa-sha256 header.s=s31663417 header.b=Pjx23140
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2CBA210E66B;
	Tue, 29 Dec 2026 12:35:32 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D58D10E66B
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 12:35:26 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1798547724; mf=PHdhaHJlbnN0QGdteC5uZXQ+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.net;
 s=s31663417:rsa-sha256:N1CHidszhUEHoEKD0P9GagGLp3y0
 B8jM9XS6WWAlvvYoAOt99jBJaUqZD5P0dBSdwKcuS/UXxCkyq9czIg76LOQNaKJUFpqm9JXlUSP
 Rd6MT0la2TT6NX6yjL7LpFJwDcsxxTrAdqjaTgxCz05C0MF/Uc1+xHzOBii3rF2xT4B1dypoMau
 4fOstNrUvEsfnajJCIROil+OguG6J5BruYFaMtIO+fz6m1bm+QOPEGQB2W7kvEFz5bIkjzOxqUx
 zYWKV6zy4fl4W2XU7E97q5lUncN28pC9+koQrZs1sHIfyJ/DQe6YPRBTu4Bx8Lgc1BvgJLJeHzi
 4PeMATv9oBYrKw==;
Message-Instance: m=1; h=sha256: tNty71QRK8pLWTDl1hEl8ADpkOBTL+f81Tx+Bku3Njo=:
 squ7azMA+GG6CtLvC4U5GgMncoD39b7179mupFkikOI=, sha512:
 txIsJyc7MmE5Bedk3C6bJcGcL8pC9cVhZYrLO/cztjPucBqzKNgKXI1W/KR5AD4ywHczrXrZJ7PKmFjj5MHJ1w==:
 BxXF7SyxvxCzmpv5BmDQl6e/9t7XWIsM3z1rehOfpQRHHK6e5c85dIZ1Zl9sUPEGUFBxCpEBYzy0Fqe0LpTLjg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1798547694; x=1799152494; i=wahrenst@gmx.net;
 bh=hlIjuoz6HvIhMIxFyZcn6dXnqA3rQ7Gbl2udva4QUMo=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=Pjx23140kBB/K+93pA45FisuB7ij6pwq1PtxGCwZV1pNS96il3tp8FkqOxW4wHu2
 S/12Qtnd1kCPYAvM7IfFUfn/O+C2Pgxb63h5mNLsEP2WCs13T7lqhfh01yT7fIZge
 CH9VEfqLiwm8WOnFFLy5M8/vDKDynI1K+ijRgtelDujXZ/1CtHUt2sHkfXUp4bc/i
 i0ETrujoa4SIuv9+QZLjS7ziGAKD13vRzIzg5ZGNm8Qh0nwYo2DxhZAV0PDaAy5GZ
 WJIsQ44jT6ANqX0WlMCUGR+zwrTs6QqVRrl/dmyyG9u8aY3sNvc4HJclvkR4u+JUf
 7Tt3byCaqEqDlhop9Q==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MWih0-1xpAEH395s-00VnKb; Tue, 29
 Dec 2026 13:34:54 +0100
Message-ID: <bf2080f9-bfe1-4149-bb7a-80cece87556a@gmx.net>
Date: Tue, 29 Dec 2026 13:34:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 00/28] dmaengine: bcm2835: add BCM2711 and BCM2712
 40-bit DMA support
To: Andrea della Porta <andrea.porta@suse.com>, Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>, dmaengine@vger.kernel.org,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
 Florian Fainelli <florian.fainelli@broadcom.com>, Ray Jui
 <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Saenz Julienne <nsaenz@kernel.org>,
 Dave Stevenson <dave.stevenson@raspberrypi.com>,
 Phil Elwell <phil@raspberrypi.com>, Dom Cobley <popcornmix@gmail.com>,
 Maxime Ripard <mripard@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, David Airlie <airlied@gmail.com>,
 dri-devel@lists.freedesktop.org, Jaroslav Kysela <perex@perex.cz>,
 Liam Girdwood <lgirdwood@gmail.com>, linux-mmc@vger.kernel.org,
 linux-sound@vger.kernel.org, linux-spi@vger.kernel.org,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 =?UTF-8?Q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>,
 Mark Brown <broonie@kernel.org>,
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
 Simona Vetter <simona@ffwll.ch>, Takashi Iwai <tiwai@suse.com>,
 Thomas Zimmermann <tzimmermann@suse.de>, Ulf Hansson <ulfh@kernel.org>
References: <20261127122236.4976-1-andrea.porta@suse.com>
Content-Language: en-US
From: Stefan Wahren <wahrenst@gmx.net>
Autocrypt: addr=wahrenst@gmx.net; keydata=
 xjMEZ1dOJBYJKwYBBAHaRw8BAQdA7H2MMG3q8FV7kAPko5vOAeaa4UA1I0hMgga1j5iYTTvN
 IFN0ZWZhbiBXYWhyZW4gPHdhaHJlbnN0QGdteC5uZXQ+wo8EExYIADcWIQT3FXg+ApsOhPDN
 NNFuwvLLwiAwigUCZ1dOJAUJB4TOAAIbAwQLCQgHBRUICQoLBRYCAwEAAAoJEG7C8svCIDCK
 JQ4BAP4Y9uuHAxbAhHSQf6UZ+hl5BDznsZVBJvH8cZe2dSZ6AQCNgoc1Lxw1tvPscuC1Jd1C
 TZomrGfQI47OiiJ3vGktBc44BGdXTiQSCisGAQQBl1UBBQEBB0B5M0B2E2XxySUQhU6emMYx
 f5QR/BrEK0hs3bLT6Hb9WgMBCAfCfgQYFggAJhYhBPcVeD4Cmw6E8M000W7C8svCIDCKBQJn
 V04kBQkHhM4AAhsMAAoJEG7C8svCIDCKJxoA/i+kqD5bphZEucrJHw77ujnOQbiKY2rLb0pE
 aHMQoiECAQDVbj827W1Yai/0XEABIr8Ci6a+/qZ8Vz6MZzL5GJosAA==
In-Reply-To: <20261127122236.4976-1-andrea.porta@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:z2a+pg0VbzK1fQp1X4qRRNKXqRnw1hdo5B1RU+DQne6P1fzcD5h
 HJVwCYoHaE9CA8YuEjMv4atiFRywHDmOwIErUhaHh+xVNd8bQEq3VCayveM9KEOdxNdPnMT
 uy2GrqjcR+JgIAjx+cgmPYqKbTOmsU/yYpZGgEksvsBcAwAfEo+gPySewIItksyw3BaGc2e
 RgxQzhHOEz8JUthtr8g8Q==
UI-OutboundReport: notjunk:1;M01:P0:xC9iyqGBbKo=;IrAMzPgFIQs+Y6s84iJeRVT98dY
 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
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
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrea,

Am 27.11.26 um 13:21 schrieb Andrea della Porta:
> The BCM2711 has 4 DMA channels with a 40-bit address range, allowing the=
m
> to access the whole memory of a Pi 4, and the BCM2712 has 6 of them. Thi=
s
> series adds support for them to the bcm2835-dma driver, on top of the
> platform abstraction from Stefan Wahren and some features from the
> downstream Raspberry Pi kernel.
>
> The main change since v2 is the handling of the slave (peripheral)
> addresses, as requested in the v1/v2 discussions [1][2][3]: instead of
> hardcoding the 0x4_0000_0000 offset of the 40-bit channels and relying o=
n
> clients passing pre-translated VideoCore bus addresses, the clients now
> pass CPU physical addresses and the DMA driver translates them with
> dma_map_resource(). Since the conversion of dma_map_resource() to
> dma_map_phys() with DMA_ATTR_MMIO, the dma-direct implementation honours
> the dma-ranges of the device, which was the open question raised by
> Robin in [1].
>
> To keep old device trees working (they only describe the RAM in
> dma-ranges), the driver detects at probe time whether the peripheral
> window is described in dma-ranges, by looking up its own registers, and
> otherwise falls back to reverting the translation given by the ranges of
> the parent bus, as suggested by Dave in [3]. Addresses outside of the
> ranges are passed through, so that out of tree clients still providing
> bus addresses keep working with old device trees. The same fallback
> works for the BCM2712 40-bit channels, whose bus maps the peripherals
> 1:1, while the BCM2711 40-bit channels see the peripherals 16 GiB above
> their VideoCore bus address, which cannot be derived from the ranges:
> they require dma-ranges, which all the device trees describing them
> (the downstream ones and the one added here) provide.
>
> Structure of the series:
>
>    1:     coding style
>    2-5:   flags of the DREQ cell (binding and header) and their support
>           from downstream (per-channel flags, wide accesses, bursts)
>    6-7:   generic dma-channel-mask property
>    8-13:  hardware abstraction (Stefan Wahren)
>    14-19: slave address translation with dma_map_resource(), conversion
>           of the clients (spi, mmc, ASoC, vc4 HDMI) and dma-ranges of
>           BCM283x
Don't we need to adapt vc4_dsi [1] as well?

Since the series is very long and multiple subsystems involved, I think=20
we should focus on the preparation part (patches 1 - 13) first and split=
=20
the series?

Best regards

[1] -=20
https://elixir.bootlin.com/linux/v7.4/source/drivers/gpu/drm/vc4/vc4_dsi.c=
#L1667=20

