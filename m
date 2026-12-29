Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C5E606A330
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 09:54:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=7qvI5Xfm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6462210F46F;
	Tue, 29 Dec 2026 09:54:20 +0000 (UTC)
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com
 [209.85.218.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 68F1310F2F9
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 09:54:14 +0000 (UTC)
Received: by mail-ej1-f50.google.com with SMTP id
 a640c23a62f3a-c59fa9b695aso839065866b.0
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 01:54:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798538053; cv=none;
 d=google.com; s=arc-20260327;
 b=edDZltI7AaIzjk53VfaSfaoHvoTHuSYUxcQy1KYUz4eocqh8kzCuC++1LmbCtTl+83
 sGCnSzNJnoHMMf2wOoH1+9ilJ2AsucVls/jRzu0IoIbXxBqC7ALPph+lX8TZHju8IrMs
 g6jFBjeBFLfw4+KFAhqyzRj5s0bSXQwWIFHsmXD5MGurM55kFL+TQ4EVH/jSNOLO3Z4L
 KybLXL6feMTL0E4y+zIzlAxOnuBIhc/OZBWsUeG3PUpX7V2sDmnRWNU/CDIvdnx9kOU2
 wiA8FTNsrkpCJ3uyJnyRTWqixMzkVI9tjBV2rVn2Zpn0oItMoaCT1culhGQVYnojHuoc
 OEVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Sz0wAG5v+q2qoAZB8717D2qU1kyBCFGj5dBGBXnPKFw=;
 fh=kUvlU1YBCcaTIPXlqp4mP1O69S39cJXNRVYRVr+oAuI=;
 b=ieUJLa9L7UrZ0iQVMaU90u1X3qzHJf7VC/JKroteup92gwPjX0t2+8ptwoqToFkVYy
 sSRbzAxTByw62FUscDo3+FvUfgj2XUFc9LRqP4S+Hxi0jRyT4enJ9lMb00CpdkKRQPG+
 6Vyv2uH+prWYb9BUOqZrdr+PH1hg7xu6eym8hdy4jViFP1Wx/g8JkYHTsuwwxTfIAiKU
 8Yq6a/nUcUB+CVL1blqdt+wGzx3N3RoXUwjn6jdr/CzLRWk6ss+e2cBCy91YqR/hJJat
 6qlLnD3InPY0XJnY9/7ZXbyK3TDvU6X4xZ57AnVjNzm1wd5eRVjJjr0Ctd2aYDir6CM9
 prdg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=flipper.net; s=google; t=1798538053; x=1799142853; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Sz0wAG5v+q2qoAZB8717D2qU1kyBCFGj5dBGBXnPKFw=;
 b=7qvI5XfmxgvkkBz4V14tm55WYU1qwJ+S4/YRzZi8MDWd1j5JIGXGA1kgNJfEOBb5mh
 rPb/+EYWJXr+8zKfknbQwlHj4T917aAceZ4gB5DerETHlNeQKQyxKtroBW3gkf9KKY/g
 LC4GJiSm7mvUQl2FtC+/2sZ0pAHTB/wj5Ghvn8gFPmjghsvlTZRP7l8r8yWb+iK4ERMU
 36g087hKfHUG5YOBspG2GpXF2sTGL3yOErB9+PPk3GwZ6qjmEJ/LJthnnnKny8nYrLv+
 X9z25iHLI9MS88qDTncoFlqZuXSjtfjGmLAGwvRz9IiWeO6/dIZ4W7/o2DO8xuBf1taP
 h/ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798538053; x=1799142853;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Sz0wAG5v+q2qoAZB8717D2qU1kyBCFGj5dBGBXnPKFw=;
 b=kb2UNVCLJFnzTx7o4HpSVgb2QHt63PfqiciQ9Zmfiry9l3/NtZfnxP/8+Xdy9Ubxw5
 taY6ymEkoEHZf0TwrhnsKYm3UMj44o+7+8FEZuC21VUIcKtkH2O2CMCpuifqQ2Tcb7wC
 ioHuaaXNFAAbgn1ktNd8cbYqT0TkuGgTgQSvgO7WVbvaGJ7hryJL74PEKfYf4Wi7rDHi
 M/xeA6adIZGMKB/rUI92dn8eCYB1HJx063vQxAs/ruso6U6WQB2EbPpeZBsRp5dOaqbA
 PeDbzecnou2E+s4tIidkcHx0CPHr4xachmzeGm7dEC/0tynGCEtipniKu+GizdoQ9e+n
 8bmA==
X-Forwarded-Encrypted: i=1;
 AL+hErETXZHVToVtCPXRc93BE7UpuUMUfvPZY5eKihJbgsIvzZjk1aNBlIRY8/VrCmAJWUVhvlfky0fODg4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH3JjeAlrlputx3xBIovXBlUXuGrM8nFhynvE1o6KHl3Uk+V2yQ
 9pbIkClVzRyhnZROSjfwJVpYpLfDIdwsDfeLuruYTE12HqjkEJmXN5KX3gN9lRUgkOg4DZEdRfu
 ci0123KiUl3yHHQ/HDe/7C/2PiFnG1i5cWFfc7L915A==
X-Gm-Gg: AZFdTZcA19+f+dss7l3TfhDJrnQPE7CGUPFFhy8hvVKzXZ49naNtzbj01Iod1SML4No
 6CzRZK2KzcodqZ8jNWH8YzImfATFtYVrSeyi969/bIvhK2kxLKfYU10Q0OYVII52HQOpwYDnNoV
 xJ7LiGFHrzpbxD+JbJgYZkIxqNGQk5JdTOQOfGZ35BFX3zzcgWyJR9hnF3P4FeJ5VCqmYhXO/A6
 qF+40D0TBAhPYQpkJBCp2c4XU3hlIQyZoxen1p/RCVEkop9wGOJSur6io/j1JtTxVM5iVkEA5Tk
 VgcpywENCAjSXY509IF6saF2xv2wq4K5MenUFh4WreVlA/K/RtsfFBTJC5Uo3TvjwVp8bg6IeUA
 2dB43yjqcMmi+UxsdeLxFqOZcdrTq61spFqCGEWUnNEb/74255U+rnaDyqELf5wxaAIldkiO0+l
 i3wPKKWqlbV76IaxWll+rRlDyUSF+lAqJ4HVNE
X-Received: by 2002:a17:907:1611:b0:c56:cc8e:ea51 with SMTP id
 a640c23a62f3a-c59ea5d8a99mr1204203366b.6.1798538052684; Tue, 29 Dec 2026
 01:54:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
 <20261224-rk3576-hdmi-supplies-v1-2-de2670cf7eb9@flipper.net>
 <7a019787-b853-4906-b12e-d3b2f44de0f4@rock-chips.com>
In-Reply-To: <7a019787-b853-4906-b12e-d3b2f44de0f4@rock-chips.com>
From: Alexey Charkov <alchark@flipper.net>
Date: Tue, 29 Dec 2026 13:54:01 +0400
X-Gm-Features: Aa3M54rqg0OtCKQHW6Kkp0KeRQnQY-fGogPCw8X_cOBEgNCzpyStZkXKQZnbaU4
Message-ID: <CAKTNdwF75OXU5xPn1cceN67GEMjbSYztPy9tJXTkqAmiS_Q+Bw@mail.gmail.com>
Subject: Re: [PATCH 2/6] phy: rockchip: samsung-hdptx: Manage the PHY supplies
To: Damon Ding <damon.ding@rock-chips.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 dri-devel@lists.freedesktop.org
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Damon,

On Tue, Dec 29, 2026 at 1:36=E2=80=AFPM Damon Ding <damon.ding@rock-chips.c=
om> wrote:
>
> Hi Alexey,
>
> On 12/24/2026 9:06 PM, Alexey Charkov wrote:
> > The PHY supplies have so far only stayed on because boards mark them as
> > always-on or boot-on, or because the regulator driver failed to report
> > them as enabled. Once a supply rail is reported correctly and nothing
> > holds it, the unused regulator cleanup switches it off, even while the
> > PHY drives a display. On RK3576 EVB1 this cuts the PHY's 0.75V rail
> > under an active HDMI link: the display loses its signal for good, and
> > the system locks up once the display gets switched off.
> >
> > Get the supplies at probe, and keep them enabled while the PHY is in
> > use, i.e. runtime resumed along with its clocks. Besides the PHY core,
> > the clock framework resumes the PHY around its callbacks, so this also
> > covers the PLL being used as a clock regardless of the PHY ops,
> > including rate changes on an unprepared clock.
> >
> > Additionally keep the supplies enabled while the PHY is initialized, fo=
r
> > consumers which depend on them even while the PHY sits idle, such as th=
e
> > HDMI controller, without keeping the PHY clocks running for them.
> >
> > Signed-off-by: Alexey Charkov <alchark@flipper.net>
> > ---
> >   drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c | 47 ++++++++++++++=
++++++++-
> >   1 file changed, 46 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c b/driver=
s/phy/rockchip/phy-rockchip-samsung-hdptx.c
> > index 515646f9cb64..dbfa7e8e53c9 100644
> > --- a/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
> > +++ b/drivers/phy/rockchip/phy-rockchip-samsung-hdptx.c
> > @@ -20,6 +20,7 @@
> >   #include <linux/pm_runtime.h>
> >   #include <linux/rational.h>
> >   #include <linux/regmap.h>
> > +#include <linux/regulator/consumer.h>
> >   #include <linux/reset.h>
> >
> >   #define GRF_HDPTX_CON0                      0x00
> > @@ -418,6 +419,7 @@ struct rk_hdptx_phy {
> >       struct clk_bulk_data *clks;
> >       int nr_clks;
> >       struct reset_control_bulk_data rsts[RST_MAX];
> > +     struct regulator_bulk_data *supplies;
> >
> >       /* clk provider */
> >       struct clk_hw hw;
> > @@ -430,6 +432,11 @@ struct rk_hdptx_phy {
> >       unsigned int lanes;
> >   };
> >
> > +static const struct regulator_bulk_data rk_hdptx_phy_supplies[] =3D {
> > +     { .supply =3D "avdd-0v75" },
> > +     { .supply =3D "vddio-1v8" },
> > +};
> > +
> >   static const struct lcpll_config rk_hdptx_frl_lcpll_cfg[] =3D {
> >       /*                                |              pms             =
|      sdm       |      */
> >       /*         rate, lcen, pien, cken, mdiv, mdafc, pdiv, rdiv, sdiv,=
 deno, nsig, num, sdcn, */
> > @@ -2200,7 +2207,29 @@ static int rk_hdptx_phy_validate(struct phy *phy=
, enum phy_mode mode,
> >       return rk_hdptx_phy_verify_dp_config(hdptx, &opts->dp);
> >   }
> >
> > +/*
> > + * Consumers may depend on the PHY supplies beyond the PHY being in us=
e, so
> > + * keep the supplies enabled while the PHY is initialized as well.
> > + */
> > +static int rk_hdptx_phy_init(struct phy *phy)
> > +{
> > +     struct rk_hdptx_phy *hdptx =3D phy_get_drvdata(phy);
> > +
> > +     return regulator_bulk_enable(ARRAY_SIZE(rk_hdptx_phy_supplies),
> > +                                  hdptx->supplies);
> > +}
> > +
> > +static int rk_hdptx_phy_exit(struct phy *phy)
> > +{
> > +     struct rk_hdptx_phy *hdptx =3D phy_get_drvdata(phy);
> > +
> > +     return regulator_bulk_disable(ARRAY_SIZE(rk_hdptx_phy_supplies),
> > +                                   hdptx->supplies);
> > +}
> > +
> >   static const struct phy_ops rk_hdptx_phy_ops =3D {
> > +     .init      =3D rk_hdptx_phy_init,
> > +     .exit      =3D rk_hdptx_phy_exit,
> >       .power_on  =3D rk_hdptx_phy_power_on,
> >       .power_off =3D rk_hdptx_phy_power_off,
> >       .set_mode =3D rk_hdptx_phy_set_mode,
> > @@ -2480,6 +2509,7 @@ static int rk_hdptx_phy_runtime_suspend(struct de=
vice *dev)
> >       struct rk_hdptx_phy *hdptx =3D dev_get_drvdata(dev);
> >
> >       clk_bulk_disable_unprepare(hdptx->nr_clks, hdptx->clks);
> > +     regulator_bulk_disable(ARRAY_SIZE(rk_hdptx_phy_supplies), hdptx->=
supplies);
> >
> >       return 0;
> >   }
> > @@ -2489,9 +2519,19 @@ static int rk_hdptx_phy_runtime_resume(struct de=
vice *dev)
> >       struct rk_hdptx_phy *hdptx =3D dev_get_drvdata(dev);
> >       int ret;
> >
> > +     ret =3D regulator_bulk_enable(ARRAY_SIZE(rk_hdptx_phy_supplies),
> > +                                 hdptx->supplies);
> > +     if (ret) {
> > +             dev_err(hdptx->dev, "Failed to enable supplies: %d\n", re=
t);
> > +             return ret;
> > +     }
> > +
> >       ret =3D clk_bulk_prepare_enable(hdptx->nr_clks, hdptx->clks);
> > -     if (ret)
> > +     if (ret) {
> >               dev_err(hdptx->dev, "Failed to enable clocks: %d\n", ret)=
;
> > +             regulator_bulk_disable(ARRAY_SIZE(rk_hdptx_phy_supplies),
> > +                                    hdptx->supplies);
> > +     }
> >
> >       return ret;
> >   }
> > @@ -2557,6 +2597,11 @@ static int rk_hdptx_phy_probe(struct platform_de=
vice *pdev)
> >       if (ret)
> >               return dev_err_probe(dev, ret, "Failed to get resets\n");
> >
> > +     ret =3D devm_regulator_bulk_get_const(dev, ARRAY_SIZE(rk_hdptx_ph=
y_supplies),
> > +                                         rk_hdptx_phy_supplies, &hdptx=
->supplies);
> > +     if (ret)
> > +             return dev_err_probe(dev, ret, "Failed to get supplies\n"=
);
> > +
>
> I'd prefer to enable the supplies at probe time, not in runtime ops or
> phy_init/exit. The HDPTX PHY PLL can be used as a VOP clock source even
> when HDMI is not enabled.

That's interesting. I presumed the HDMI PHY PLL is tightly coupled to
the rest of the HDMI pipeline. Would it also work for driving the VOP
pixel clock while outputting via DP, with HDMI either disabled or
driving a TMDS display with a system PLL as its dclk source?

None of the existing boards enable this scenario. If it's potentially
workable I'd love to give it a try, as that would open up some much
needed flexibility for DP (especially once we get to the MST support
enablement).

Best regards,
Alexey
