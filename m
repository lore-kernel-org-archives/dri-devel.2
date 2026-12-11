Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DBE2606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 07:50:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nw5b9QLq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8BD67112591;
	Fri, 11 Dec 2026 07:50:24 +0000 (UTC)
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com
 [74.125.82.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF17010E679
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 07:50:17 +0000 (UTC)
Received: by mail-dy1-f178.google.com with SMTP id
 5a478bee46e88-3866a784546so784308eec.0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 23:50:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796975417; cv=none;
 d=google.com; s=arc-20260327;
 b=oMxwmuGEBS8AbjJQIGr2O4vn0vvsy5jAQXNb06Ra/icXA4DqWFew8QPQJluNc7NDvL
 4t84DnSX1vnFSHcgcp3Bxi6PBlDs6TDP7uArnlDRQAUv+hX37a5ubOCycZw8Yqxhq8Vs
 gvuDNaCEmJTgfKSz2CbW3Jl4XoVw8ta8dqCwMekUnGLc1yJW2KT/bxckpfuqgXBilosb
 9P/6ODoAH+4133zOU+NrWgHW52qZ4qDN/dhVWpb3hZBzuWvopWZSX78WbaEHRo4tTfK9
 C2MYYatimusBijPEQLwhn3F0cDqycCpUEj1Fhe5XRGyMtwalM0r+sD+OhfqhC6nJDBgI
 DgCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=MurSw15h8tDUeMX0/s9lPIlzCGnsQvU557SmhiVGaBk=;
 fh=bGjSPvqfVcv5ImwXVZabPGE658+0uE34SAkWibkOr2A=;
 b=We52Gb9o8ZYDiefsxFJVsbokMGrrn+hvWyIqIh/iUyHW0zoYRRJM78a+6rGAjJBP0w
 5yo7Hok8UPowCxH6DRApUQ3aFrK4/fiLLHqlXKVbxwSmaIdBueNyxly0oaskGlTpt2lE
 WU0M9Zn1Uq9gIP+c4dMCNzaJNAF4/FYynNcNYxFd1DlhnCtZl6Q5KiL7mQHpsumif+1l
 e7Z0KRqWdzEs3hWtqjIDaNHHle15GnNTx+eT3S2Ak8gVlySqRMZ9Pubsfg8fEJh0qmlI
 xCTatYvysI0ATNDrw2KCRf3VOV1wX3ngxpdXBUHGrFd4oUahalgUxP6tJbOq/bQmx9nD
 kleA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796975417; x=1797580217; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=MurSw15h8tDUeMX0/s9lPIlzCGnsQvU557SmhiVGaBk=;
 b=nw5b9QLqA4/q2w5csvKJhKf0j3tCVye/GcOpvzHhHru+E6lW/Q6kv6hXTw5glb0waH
 yERSuUiYA7OEDpBRwsZnWdYrnIoYYPA4Njsf7Gl8HKULU8MN1dykHmN05OqmIi5VnYfa
 l0s86+C9j+75HLy/89gkmR4Xq6q06gZCZxcB0rKK3wDj719T5PQi+ayezsm0ugKaKR1O
 2XiXm4ksY0r64OSDAFhdZuT53CzuWgXV5Q2VRKUx/p7mPeAF/QhuuzJEDYutYl77hUVs
 DBhUPM9PFhYGyB27rMa6Cx4Y0Z6raWUPXzNXf9bzm0WGmpW/2G3l9Cpd1PSfcOcaM68V
 51nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796975417; x=1797580217;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MurSw15h8tDUeMX0/s9lPIlzCGnsQvU557SmhiVGaBk=;
 b=GTHujsQUeElMht6CwGzO/ZMjgLnoOwaLDCkpqBVnu3/Oeb0JIPyJc5X7ebYwbNfX8p
 vrh52ZI+ishoAKWfF98EXnZcNZOPPP6FopoZV7xxnbUMZUrUm6uLSmC+SXFOJwqi5va0
 n0rIuarfk1XM2rkVDDswt9hsbO990vWjOGoX+S6DK7TJvfYMxmzxVaBB1v7oHfTKNBYf
 9e2JaXTIpWyBwPtUk7PjIZV0B8OuDkkHMW+tFyLknq4vBl/M+kCjx9LvTPR4vs03z15m
 5Xf0/BCgH4bGF/ZnbZS0JcrTJWvMIQDhsFcbRqx59TojX8b17IOoyEkPXSKALE9MS9Ga
 gspw==
X-Forwarded-Encrypted: i=1;
 AL+hErFSLuGfwcXHx8Nd3YRbE4rw/Qntb5LutXe/wvKz+Ov6YGKgS65+6xJkuc7n6Bqq4c1I6yO5wr8K5FI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGfi/4Prdo34IY8Jg+PKGVxaQm8wT2e5J44hcAC98xJeROkzO/5
 XHbSdIKj41NExzBI7IG2Z3Vmb0z27hmiKuVPzQAQLGrHko1ww1KwfR0Ppch1W34mBjSycm6Q1OX
 Ut4e1ITX2ONkmV6CJvFIqOnYp1GV1UFU=
X-Gm-Gg: AZFdTZfQSbVumPQMyPHDanEOk4yr3YfBnNv8XfJkF3KX0OICSpeho7lHYicqyflHlq1
 UAxdHKc33kgALPYNM0zQILgqHaXH8YKJjjbbURo2ARTvFZkH0paml7cgpBUMGDCe3d7g8Oq3noK
 7zHsltahQk06x/xUullOsgwhke+198vW3pV2gFsGcUcZaO/pugGR6tBlNfh4392fuswCAD/FkYU
 GvMUrVdsOPEGcO9/d/pL1uaznd6WRukt9aAneOCc2Jy3necMzU6J9NXFzV0GxJqT77K1bQ6jZ+U
 davH71UfPyoug4uvoa1haiqNomeAkR/sDlP60AcLfweTB3lZDz3yGQxKHGM3lYpWp3X7r5xd5SA
 SZ3FxM/P8t/g6XZIFlYID8IhB1v/sdQ2s19KRoSMgG25qHRxioioBGce0dZHYorlrRRZ6rMOmuS
 GXWyM8k4dqz0DSDWI2cj+OkSort80reI2cLm03Brl8h2icZxwBlLs=
X-Received: by 2002:a05:7300:72d1:b0:386:c666:ec45 with SMTP id
 5a478bee46e88-389e35ab218mr1719436eec.12.1796975416890; Thu, 10 Dec 2026
 23:50:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208124141.181932-1-clamor95@gmail.com>
 <20261208124141.181932-13-clamor95@gmail.com>
 <3VjPGxS3QR-g77Z1Fz7bbQ@nvidia.com>
In-Reply-To: <3VjPGxS3QR-g77Z1Fz7bbQ@nvidia.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Fri, 11 Dec 2026 09:50:05 +0200
X-Gm-Features: Aa3M54oQcxaONid84TwrytEmkH_81XIvjN4rJidbXO9wi6RcKfqgMV4tqDxZI8w
Message-ID: <CAPVz0n19L5xrCVAwobLXanV=0O=PZqr5Zv6BZ9WLRAUa9-SraA@mail.gmail.com>
Subject: Re: [PATCH v10 12/12] drm/tegra: Add support for 8-bit CPU interface
To: Mikko Perttunen <mperttunen@nvidia.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, 
 Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=D0=BF=D1=82, 11 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 09:3=
1 Mikko Perttunen <mperttunen@nvidia.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Tuesday, December 8, 2026 9:41=E2=80=AFPM Svyatoslav Ryhel wrote:
> > The display controller in Tegra20/30 SoCs features an 8-bit SPI interfa=
ce
> > that closely resembles the MIPI DBI Type B protocol and is referred to =
as
> > '8-bit CPU'. Each display controller provides two such interfaces, whic=
h
> > can be used to send MIPI DCS commands to initialize and control the pan=
el
> > while image data is transmitted via 16/18/24-line RGB.
> >
> > The '8-bit CPU', although being the DC interface, is modeled using a
> > bridge framework for flexibility and convenience. This implementation d=
oes
> > not change the existing codebase besides registering the bus.
> >
> > Suggested-by: Mikko Perttunen <mperttunen@nvidia.com> # DC command tran=
sfer
> > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > ---
> >  drivers/gpu/drm/tegra/Kconfig  |   1 +
> >  drivers/gpu/drm/tegra/Makefile |   1 +
> >  drivers/gpu/drm/tegra/dbi.c    | 569 +++++++++++++++++++++++++++++++++
> >  drivers/gpu/drm/tegra/dc.c     |   4 +
> >  drivers/gpu/drm/tegra/dc.h     |   3 +
> >  5 files changed, 578 insertions(+)
> >  create mode 100644 drivers/gpu/drm/tegra/dbi.c
> >
> > diff --git a/drivers/gpu/drm/tegra/Kconfig b/drivers/gpu/drm/tegra/Kcon=
fig
> > index 8a3b16aac5d68..6f57fd3985edc 100644
> > --- a/drivers/gpu/drm/tegra/Kconfig
> > +++ b/drivers/gpu/drm/tegra/Kconfig
> > @@ -12,6 +12,7 @@ config DRM_TEGRA
> >       select DRM_BRIDGE_CONNECTOR
> >       select DRM_DISPLAY_DP_AUX_BUS
> >       select DRM_KMS_HELPER
> > +     select DRM_MIPI_DBI
> >       select DRM_MIPI_DSI
> >       select DRM_PANEL
> >       select FB_DMAMEM_HELPERS if DRM_FBDEV_EMULATION
> > diff --git a/drivers/gpu/drm/tegra/Makefile b/drivers/gpu/drm/tegra/Mak=
efile
> > index e399b40d64a1d..ae7fccb3d6421 100644
> > --- a/drivers/gpu/drm/tegra/Makefile
> > +++ b/drivers/gpu/drm/tegra/Makefile
> > @@ -18,6 +18,7 @@ tegra-drm-y :=3D \
> >       hdmi.o \
> >       mipi-phy.o \
> >       dsi.o \
> > +     dbi.o \
> >       sor.o \
> >       dpaux.o \
> >       gr2d.o \
> > diff --git a/drivers/gpu/drm/tegra/dbi.c b/drivers/gpu/drm/tegra/dbi.c
> > new file mode 100644
> > index 0000000000000..0f13505cdf0d0
> > --- /dev/null
> > +++ b/drivers/gpu/drm/tegra/dbi.c
> > @@ -0,0 +1,569 @@
> > +// SPDX-License-Identifier: GPL-2.0
> > +/*
> > + * Nvidia Tegra20/30 MIPI-DBI Type B host driver
> > + *
> > + * Copyright (C) 2026 Svyatoslav Ryhel <clamor95@gmail.com>
> > + */
> > +
> > +#include <linux/bitfield.h>
> > +#include <linux/cleanup.h>
> > +#include <linux/delay.h>
> > +#include <linux/device.h>
> > +#include <linux/err.h>
> > +#include <linux/iopoll.h>
> > +#include <linux/kernel.h>
> > +#include <linux/media-bus-format.h>
> > +#include <linux/module.h>
> > +#include <linux/of.h>
> > +#include <linux/of_platform.h>
> > +#include <linux/property.h>
> > +#include <linux/platform_device.h>
> > +#include <linux/string.h>
> > +
> > +#include <drm/drm_atomic_helper.h>
> > +#include <drm/drm_bridge.h>
> > +#include <drm/drm_drv.h>
> > +#include <drm/drm_mipi_dbi.h>
> > +#include <drm/drm_mipi_dbi_bus.h>
> > +#include <drm/drm_of.h>
> > +
> > +#include <video/mipi_display.h>
> > +
> > +#include "dc.h"
> > +
> > +enum tegra_dbi_dc_signal {
> > +     TEGRA_DBI_COMMAND,
> > +     TEGRA_DBI_DATA
> > +};
> > +
> > +#define TEGRA_DBI_DATA_PINS_MAX                      8
> > +#define TEGRA_DBI_DEFAULT_BUS_WIDTH          24
> > +
> > +static const u32 tegra_dbi_pin_regs[] =3D {
> > +     DC_COM_PIN_OUTPUT_ENABLE(0),
> > +     DC_COM_PIN_OUTPUT_ENABLE(1),
> > +     DC_COM_PIN_OUTPUT_ENABLE(2),
> > +     DC_COM_PIN_OUTPUT_ENABLE(3),
> > +     DC_COM_PIN_OUTPUT_POLARITY(0),
> > +     DC_COM_PIN_OUTPUT_POLARITY(1),
> > +     DC_COM_PIN_OUTPUT_POLARITY(2),
> > +     DC_COM_PIN_OUTPUT_POLARITY(3),
> > +     DC_COM_PIN_OUTPUT_DATA(0),
> > +     DC_COM_PIN_OUTPUT_DATA(1),
> > +     DC_COM_PIN_OUTPUT_DATA(2),
> > +     DC_COM_PIN_OUTPUT_DATA(3),
> > +     DC_COM_PIN_OUTPUT_SELECT(0),
> > +     DC_COM_PIN_OUTPUT_SELECT(1),
> > +     DC_COM_PIN_OUTPUT_SELECT(2),
> > +     DC_COM_PIN_OUTPUT_SELECT(3),
> > +     DC_COM_PIN_OUTPUT_SELECT(4),
> > +     DC_COM_PIN_OUTPUT_SELECT(5),
> > +     DC_COM_PIN_OUTPUT_SELECT(6),
> > +};
> > +
> > +struct tegra_dbi_priv {
> > +     struct device *dev;
> > +     struct tegra_dc *dc;
> > +     struct device_node *dbi_np;
> > +
> > +     struct mipi_dbi dbi;
> > +     struct mipi_dbi_host dbi_host;
> > +
> > +     struct drm_bridge bridge;
> > +     struct drm_bridge *next_bridge;
> > +
> > +     const struct tegra_dbi_interface *interface;
> > +     u32 com_pin_backup[ARRAY_SIZE(tegra_dbi_pin_regs)];
> > +
> > +     u32 base_color_size;
> > +     u32 disp_data_alignment;
> > +     bool active;
> > +};
> > +
> > +struct tegra_dbi_interface {
> > +     u32 dc_pin;
> > +     u32 rw_pin;
> > +     u32 cs_pin;
> > +     u32 data_pins[TEGRA_DBI_DATA_PINS_MAX];
> > +};
> > +
> > +static inline struct tegra_dbi_priv *mipi_dbi_to_tegra_dbi(struct mipi=
_dbi *dbi)
> > +{
> > +     return container_of(dbi, struct tegra_dbi_priv, dbi);
> > +}
> > +
> > +static inline struct tegra_dbi_priv *dbi_host_to_tegra_dbi(struct mipi=
_dbi_host *host)
> > +{
> > +     return container_of(host, struct tegra_dbi_priv, dbi_host);
> > +}
> > +
> > +static inline struct tegra_dbi_priv *bridge_to_tegra_dbi(struct drm_br=
idge *bridge)
> > +{
> > +     return container_of(bridge, struct tegra_dbi_priv, bridge);
> > +}
> > +
> > +static void tegra_dbi_pin_configure(struct tegra_dc *dc, u32 pin)
> > +{
> > +     u32 reg_idx, value;
> > +
> > +     reg_idx =3D PIN_REGISTER_INDEX(pin);
> > +
> > +     value =3D tegra_dc_readl(dc, DC_COM_PIN_OUTPUT_ENABLE(reg_idx));
> > +     value &=3D ~PIN_VALUE_BIT(pin);
> > +     tegra_dc_writel(dc, value, DC_COM_PIN_OUTPUT_ENABLE(reg_idx));
> > +
> > +     value =3D tegra_dc_readl(dc, DC_COM_PIN_OUTPUT_POLARITY(reg_idx))=
;
> > +     value &=3D ~PIN_VALUE_BIT(pin);
> > +     tegra_dc_writel(dc, value, DC_COM_PIN_OUTPUT_POLARITY(reg_idx));
> > +
> > +     reg_idx =3D PIN_SELECT_REGISTER_INDEX(pin);
> > +
> > +     value =3D tegra_dc_readl(dc, DC_COM_PIN_OUTPUT_SELECT(reg_idx));
> > +     value &=3D ~PIN_OUTPUT_SELECT_MASK(PIN_SELECT_SHIFT(pin));
> > +     value |=3D PIN_OUTPUT_SELECT_OUT(PIN_SELECT_SHIFT(pin));
> > +     tegra_dc_writel(dc, value, DC_COM_PIN_OUTPUT_SELECT(reg_idx));
> > +}
> > +
> > +static void tegra_dbi_pin_set(struct tegra_dc *dc, u32 pin, bool value=
)
> > +{
> > +     u32 val =3D PIN_UNMASK_BIT(pin);
> > +     u32 pin_reg =3D PIN_REGISTER_INDEX(pin);
> > +
> > +     if (value)
> > +             val |=3D PIN_VALUE_BIT(pin);
> > +
> > +     tegra_dc_writel(dc, val, DC_COM_PIN_OUTPUT_DATA(pin_reg));
> > +}
> > +
> > +static void tegra_dbi_write(struct tegra_dbi_priv *priv,
> > +                         enum tegra_dbi_dc_signal signal, u8 value)
> > +{
> > +     struct tegra_dc *dc =3D priv->dc;
> > +     const struct tegra_dbi_interface *interface =3D priv->interface;
> > +
> > +     tegra_dbi_pin_set(dc, interface->dc_pin, signal);
> > +
> > +     tegra_dbi_pin_set(dc, interface->cs_pin, 0);
> > +     tegra_dbi_pin_set(dc, interface->rw_pin, 0);
> > +
> > +     for (int i =3D 0; i < TEGRA_DBI_DATA_PINS_MAX; i++)
> > +             tegra_dbi_pin_set(dc, interface->data_pins[i], field_get(=
BIT(i), value));
> > +
> > +     tegra_dbi_pin_set(dc, interface->cs_pin, 1);
> > +     tegra_dbi_pin_set(dc, interface->rw_pin, 1);
> > +}
> > +
> > +static int tegra_dbi_dbi_command(struct mipi_dbi *dbi, u8 *cmd, u8 *pa=
ram, size_t num)
> > +{
> > +     struct tegra_dbi_priv *priv =3D mipi_dbi_to_tegra_dbi(dbi);
> > +     u8 command =3D *cmd;
> > +
> > +     /* Blocks all commands when interface is not active */
> > +     if (!priv->active)
> > +             return -ENODEV;
> > +
> > +     tegra_dbi_write(priv, TEGRA_DBI_COMMAND, command);
> > +
> > +     for (int i =3D 0; i < num; i++)
> > +             tegra_dbi_write(priv, TEGRA_DBI_DATA, param[i]);
> > +
> > +     return 0;
> > +}
> > +
> > +static int tegra_dbi_host_attach(struct mipi_dbi_host *host, struct mi=
pi_dbi_device *dbidev)
> > +{
> > +     struct tegra_dbi_priv *priv =3D dbi_host_to_tegra_dbi(host);
> > +     struct drm_bridge *bridge;
> > +     struct device_node *ep;
> > +     u32 bus_width =3D TEGRA_DBI_DEFAULT_BUS_WIDTH;
> > +
> > +     bridge =3D of_drm_get_bridge_by_endpoint(priv->bridge.of_node, 1,=
 -1);
> > +     if (IS_ERR(bridge))
> > +             return PTR_ERR(bridge);
> > +
> > +     bridge->type =3D DRM_MODE_CONNECTOR_DPI;
> > +     priv->next_bridge =3D bridge;
> > +
> > +     /* get input ep (port0/endpoint0) */
> > +     ep =3D of_graph_get_endpoint_by_regs(priv->bridge.of_node, 0, 0);
> > +     if (ep) {
> > +             of_property_read_u32(ep, "bus-width", &bus_width);
> > +             of_node_put(ep);
> > +     }
>
> Both panel drivers already report MEDIA_BUS_FMT_RGB888_1X24. We can
> derive BASE_COLOR_SIZE_* from that in rgb.c. We can add
> '.atomic_get_input_bus_fmts =3D
> drm_atomic_helper_bridge_propagate_bus_fmt' in dbi.c to have the bus
> format propagate.
>

I am not sure that using MEDIA_BUS_FMT_* is the right way. "bus-width"
exists for a reason and it does not seem to be deprecated (unless I am
missing smth) and fits here in more generic way since any format with
1x24 will fit but width 24.

> > +
> > +     switch (bus_width) {
> > +     case 16:
> > +             priv->base_color_size =3D BASE_COLOR_SIZE_565;
> > +             priv->disp_data_alignment =3D DISP_ALIGNMENT_MSB;
> > +             break;
> > +     case 18:
> > +             priv->base_color_size =3D BASE_COLOR_SIZE_666;
> > +             priv->disp_data_alignment =3D DISP_ALIGNMENT_MSB;
> > +             break;
> > +     case 24:
> > +             priv->base_color_size =3D BASE_COLOR_SIZE_888;
> > +             priv->disp_data_alignment =3D DISP_ALIGNMENT_LSB;
> > +             break;
>
> Regarding disp_data_alignment.. let's not pretend we're determining it
> correctly if we aren't. AIUI both DBI panels use _LSB. Just hardcode the
> value as _LSB with a comment describing why.
>

Agreed.

> > +     default:
> > +             WARN(1, "%u bus width not supported\n", bus_width);
> > +             return -EINVAL;
> > +     }
> > +
> > +     return 0;
> > +}
> > +
> > +static void tegra_dbi_host_detach(struct mipi_dbi_host *host, struct m=
ipi_dbi_device *dbidev)
> > +{
> > +     struct tegra_dbi_priv *priv =3D dbi_host_to_tegra_dbi(host);
> > +
> > +     drm_bridge_clear_and_put(&priv->next_bridge);
> > +}
> > +
> > +static const struct mipi_dbi_host_ops tegra_dbi_host_ops =3D {
> > +     .attach =3D tegra_dbi_host_attach,
> > +     .detach =3D tegra_dbi_host_detach,
> > +};
> > +
> > +static int tegra_dbi_stop_dc(struct tegra_dbi_priv *priv)
> > +{
> > +     struct tegra_dc *dc =3D priv->dc;
> > +     void __iomem *disp_cmd =3D dc->regs + (DC_CMD_DISPLAY_COMMAND << =
2);
> > +     u32 value;
> > +     int ret;
> > +
> > +     value =3D tegra_dc_readl(dc, DC_CMD_DISPLAY_COMMAND);
> > +     value &=3D ~DISP_CTRL_MODE_MASK;
> > +     tegra_dc_writel(dc, value, DC_CMD_DISPLAY_COMMAND);
> > +
> > +     /* Disable all options except cursor if enabled */
> > +     value =3D tegra_dc_readl(dc, DC_DISP_DISP_WIN_OPTIONS);
> > +     value &=3D CURSOR_ENABLE;
> > +     tegra_dc_writel(dc, value, DC_DISP_DISP_WIN_OPTIONS);
> > +
> > +     tegra_dc_commit(dc);
> > +
> > +     /* Ensure the DC is fully idle before reconfiguring pins */
> > +     tegra_dc_writel(dc, READ_MUX, DC_CMD_STATE_ACCESS);
> > +
> > +     ret =3D readl_relaxed_poll_timeout(disp_cmd, value,
> > +                                      !(value & DISP_CTRL_MODE_MASK), =
1000,
> > +                                      100000);
>
> Please add tegra_dc_stop and tegra_dc_wait_idle to dc.h, then this code
> can call those functions rather than open-coding the same logic.
>

Noted

> > +
> > +     tegra_dc_writel(dc, 0, DC_CMD_STATE_ACCESS);
> > +     if (ret) {
> > +             dev_err(priv->dev, "timeout waiting for DC to become idle=
\n");
> > +             return ret;
> > +     }
> > +
> > +     return 0;
> > +}
> > +
> > +static void tegra_dbi_init_interface(struct tegra_dbi_priv *priv)
> > +{
> > +     const struct tegra_dbi_interface *interface =3D priv->interface;
> > +     struct tegra_dc *dc =3D priv->dc;
> > +
> > +     tegra_dbi_pin_configure(dc, interface->dc_pin);
> > +     tegra_dbi_pin_configure(dc, interface->rw_pin);
> > +     tegra_dbi_pin_configure(dc, interface->cs_pin);
> > +
> > +     for (int i =3D 0; i < TEGRA_DBI_DATA_PINS_MAX; i++)
> > +             tegra_dbi_pin_configure(dc, interface->data_pins[i]);
> > +}
> > +
> > +static void tegra_dbi_atomic_enable(struct drm_bridge *bridge,
> > +                                 struct drm_atomic_commit *state)
> > +{
> > +     struct tegra_dbi_priv *priv =3D bridge_to_tegra_dbi(bridge);
> > +     struct drm_bridge *next_bridge =3D priv->next_bridge;
> > +     struct tegra_dc *dc =3D priv->dc;
> > +     u32 value, reg_idx;
> > +     int ret;
> > +
> > +     ret =3D tegra_dbi_stop_dc(priv);
> > +     if (ret)
> > +             return;
> > +
> > +     tegra_dc_writel(dc, V_PULSE1_ENABLE, DC_DISP_DISP_SIGNAL_OPTIONS0=
);
> > +     tegra_dc_writel(dc, PULSE_POLARITY_LOW, DC_DISP_V_PULSE1_CONTROL)=
;
> > +
> > +     tegra_dc_writel(dc, PULSE_END(1), DC_DISP_V_PULSE1_POSITION_A);
> > +     tegra_dc_writel(dc, 0, DC_DISP_V_PULSE1_POSITION_B);
> > +     tegra_dc_writel(dc, 0, DC_DISP_V_PULSE1_POSITION_C);
> > +
> > +     value =3D 1 << FRAME_INIT_SEQ_CYCLES_SHIFT |
> > +             DC_SIGNAL_VPULSE1 << INIT_SEQ_DC_SIGNAL_SHIFT |
> > +             INIT_SEQUENCE_MODE_PLCD | SEND_INIT_SEQUENCE;
> > +     tegra_dc_writel(dc, value, DC_DISP_INIT_SEQ_CONTROL);
> > +
> > +     /* Init cycle 1: WRITE_MEMORY_START, set LCD_PCLK and COMMAND */
> > +     tegra_dc_writel(dc, MIPI_DCS_WRITE_MEMORY_START, DC_DISP_SPI_INIT=
_SEQ_DATA_A);
> > +     tegra_dc_writel(dc, 0x0, DC_DISP_SPI_INIT_SEQ_DATA_B);
> > +     tegra_dc_writel(dc, 0x0, DC_DISP_SPI_INIT_SEQ_DATA_C);
> > +     tegra_dc_writel(dc, BIT(12) | BIT(14), DC_DISP_SPI_INIT_SEQ_DATA_=
D);
> > +
> > +     /*
> > +      * Set the LDC pin to V Pulse 1. The secondary interface may requ=
ire
> > +      * LVP0 to be set to function 6 (V Pulse 1), but this is not conf=
irmed.
> > +      * TODO: parameterize this if needed.
> > +      */
> > +     reg_idx =3D PIN_SELECT_REGISTER_INDEX(PIN_LDC);
> > +     value =3D tegra_dc_readl(dc, DC_COM_PIN_OUTPUT_SELECT(reg_idx));
> > +     value &=3D ~PIN_OUTPUT_SELECT_MASK(PIN_SELECT_SHIFT(PIN_LDC));
> > +     value |=3D PIN_OUTPUT_SELECT_F4(PIN_SELECT_SHIFT(PIN_LDC));
> > +     tegra_dc_writel(dc, value, DC_COM_PIN_OUTPUT_SELECT(reg_idx));
> > +
> > +     value =3D tegra_dc_readl(dc, DC_DISP_DISP_INTERFACE_CONTROL);
> > +     value &=3D ~BIT(8);
> > +     value |=3D priv->disp_data_alignment;
> > +     tegra_dc_writel(dc, value, DC_DISP_DISP_INTERFACE_CONTROL);
> > +
> > +     value =3D SC1_H_QUALIFIER(SC_H_QUALIFIER_NONE) |
> > +             SC0_V_QUALIFIER(SC_V_QUALIFIER_VACTIVE) |
> > +             SC0_H_QUALIFIER(SC_H_QUALIFIER_HACTIVE);
> > +     tegra_dc_writel(dc, value, DC_DISP_SHIFT_CLOCK_OPTIONS);
> > +
>
> > +     value =3D tegra_dc_readl(dc, DC_DISP_DISP_COLOR_CONTROL);
> > +     value &=3D ~BASE_COLOR_SIZE_MASK;
> > +     value |=3D priv->base_color_size;
> > +     tegra_dc_writel(dc, value, DC_DISP_DISP_COLOR_CONTROL);
>
> This looks like it's generic RGB configuration? It should be in rgb.c if
> it's not specific to DBI.
>

It may by and it may not be, hence I have placed configuration here to
be sure that I do not cause regressions to rgb. I would insist this to
be here for now, but I can add a comment if you like. Smth like "TODO:
this may be a part of RGB, if needed move it there"

> > +
> > +     /*
> > +      * Backup registers before unshadowing since actual register valu=
es
> > +      * may differ and their state backed up now is the correct one.
> > +      */
> > +     for (int i =3D 0; i < ARRAY_SIZE(tegra_dbi_pin_regs); i++)
> > +             priv->com_pin_backup[i] =3D tegra_dc_readl(dc, tegra_dbi_=
pin_regs[i]);
> > +
> > +     /* Unshadow to set up command and data pins */
> > +     tegra_dc_writel(dc, WRITE_MUX | READ_MUX, DC_CMD_STATE_ACCESS);
> > +
> > +     tegra_dbi_init_interface(priv);
> > +     priv->active =3D true;
> > +
> > +     /*
> > +      * DBI requires that the next bridge be enabled here in order to
> > +      * send DCS commands, since the interface pins will subsequently =
be
> > +      * reconfigured for video data.
> > +      *
> > +      * Using the prepare_prev_first flag in the panel will not work,
> > +      * because the DBI bridge requires the panel to be enabled before=
hand
> > +      * for proper configuration.
> > +      */
> > +     if (next_bridge && next_bridge->funcs && next_bridge->funcs->atom=
ic_enable)
> > +             next_bridge->funcs->atomic_enable(next_bridge, state);
> > +
> > +     tegra_dbi_pin_set(dc, priv->interface->cs_pin, 0);
> > +
> > +     priv->active =3D false;
> > +
> > +     tegra_dc_writel(dc, 0, DC_CMD_STATE_ACCESS);
> > +
> > +     for (int i =3D 0; i <  ARRAY_SIZE(tegra_dbi_pin_regs); i++)
> > +             tegra_dc_writel(dc, priv->com_pin_backup[i],
> > +                             tegra_dbi_pin_regs[i]);
> > +
> > +     tegra_dc_commit(dc);
> > +
> > +     value =3D tegra_dc_readl(dc, DC_CMD_DISPLAY_COMMAND);
> > +     value &=3D ~DISP_CTRL_MODE_MASK;
> > +     value |=3D DISP_CTRL_MODE_C_DISPLAY;
> > +     tegra_dc_writel(dc, value, DC_CMD_DISPLAY_COMMAND);
> > +}
> > +
> > +static void tegra_dbi_atomic_disable(struct drm_bridge *bridge,
> > +                                  struct drm_atomic_commit *state)
> > +{
> > +     struct tegra_dbi_priv *priv =3D bridge_to_tegra_dbi(bridge);
> > +     struct drm_bridge *next_bridge =3D priv->next_bridge;
> > +     struct tegra_dc *dc =3D priv->dc;
> > +     int ret;
> > +
> > +     for (int i =3D 0; i < ARRAY_SIZE(tegra_dbi_pin_regs); i++)
> > +             priv->com_pin_backup[i] =3D tegra_dc_readl(dc, tegra_dbi_=
pin_regs[i]);
> > +
> > +     ret =3D tegra_dbi_stop_dc(priv);
> > +     if (ret)
> > +             return;
> > +
> > +     tegra_dc_writel(dc, WRITE_MUX | READ_MUX, DC_CMD_STATE_ACCESS);
> > +
> > +     tegra_dbi_init_interface(priv);
> > +     priv->active =3D true;
> > +
> > +     /*
> > +      * DBI requires that the next bridge be disabled here in order to
> > +      * send DCS commands, since the interface pins will subsequently =
be
> > +      * reconfigured for video data and tegra_rgb_encoder_disable() wi=
ll
> > +      * be called before drm_panel_unprepare() runs in post_disable.
> > +      */
> > +     if (next_bridge && next_bridge->funcs && next_bridge->funcs->atom=
ic_disable)
> > +             next_bridge->funcs->atomic_disable(next_bridge, state);
> > +
> > +     priv->active =3D false;
> > +
> > +     tegra_dc_writel(dc, 0, DC_CMD_STATE_ACCESS);
> > +
> > +     for (int i =3D 0; i <  ARRAY_SIZE(tegra_dbi_pin_regs); i++)
> > +             tegra_dc_writel(dc, priv->com_pin_backup[i],
> > +                             tegra_dbi_pin_regs[i]);
> > +
> > +     tegra_dc_commit(dc);
> > +}
> > +
> > +static int tegra_dbi_atomic_check(struct drm_bridge *bridge,
> > +                               struct drm_bridge_state *bridge_state,
> > +                               struct drm_crtc_state *crtc_state,
> > +                               struct drm_connector_state *conn_state)
> > +{
> > +     struct drm_display_mode *adjusted_mode =3D &crtc_state->adjusted_=
mode;
> > +
> > +     /* Set safe default bus flags if panel does not specify them */
> > +     if (!bridge_state->input_bus_cfg.flags)
> > +             bridge_state->input_bus_cfg.flags =3D bridge->timings->in=
put_bus_flags;
> > +
> > +     /* Default to positive sync */
> > +     if (!(adjusted_mode->flags &
> > +           (DRM_MODE_FLAG_PHSYNC | DRM_MODE_FLAG_NHSYNC)))
> > +             adjusted_mode->flags |=3D DRM_MODE_FLAG_PHSYNC;
> > +
> > +     if (!(adjusted_mode->flags &
> > +           (DRM_MODE_FLAG_PVSYNC | DRM_MODE_FLAG_NVSYNC)))
> > +             adjusted_mode->flags |=3D DRM_MODE_FLAG_PVSYNC;
> > +
> > +     return 0;
> > +}
> > +
> > +static int tegra_dbi_attach(struct drm_bridge *bridge,
> > +                         struct drm_encoder *encoder,
> > +                         enum drm_bridge_attach_flags flags)
> > +{
> > +     struct tegra_dbi_priv *priv =3D bridge_to_tegra_dbi(bridge);
> > +
> > +     if (!priv->next_bridge)
> > +             return -EPROBE_DEFER;
> > +
> > +     return drm_bridge_attach(bridge->encoder, priv->next_bridge, brid=
ge,
> > +                              flags);
> > +}
> > +
> > +static enum drm_mode_status tegra_dbi_mode_valid(struct drm_bridge *br=
idge,
> > +                                              const struct drm_display=
_info *info,
> > +                                              const struct drm_display=
_mode *mode)
> > +{
> > +     if (mode->hdisplay > 800)
> > +             return MODE_H_ILLEGAL;
> > +
> > +     if (mode->vdisplay > 800)
> > +             return MODE_V_ILLEGAL;
> > +
> > +     return MODE_OK;
> > +}
> > +
> > +static const struct drm_bridge_funcs tegra_dbi_funcs =3D {
> > +     .attach =3D tegra_dbi_attach,
> > +     .mode_valid =3D tegra_dbi_mode_valid,
> > +
> > +     .atomic_enable =3D tegra_dbi_atomic_enable,
> > +     .atomic_disable =3D tegra_dbi_atomic_disable,
> > +     .atomic_check =3D tegra_dbi_atomic_check,
> > +
> > +     .atomic_create_state =3D drm_atomic_helper_bridge_create_state,
> > +     .atomic_duplicate_state =3D drm_atomic_helper_bridge_duplicate_st=
ate,
> > +     .atomic_destroy_state =3D drm_atomic_helper_bridge_destroy_state,
> > +};
> > +
> > +static const struct tegra_dbi_interface tegra_dbi_idx[] =3D {
> > +     /* Nvidia Primary 8-bit CPU interface configuration */
> > +     {
> > +             .dc_pin =3D PIN_LDC,
> > +             .rw_pin =3D PIN_LSC0,
> > +             .cs_pin =3D PIN_LCSN,
> > +             .data_pins =3D {
> > +                     PIN_LD0, PIN_LD1, PIN_LD2, PIN_LD3,
> > +                     PIN_LD4, PIN_LD5, PIN_LD6, PIN_LD7,
> > +             },
> > +     },
> > +     /* Nvidia Secondary 8-bit CPU interface configuration */
> > +     {
> > +             .dc_pin =3D PIN_LVP0,
> > +             .rw_pin =3D PIN_LSC1,
> > +             .cs_pin =3D PIN_LM0,
> > +             .data_pins =3D {
> > +                     PIN_LHP1, PIN_LM1, PIN_LDI, PIN_LPP,
> > +                     PIN_LPW0, PIN_LPW2, PIN_LVP1, PIN_LHP0,
> > +             },
> > +     },
> > +};
> > +
> > +static const struct drm_bridge_timings default_tegra_dbi_timings =3D {
> > +     .input_bus_flags =3D DRM_BUS_FLAG_PIXDATA_SAMPLE_POSEDGE |
> > +                        DRM_BUS_FLAG_SYNC_SAMPLE_NEGEDGE |
> > +                        DRM_BUS_FLAG_DE_HIGH,
> > +};
> > +
> > +static void tegra_dbi_node_put(void *dbi_np)
> > +{
> > +     of_node_put(dbi_np);
> > +}
> > +
> > +int tegra_dc_dbi_probe(struct tegra_dc *dc)
> > +{
> > +     struct device *dev =3D dc->dev;
> > +     struct device_node *dbi_np __free(device_node) =3D
> > +             of_get_available_child_by_name(dev_of_node(dev), "dbi");
> > +     struct mipi_dbi_device *dbidev;
> > +     struct tegra_dbi_priv *priv;
> > +     struct device_node *np;
> > +     u32 interface =3D 0;
> > +     int ret;
> > +
> > +     /* Missing node means that DBI is not used, continue DC probe */
> > +     if (!dbi_np)
> > +             return 0;
> > +
> > +     of_property_read_u32(dbi_np, "nvidia,interface", &interface);
> > +     if (interface !=3D 0 && interface !=3D 1)
> > +             return dev_err_probe(dev, -EINVAL, "Wrong interface value=
: %d\n", interface);
> > +
> > +     priv =3D devm_drm_bridge_alloc(dev, struct tegra_dbi_priv, bridge=
,
> > +                                  &tegra_dbi_funcs);
> > +     if (IS_ERR(priv))
> > +             return PTR_ERR(priv);
> > +
> > +     priv->dc =3D dc;
> > +     priv->dev =3D dev;
> > +     priv->interface =3D &tegra_dbi_idx[interface];
> > +     priv->dbi_np =3D of_node_get(dbi_np);
> > +
> > +     ret =3D devm_add_action_or_reset(dev, tegra_dbi_node_put, priv->d=
bi_np);
> > +     if (ret)
> > +             return ret;
> > +
> > +     /* Initialize MIPI DBI interface */
> > +     mutex_init(&priv->dbi.cmdlock);
> > +     priv->dbi.command =3D tegra_dbi_dbi_command;
> > +
> > +     priv->dbi_host.dev =3D dev;
> > +     priv->dbi_host.dbi =3D &priv->dbi;
> > +     priv->dbi_host.ops =3D &tegra_dbi_host_ops;
> > +
> > +     priv->bridge.of_node =3D priv->dbi_np;
> > +     priv->bridge.timings =3D &default_tegra_dbi_timings;
> > +
> > +     ret =3D devm_drm_bridge_add(dev, &priv->bridge);
> > +     if (ret)
> > +             return ret;
> > +
> > +     np =3D of_graph_get_remote_node(dbi_np, 1, -1);
> > +     if (!np)
> > +             return -EINVAL;
> > +
> > +     dbidev =3D devm_mipi_dbi_device_register(dev, &priv->dbi_host, np=
);
> > +     of_node_put(np);
> > +     if (IS_ERR(dbidev))
> > +             return dev_err_probe(dev, PTR_ERR(dbidev),
> > +                                  "Failed to register DBI device\n");
> > +
> > +     return 0;
> > +}
> > diff --git a/drivers/gpu/drm/tegra/dc.c b/drivers/gpu/drm/tegra/dc.c
> > index c9df14544ced0..b491aa00bd101 100644
> > --- a/drivers/gpu/drm/tegra/dc.c
> > +++ b/drivers/gpu/drm/tegra/dc.c
> > @@ -3381,6 +3381,10 @@ static int tegra_dc_probe(struct platform_device=
 *pdev)
> >               }
> >       }
> >
> > +     err =3D tegra_dc_dbi_probe(dc);
> > +     if (err)
> > +             return dev_err_probe(&pdev->dev, err, "failed to probe DB=
I\n");
> > +
> >       err =3D tegra_dc_rgb_probe(dc);
> >       if (err < 0 && err !=3D -ENODEV)
> >               return dev_err_probe(&pdev->dev, err,
> > diff --git a/drivers/gpu/drm/tegra/dc.h b/drivers/gpu/drm/tegra/dc.h
> > index f6afa48e31b0b..8497ba845b601 100644
> > --- a/drivers/gpu/drm/tegra/dc.h
> > +++ b/drivers/gpu/drm/tegra/dc.h
> > @@ -177,6 +177,9 @@ void tegra_dc_rgb_remove(struct tegra_dc *dc);
> >  int tegra_dc_rgb_init(struct drm_device *drm, struct tegra_dc *dc);
> >  int tegra_dc_rgb_exit(struct tegra_dc *dc);
> >
> > +/* from dbi.c */
> > +int tegra_dc_dbi_probe(struct tegra_dc *dc);
> > +
> >  #define DC_CMD_GENERAL_INCR_SYNCPT           0x000
> >  #define DC_CMD_GENERAL_INCR_SYNCPT_CNTRL     0x001
> >  #define  SYNCPT_CNTRL_NO_STALL   (1 << 8)
> > --
> > 2.53.0
> >
> >
>
>
>
>
