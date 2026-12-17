Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CE7D606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=FkPaGGBr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E560E10E37F;
	Thu, 17 Dec 2026 13:25:57 +0000 (UTC)
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com
 [74.125.224.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3C17710E37F
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 13:25:51 +0000 (UTC)
Received: by mail-yx1-f41.google.com with SMTP id
 956f58d0204a3-680b4095ddaso739448d50.0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 05:25:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797513950; cv=none;
 d=google.com; s=arc-20260327;
 b=QKfbF/GKK0shfpHnctTcA4y0TOiTYwdvrpES9Mb7JpoNPr8g1EFuDhFvoD9PY+Z4Dv
 Ju07z7YPji7DslkBHNzdvRKhuYUP8cOXv31B1E7v93jGIzRBTT5LPrJTRGtl6AlrhWtt
 2JfG3/q6xq/NGgbs9lLmmJqQX0n95mkC/A7hq+sY3WXNVjGLi43LMyII2vk9YhZVWj/m
 1CVzdCdGd2T3SGzb0Vmp1Idh2YXH08UPbvhOwym2dCcHV72267nOr5WS+gXTpfCwkaNJ
 WDua54nuW4uy9MxAQ6F5lMItx7eS/6I/GeAJEhwUPa+H3jtZERO75PnDIDb9V1X6q0mJ
 ppIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=02N706TOIkzInbAPjqQNI7r/3yMk2cw2N36VOkm2wck=;
 fh=OMuk/hU8hbz4lacb6B5trRs/RQn5AngG5v3ueeC6saY=;
 b=aPXnX4CL94XoyvSXeJCxF9VlvBX8rLH7vqOsu1nUTjUG/vahhrdVF2mfoNnIDewoww
 fmd0oi23+OnfmeCGmbfWCxbco7cGgt6EXbNawUcmwjZoAOrSTSRJGRsEe+mqVAh2Y+Xn
 dFq7wuTgmxLoNlbBZLcIwNr5K4pLvziV4gylSA2C8dxNhUzjOvx7yf7jK6/YRLoYvTza
 BNou2FV5RheSMkHpfxAfEGkbiBLfpaVEkywWFAd8eqgEV0mKw3iA0+RXmUHgO+jgWZvk
 FJ6EfGZJ3Mr67bWCPMD04qKPtxen0L+SLajROMN/atMzBGWA17+kGHQwDtRa2lov4ChP
 NHSA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1797513950; x=1798118750;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=02N706TOIkzInbAPjqQNI7r/3yMk2cw2N36VOkm2wck=;
 b=FkPaGGBrJMIsj+CuCYO9M7KyDNqz0pZypI/wBup90xXXk5KhxkPIhXAPAjVi0HeBMt
 P93Z6Ci2kzQHEVINshM4jozVk9cO+faOAOL9c4DTGrqPt8C9Kf0gKIWVO945MvYy8cMo
 Pk07BFM7vYKRzivR26N3oSnLIVDgFGBLh1sx8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797513950; x=1798118750;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=02N706TOIkzInbAPjqQNI7r/3yMk2cw2N36VOkm2wck=;
 b=kKuduDqT3W2uoh/egicXh7odpnqpVvsndq4IhArIS2Lnu86v+m1uDtmvDKxn/DE7Je
 lKzZ4nVDt1XpT263NaxOICRtvT5VEEqI41azMYue9kyKG9Hvt/NoMecx8MNk2Cbeyhyo
 FE9hxkJAMqvbKitWKL/HfEskTMw8Tpok6PW6zK4xWZCseWU0KdT9aiAfSWJVw0PDbQ73
 83iriKnz5Dnh6u3p9i/eIMwnT/bk+68r7jDzJvsD7neKbVR3fDP5aWKEUIwHx3+hzWWs
 ukMeKeNl1ZTo67YV5rIUDi8Ln92PlAsgeBwM0mRp/e/9IspA0wkzhTJJq/2SixT2N3/g
 polA==
X-Forwarded-Encrypted: i=1;
 AL+hErFm2sPnv7rId4XpS1LkNmld7dqtlO4Tnt1rptLcNK9X/Rr/LgSnvXteeIuIQMCxD2l/zl9W0hAF4Fw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHCKPc2Ui8awstIjE0CYLyJ280dGvmnC9EPHiIsR3Da9/PXHtxw
 cS8wv2ISXvpCtmItfoAciqJg6bh5VqpMsd52bjjhyOc/hGt95SyAsUQ56LFOr/sNJ45BP/ggacn
 ticmwoXIyeczpEP7qWVqyGTH27Ma0qqHjYXILj5oEkQ==
X-Gm-Gg: AZFdTZcrOKNtUbxRTFOgxY8MKzCY5qq5gSttAKcN1rqSFS8RqzPK1MugC7/JeYOTsH2
 THJFnZaYaUFFl+swtTckGeSA4egqDSOAXZmFzrkLRfmpc03zHYNcTOscf7mM7sQurXyp3sVkW7n
 40lgkqo++Mr9cVQ7h/pg916ohd5fDyLD4+KvJQK+kz1Yy1LCwtEzCSVyZq4hDVe5tuobyzofbQ5
 0W9+IFUxBuHdp8erB0N2omy98rFo0v6N2uEhGzcvkr3NzIgO6pipxYIip/ZkzZiMxQ7S+4muw4U
 80Lxq3m1FVQTjjK5Atj7qFFWPkX6sPHDYoZhAT8VlcjcBy8PJnNQ/3q//Hh8aCj43AVIEH55Zu/
 93GcFzOOHTgEV/Mw9gbEn7Ml5d3HKztYSPVsgoLfZe7UZokxr2oRW/xsCjUlxyxgeO52DIttevk
 4SUrMGOfPsU2xP
X-Received: by 2002:a05:690e:4510:10b0:680:95b3:5fe5 with SMTP id
 956f58d0204a3-680bd5abe83mr477860d50.30.1797513950152; Thu, 17 Dec 2026
 05:25:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211143522.1625424-1-dario.binacchi@amarulasolutions.com>
 <20261211143522.1625424-3-dario.binacchi@amarulasolutions.com>
 <179732852525.298758.15646485013440395581.b4-reply@b4>
In-Reply-To: <179732852525.298758.15646485013440395581.b4-reply@b4>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Thu, 17 Dec 2026 14:25:38 +0100
X-Gm-Features: Aa3M54rRRQBsd2ADBOgTEsUOprZIFJ0zFDHXNXT0RCmxvVqYjmvBsa6wRJhN8FU
Message-ID: <CABGWkvpkJf58W5N1kEYr-yNKBRoPbi5JidjSr=YrRL=AYSLg7g@mail.gmail.com>
Subject: Re: [RFC PATCH v3 2/6] drm/mxsfb: Use the bridge connector
To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Maxime Ripard <mripard@kernel.org>, linux-amarula@amarulasolutions.com, 
 michael@amarulasolutions.com, 
 =?UTF-8?Q?M=C3=A0xim_Pedraza_Padilla?= <maximpedraza@gmail.com>, 
 simon.holesch@bshg.com, David Airlie <airlied@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Marek Vasut <marex@denx.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Simona Vetter <simona@ffwll.ch>, Stefan Agner <stefan@agner.ch>, 
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org,
 imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Luca,

On Tue, Dec 15, 2026 at 10:55=E2=80=AFAM Luca Ceresoli
<luca.ceresoli@bootlin.com> wrote:
>
> Hi Dario,
>
> On 2026-12-11 15:35 +0100, Dario Binacchi wrote:
> > The state readout of a connector is implemented by the bridge
> > connector helper.
>
> Even if you didn't need SRO, this patch would definitely be worthwhile! :=
)
>
> > Use it, as the LCDIF driver already does, in place
> > of the connector each bridge creates on its own.
> >
> > Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> >
> > ---
> > The bridges used with this driver have not been checked one by one
> > for DRM_BRIDGE_ATTACH_NO_CONNECTOR support.
>
> Thanks for clarifying that. I'll be glad to add by R-by when that is done=
.

Done. As far as I can tell from reading the code, all bridges
connected to this driver
in the in-tree DTs handle the flag. I only tested the BSH board
(samsung-dsim and a panel).

I built the in-tree dtbs of the SoCs using this driver, overlays
included, and followed the graph
from the LCDIF. Here are the results.

Forward the flags to the next bridge:
  - lontium-lt9211
  - lontium-lt9611
  - lvds-codec
  - nwl-dsi
  - samsung-dsim
  - tc358762
  - ti-sn65dsi83

Don't create the connector when the flag is set:
  - adv7511
  - lontium-lt8912b
  - simple-bridge
  - tda998x
  - ti-sn65dsi86
  - drm_panel.c (all the panels)

Requires the flag:
  display-connector

This shows the relevant lines:

  git grep -nE -A1 'drm_bridge_attach\(enc|& DRM_BRIDGE_ATTACH_NO_CONN' \
      -- drivers/gpu/drm/bridge drivers/gpu/drm/drm_panel.c

I will update the note in v4.

Thanks and regards,
Dario
>
> Thanks for converting yet another driver to the drm_bridge_connector!
>
> Luca
>


--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com
