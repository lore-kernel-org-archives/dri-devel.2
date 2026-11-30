Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53879606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X/Npw8Km
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 481E710F1AA;
	Mon, 30 Nov 2026 15:16:39 +0000 (UTC)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com
 [209.85.128.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5892510F173
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 15:13:29 +0000 (UTC)
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bb6ba3b244so109019685e9.3
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 07:13:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796051608; x=1796656408; darn=lists.freedesktop.org;
 h=content-type:content-transfer-encoding:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=RgGQ1WlC9w0lPXYXip0YoZ0f3VlvRKR8qtDcJbmH1Fg=;
 b=X/Npw8KmbgEIrajZHmU/3V/hXgomJJuRaIItlNarjClf5yfiaGym1C5NGjlYS5C3Z5
 okGkMmjMs7d7cvYcJYhG5Txjuw9DkH0RiSp0nVTgz1RVdIo13DHXt7F4qF60AJa36gav
 gRfjBe++c5QPMaOk3G+CHpyJeepFSulOtNUfdpQ1A8ABys/RXgCxy+u4FLJjcTH/3jz6
 vIwSBkjmVkATIo16ME0GQ6/+86RNS4nYfbZyhdZTuChwLxNSEkne+EjSIwmMQbtmOEZs
 b/i3+/dhN2UIafsYA4GquVxSGs93UErBLx2FJEecEJomoSzOuW0k8ifnXPoLrP5lTsaF
 WGiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796051608; x=1796656408;
 h=content-type:content-transfer-encoding:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RgGQ1WlC9w0lPXYXip0YoZ0f3VlvRKR8qtDcJbmH1Fg=;
 b=tS+1TSCyW7ga3uoMZLCfQ4RDxxWEcb/muVLxfpFITqlcvN/uSUongfw4WFrVZIk1xk
 osI3z77ihTYdBGD4GKVJ9Y9lXiHsRxQUWNXun06JKWartPsPpTkgWPVYr8f7nAYfNJm1
 qIsSiPpbVbFjQA2dkkDVZUr2Jr7mSArScROTmTxKjlxCQAQm9oHxD7lL6Uk7I9/MXubk
 +IazPtqgqcCXsEUptc8w/v5EIK45cZ8SNKswPRh/uE2qdv7Z42D4ic5ziS1ldzVoqY0P
 mSxio/1qPVJmR6KyA4L/XmXS38prVHponVo3bOFEBJHVVh78hUZ1fUChxUUhX2ZwMBzM
 Ms9g==
X-Forwarded-Encrypted: i=1;
 AL+hErGndPAaqoxURMbDhZSiBOwD3UtrNgB3Qv+SPCNzNOLrInGJRLXYtxhFmD1Eo4511BPMb7iTgES72bk=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9L/0EtUVJCDaAI1dURXf59ePpfiRMGcxqqWcywkwfbf4SWbYFq
 +cShA8mgrJBg0V/+VCV7MY9BnpTkMSw/dlGvqYhvurCJZVhizqhIklQM
X-Gm-Gg: AZFdTZfn3Fex9N54T0OpFWL9pU0rurvKDqmIbUsJQ1ge7ox98R4484S2CfBPetDg6sP
 /Q1qUi0tgz4YHYv20yLWMOMfByrhihlggote06if9w3oY39+s0EUXTq71/g1bRgnhl7GqeVTgeB
 8tz5Nrl5J3INVN/XO4/EI1bNhQkq3JZjnuHp/f69K2HeUyTb9WUEXaALyabo6Don3oGfug7RLZs
 SymWgxtMOWndHKUj+uOnugZRFoWjWhBBnBjn+PFZ3CwoJu82sMRLofFNz+nszMKJPoFoJhwop5J
 jDHWi0gUB5hbfJzSGubM5ul2Lnare5UOI4kK2G66pialOkTJEHL4OlkqUND0YSJHY+xG1GPQ8xs
 pbOWlzVs7VkvyHuP9OSJR/k5LwLQ+tnHpsfePqUwy6N9a/qLP6XiSK1XsETofNV8pY8wlRdNFJV
 dSQaLBoSOZPDvowzgcrv1IBAh1jJmFZRTaM5oBe0nx9VPw/Ts8g5Rh4vwmwl6Aa/r101/ySmkwX
 SloBWNHfhWXbwPZ/MFg/UQah8iyg2vaaBRGEAkNXDOuhpXvt2J7CRCIvfXbX4YQGrwhqjWt5ZJq
 yf3jc8KpSZLc0ekboiZE9pCt3xM4svN1DI88iCJ/D//gE1geBc4iO9KWn1fmFSfKNR/z+BhNCVa
 UmXy8yD21UJt6M2aSNvV3STzOk8IPGU4h8ZMG4mgCvBOEdfPOuMFsj/ytlSMsiwXPpFv2ajpLWB
 1ruAK8dIfIePSdl4nwqSh76XCRpj+gn7az/18RSRmJtFcj/AgyN0yNH4gfVjHdOcPI6T2uPJSnt
 rb8egNxNeftdFKlUsfdSZk2mWGAhyRebxkY3upCRxSTqXdgLNk0yA==
X-Received: by 2002:a05:600c:46d3:b0:4bb:6687:5394 with SMTP id
 5b1f17b1804b1-4bb888097b0mr708062025e9.9.1796051607473; 
 Mon, 30 Nov 2026 07:13:27 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-7-250.dynamic.telemach.net.
 [77.38.7.250]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67fec7sm62344830f8f.26.2026.11.30.07.13.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 07:13:26 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 Maxime Ripard <mripard@kernel.org>, Daniel Golle <daniel@makrotopia.org>,
 Alastair D'Silva <alastair@d-silva.org>
Cc: Andre Przywara <andre.przywara@arm.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org,
 Alastair D'Silva <alastair@d-silva.org>
Subject: Re: [RFC PATCH 00/13] drm/sun4i: Add Allwinner A733 DE3.5 and DW-HDMI
 2.0 support
Date: Mon, 30 Nov 2026 16:13:25 +0100
Message-ID: <GqsRZPNfSYSCQ0c3lKWUbQ@gmail.com>
In-Reply-To: <20261130020758.3593663-1-alastair@d-silva.org>
References: <20261130020758.3593663-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dne ponedeljek, 30. november 2026 ob 03:07:45 Srednjeevropski standardni =
=C4=8Das je Alastair D'Silva napisal(a):
> This RFC series adds Allwinner A733 (sun60i-a733) HDMI display support:
> - DE3.5 RCQ DMA commit helper, planes, and mixer support
> - TCON TOP1 and TCON TV0 support with runtime PM
> - DW-HDMI 2.0 and TOP PHY support with system-control RESCAL calibration
> - Device tree bindings, SoC pipeline, and board HDMI enablement for
>   Xunlong OrangePi 4 Pro, Radxa Cubie A7A, and Radxa Cubie A7Z
>=20
> I am posting this early as an RFC because Daniel Golle expressed
> interest in collaborating on A733 display support, and we want to do
> that work in the open. There is no rush for maintainer review while the
> existing A733 patch queue clears.

Stop. Just stop for a moment. This is getting ridiculous, with all the
patches you sent in a few days. Some of them v2, with possibly no human
reviewer saying any word. This is a good way to become ignored.

sun4i-drm driver for DE2 and onwards needs architecture fix in order to
clear up technical debt accumulated over the years, when we didn't know
better.

Throwing AI task to add support for newer hardware only adds technical
debt. It just adds new code while keeping original as-is as much as
possible. Such approach just makes spaghetti code which is getting worse
and worse.

I actually have patches prepared, but of course, wide testing needs a lot
of time. Every detail have to be checked, on DE2, DE3 and DE33 devices.
It's comming close to the end. And of course, it will be splitted into 4
series. Main fix is to program registers at the right time, avoiding all
glitches which can be triggered in some cases. With that in, you'll see
that RCQ support becomes just opmitization, not a requirement.

When this series become relevant, e.g. when all prerequisite patches are
actually merged, my arch fix will be long posted. At that time, you will ha=
ve to
do just minor adjustments and new compatibles.

Jernej

>=20
> Tested on Xunlong OrangePi 4 Pro:
> - Cold-boot HDMI console (1920x1080)
> - X11 modesetting driver (/dev/dri/card0)
> - 60 Hz VSync page-flipping (modetest -v)
> - Multi-plane hardware overlays, alpha, zpos, and 10-bit RGB (AR30)
> - Dynamic mode switching (1920x1080, 1280x720, 1024x768)
>=20
> Radxa Cubie A7A and Cubie A7Z HDMI enablement is schema- and
> compile-tested only.
>=20
> Prerequisites (not yet merged in linux-next):
>   [PATCH 0/3] arm64: dts: allwinner: Add Xunlong OrangePi 4 Pro support
>   https://lore.kernel.org/r/20261125124407.4098345-1-alastair@d-silva.org
>=20
>   [PATCH] pmdomain: sunxi: pck600: Initialize pd->pck in probe
>   https://lore.kernel.org/r/20261127080625.1982574-1-alastair@d-silva.org
>=20
>   [PATCH v2] arm64: dts: allwinner: sun60i-a733: Add PCK-600 power domain=
 controller
>   https://lore.kernel.org/r/20261130005242.3366676-1-alastair@d-silva.org
>=20
> Alastair D'Silva (13):
>   dt-bindings: sram: sunxi: Add A733 system-control compatible
>   dt-bindings: display: sun4i: Document A733 DE3.5 display pipeline
>   dt-bindings: display: sun4i: Document A733 TCON TOP, TCON TV, and HDMI
>   soc: sunxi: sram: Add A733 system-control RESCAL support
>   drm/sun4i: Add A733 TCON TOP1 and TCON TV0 support
>   drm/bridge: dw-hdmi: Export dw_hdmi_phy_enable_svsret()
>   drm/sun4i: Add A733 DW-HDMI 2.0 and TOP PHY support
>   drm/sun4i: Add A733 DE3.5 RCQ helper
>   drm/sun4i: Add A733 DE3.5 planes and mixer support
>   arm64: dts: allwinner: sun60i-a733: Add DE3.5 and HDMI display
>     pipeline
>   arm64: dts: allwinner: orangepi-4-pro: Enable HDMI output
>   arm64: dts: allwinner: cubie-a7a: Enable HDMI output
>   arm64: dts: allwinner: cubie-a7z: Enable HDMI output
>=20
>  .../allwinner,sun4i-a10-display-engine.yaml   |   1 +
>  .../display/allwinner,sun4i-a10-tcon.yaml     |  19 +
>  .../allwinner,sun50i-h616-de33-planes.yaml    |  13 +-
>  .../allwinner,sun8i-a83t-de2-mixer.yaml       |  46 ++-
>  .../display/allwinner,sun8i-a83t-dw-hdmi.yaml | 142 +++++---
>  .../allwinner,sun8i-a83t-hdmi-phy.yaml        | 148 +++++---
>  .../display/allwinner,sun8i-r40-tcon-top.yaml |  44 ++-
>  .../allwinner,sun4i-a10-system-control.yaml   |   1 +
>  .../dts/allwinner/sun60i-a733-cubie-a7a.dts   |  26 ++
>  .../dts/allwinner/sun60i-a733-cubie-a7z.dts   |  26 ++
>  .../allwinner/sun60i-a733-orangepi-4-pro.dts  |  32 ++
>  .../arm64/boot/dts/allwinner/sun60i-a733.dtsi | 186 ++++++++++
>  drivers/gpu/drm/bridge/synopsys/dw-hdmi.c     |   3 +-
>  drivers/gpu/drm/sun4i/Makefile                |   2 +-
>  drivers/gpu/drm/sun4i/sun4i_drv.c             |  10 +-
>  drivers/gpu/drm/sun4i/sun4i_tcon.c            |  74 +++-
>  drivers/gpu/drm/sun4i/sun4i_tcon.h            |   8 +
>  drivers/gpu/drm/sun4i/sun50i_planes.c         |  98 ++++--
>  drivers/gpu/drm/sun4i/sun50i_planes.h         |   5 +
>  drivers/gpu/drm/sun4i/sun60i_de35_rcq.c       | 220 ++++++++++++
>  drivers/gpu/drm/sun4i/sun60i_de35_rcq.h       |  44 +++
>  drivers/gpu/drm/sun4i/sun8i_csc.c             |   3 +-
>  drivers/gpu/drm/sun4i/sun8i_dw_hdmi.c         | 114 +++++-
>  drivers/gpu/drm/sun4i/sun8i_dw_hdmi.h         |   7 +
>  drivers/gpu/drm/sun4i/sun8i_hdmi_phy.c        | 333 ++++++++++++++++++
>  drivers/gpu/drm/sun4i/sun8i_mixer.c           | 200 +++++++++--
>  drivers/gpu/drm/sun4i/sun8i_mixer.h           |  31 +-
>  drivers/gpu/drm/sun4i/sun8i_tcon_top.c        |  61 +++-
>  drivers/gpu/drm/sun4i/sun8i_tcon_top.h        |   3 +
>  drivers/gpu/drm/sun4i/sun8i_ui_layer.c        |  12 +-
>  drivers/gpu/drm/sun4i/sun8i_vi_layer.c        |   6 +
>  drivers/gpu/drm/sun4i/sun8i_vi_layer.h        |   2 +
>  drivers/gpu/drm/sun4i/sun8i_vi_scaler.c       |   3 +-
>  drivers/soc/sunxi/sunxi_sram.c                |  18 +-
>  include/drm/bridge/dw_hdmi.h                  |   2 +
>  35 files changed, 1736 insertions(+), 207 deletions(-)
>  create mode 100644 drivers/gpu/drm/sun4i/sun60i_de35_rcq.c
>  create mode 100644 drivers/gpu/drm/sun4i/sun60i_de35_rcq.h
>=20
>=20
> base-commit: 3ce19e522a53b81f208b340b30534515f7f12b9c
> prerequisite-patch-id: 309a5a3ca5b216915907263dea7024263abf1d1c
> prerequisite-patch-id: 55e543b9854c7ae2fa86969233d05ccadd3792e9
> prerequisite-patch-id: 4a4aed175e3d69b1962a9225cd0eb47cdad600fc
> prerequisite-patch-id: b302709123a938272f5ddc8f88e269c0ef3e7cf3
>=20




