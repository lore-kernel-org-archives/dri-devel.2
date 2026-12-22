Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05122606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g9sBfBES
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6061110E47A;
	Tue, 22 Dec 2026 08:39:11 +0000 (UTC)
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com
 [74.125.82.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C13910E36C
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 08:39:04 +0000 (UTC)
Received: by mail-dy1-f182.google.com with SMTP id
 5a478bee46e88-387486ad5abso1101995eec.0
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 00:39:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797928744; cv=none;
 d=google.com; s=arc-20260327;
 b=nC1TbRjencNnXlXvhBKityz6rndmv1+eIVtJYWUC0dthodMyHACgDuMefpOlApVtS0
 +L+0e1/4tq5vL0CmIh5IlmTTh2ANxTqbvurzmubgjOxGxQ5nsvnesmP0pWQq1RR4g2QC
 1kMZ/a8kqkbrTeVxEWPTWdP1zcArmkSS10Dxt88VplCfwyCSVWBXla1rRHUVu1P2uNsj
 aYscr4Q5GAtZ0l5zXCkcvB1LIfRZXDi0pDbr8zEX6MDionj6NI9g9INVppm2EohrHUo7
 DzTeQFbrPTSrL3ylL8V6xMlXBxfNz3Ylme65lR6IqZMFZli+wkBYwJfCOjzbWyxBlfvA
 V0mQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=MAmqYURDygxhTb0zlB/GGhyPCXZR6zGDX0gsAye9Nk8=;
 fh=EeZZNa4xOcegtVxvKblPu1mc/dBtQbkzkmThty2DDvU=;
 b=ZRlj1Z/O8v09uEMn96fpkazDWTAqbRhRQ7dC1pakut4j+IqMV3dg6OQm8VpTdfti7D
 M6SM64G8xvu8vTLrBlsk0VXAW8T2u/OScmi58E6whRTC3es2YQL2Uyz6igHFRdgU6dHy
 GIUcfwKrKUFrs6N1DolpUW9r3NlubjdCl7lt6PudY4P+vIwoTtLdh4Wn6i7rkVPc9WJ+
 BgMZXWtEESxp872aASnO9zPs6hX5G7UgiiOF4iuuiAQaa/V7N9MI8d1XQbRvrUSDTpSl
 oX3Ii8aTIFqHI3F1Rp3lBHVQsAigNg+EtMIewVSK534EGLg5nBXpSAFJ/KlhaiShqFUP
 8PaQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797928744; x=1798533544; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=MAmqYURDygxhTb0zlB/GGhyPCXZR6zGDX0gsAye9Nk8=;
 b=g9sBfBESEiWwVd+1LD6flHbJn/IRKxn37hKnR5ZxEYyUu9YuYa/C+2siOqBjUUWmAX
 xHH1XNzJ8vtUpK+Q4lqSR++mTKEsS0ZknZ3UM7SK1bwQFF20KajZ+uASZDA+LTL4WchN
 u2ytCXgTbtEickxXl142Ph3Q/YjBltwwppLCNP3HtaBD2kQMj2rjDmaXMqf15QoFJTwY
 +oyB/pEAnkT8IMHPCGNBg4kG8KhqkwUOoLCSAExxnToHYCTfZuqAGz0n3qWEQ8yOW7u7
 r2R27ONNrWKZs6aLemhG3xros0l81bpjm/MWe8sq2j5qVAZcaiXxHbLeVieViHvB6gaI
 YLXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797928744; x=1798533544;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MAmqYURDygxhTb0zlB/GGhyPCXZR6zGDX0gsAye9Nk8=;
 b=X1qGPu944MnydG0bR/8zblCfEO3f5Ag4pDnT20nldsnJ7q9Jsug4NHsKqlN3my/P64
 ahG5VSVvHUsarsJYbYhvU8XLwBlzaiUd/EYQqn/fbL7UzZDQhduf9DhFKtURXD/lzPPi
 k2v7Krsn8E2HOZhiliQRSk1ej+xnoE+rdQ5Hhz1VcIm6LFk2q7jev+Ov6g50iBQkFPsi
 VPHH8tvSyF2/sCMz2FEF8NHGCjqsncV/yg8EEwJjW5SWUHBPZBwWYXXFWITnL+HTEMWI
 h6OPvMioJhunTkixpFU9HD+uYzbFADgNu1AYk9MMbRM4lFt1Sg58cPXUujr20rVAqAZs
 KaMw==
X-Forwarded-Encrypted: i=1;
 AL+hErFYb01VBS/IwvOTH6LNIVXpplGh0ytNierP+6dV/XpeGSL22UfPLluUzDlgNlXWtZx4ThAQC1txp7s=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFpEMqU5nrHel6Uoe3ak6yv8B4JGaqL0Xot6wMXNpAgoGS/W0yZ
 jzMZtM7iQmY+XjyexF+1W9IA9vCkvftFYXbS2Y+95Y68ujN+DTb/sc7hRgYgTQa3mOV+ajQ1Evv
 P6SMyvcm9HRLlXnw2PJjAyALefQAHJ9g=
X-Gm-Gg: AZFdTZcZr0uVvGX8GEfwO39OKGPNfBiTzZSrhrp3NeccvswToK6R44HqvVDzW9NfReG
 MCD6L54mwdN0LWY6RaBN5Fw/oPXWC7VO6qOH9+WQwnVeLOQ37tp4aNBpICbL4Eo8l1wB+Ew9Hae
 4YzS3H86kHNyzdRHNuZc8bzm+VcPY5FNyZNpN6YlRdizMXx+iSl9dsjG8MWFsi8lx9K5MMegmtT
 hJBfFRUziMKLKczbgtBm/ady179IeWC9KHGv79ZoWqOnll/lMRDVanKr3eATqaDGhryEQj8MJlb
 3EIOolFKAm/jp7+K5YDhPe/kJA8R/Wb7URPI/DpoVUvw+4Y8qpX7juf+KxBK04+RelgIP9mW842
 c4NcIJ24fRL3Y6eNjd3NRwJpxwN/aAAf/1M3CIm/GHE9yVovHzLgKirTUdPdTCVbsvlmjtiRqPl
 Mk1gMYN8mcDwloJIe2+u0ejPAXqgRHSYT3ptbcOMEW404mJQtWaPI=
X-Received: by 2002:a05:7300:6917:b0:38a:c571:98e0 with SMTP id
 5a478bee46e88-38b27877a58mr1594260eec.25.1797928744051; Tue, 22 Dec 2026
 00:39:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222-tegra-dsi-dphy-ps-v1-1-8b21cb036ae1@gmail.com>
In-Reply-To: <20261222-tegra-dsi-dphy-ps-v1-1-8b21cb036ae1@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Tue, 22 Dec 2026 10:38:52 +0200
X-Gm-Features: Aa3M54qI9eSbh17Ixhitqdb52QiXVp7d2mQQZgT1-zRB_fhSDs1PoB4Gy3meJjE
Message-ID: <CAPVz0n0kZK9x4-bGB5mFzXpPM5WsXQXDf1HRHCYvMXWUh1KZRw@mail.gmail.com>
Subject: Re: [PATCH] drm/tegra: dsi: Compute D-PHY timings in picoseconds and
 fix T_CLK-PRE
To: azkali.limited@gmail.com
Cc: Thierry Reding <thierry.reding@kernel.org>,
 Mikko Perttunen <mperttunen@nvidia.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Thierry Reding <treding@nvidia.com>, 
 dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org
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

=D0=BF=D0=BD, 21 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 19:5=
3 Alexandre Hamamdjian via B4 Relay
<devnull+azkali.limited.gmail.com@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
>
> tegra_dsi_encoder_atomic_check() computes state->period in integer
> nanoseconds via DIV_ROUND_CLOSEST(NSEC_PER_SEC, plld), which introduces
> a 50% quantization jump from 2 ns to 3 ns at plld =3D 400 MHz. In
> addition, mipi_dphy_timing_get_default() hardcodes timing->clkpre to 8
> (ns) instead of 8 * period (8 UI per MIPI D-PHY spec v1.2, Section 6.9,
> Table 14).
>
> Whenever the byte clock period exceeds 16 ns (plld < 400 MHz),
> DSI_TIMING_FIELD(timing->clkpre, byte_period, 1) evaluates
> DIV_ROUND_CLOSEST(8, byte_period) - 1 =3D 0 - 1, wrapping & 0xff to 0xff
> (255 byte clocks) in DSI_PHY_TIMING_2 and causing DSI command transfers
> to time out (-ETIMEDOUT).
>
> Convert state->period (using DIV_ROUND_CLOSEST_ULL(1000000000000ULL,
> plld)) and the Tegra-private mipi-phy timing table/validator to
> picoseconds, and express clkpre as 8 * period.
>
> This is a complementary fix for the LG LH500WX1-SD03 panel driver series
> (v2), whose 60 Hz mode (66347 kHz, plld =3D 399 MHz) triggers the bug.
> Tested on an NVIDIA SHIELD Portable (tegra114-roth) across boot and
> DPMS off/on cycles.
>
> Fixes: dec727399a4b ("drm/tegra: Add DSI support")
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
> I wrote the timing conversion and T_CLK-PRE changes. An AI assistant
> helped diagnose the integer-ns rounding and T_CLK-PRE underflow, drafted
> this commit message, and ran the builds and on-device tests.
> ---
>  drivers/gpu/drm/tegra/dsi.c      | 19 ++++++-----
>  drivers/gpu/drm/tegra/mipi-phy.c | 72 ++++++++++++++++++++--------------=
------
>  drivers/gpu/drm/tegra/mipi-phy.h |  2 +-
>  3 files changed, 47 insertions(+), 46 deletions(-)
>
> diff --git a/drivers/gpu/drm/tegra/dsi.c b/drivers/gpu/drm/tegra/dsi.c
> index b5806a53e75a..fd37ef3bb80d 100644
> --- a/drivers/gpu/drm/tegra/dsi.c
> +++ b/drivers/gpu/drm/tegra/dsi.c
> @@ -785,18 +785,19 @@ static void tegra_dsi_soft_reset(struct tegra_dsi *=
dsi)
>                 tegra_dsi_soft_reset(dsi->slave);
>  }
>
> -static struct drm_connector_state *
> -tegra_dsi_connector_create_state(struct drm_connector *connector)
> +static void tegra_dsi_connector_reset(struct drm_connector *connector)
>  {
> -       struct tegra_dsi_state *state;
> +       struct tegra_dsi_state *state =3D kzalloc_obj(*state);
>
> -       state =3D kzalloc_obj(*state);
>         if (!state)
> -               return ERR_PTR(-ENOMEM);
> +               return;
>
> -       __drm_atomic_helper_connector_state_init(&state->base, connector)=
;
> +       if (connector->state) {
> +               __drm_atomic_helper_connector_destroy_state(connector->st=
ate);
> +               kfree(connector->state);
> +       }
>
> -       return &state->base;
> +       __drm_atomic_helper_connector_reset(connector, &state->base);
>  }
>
>  static struct drm_connector_state *
> @@ -816,10 +817,10 @@ tegra_dsi_connector_duplicate_state(struct drm_conn=
ector *connector)
>  }
>
>  static const struct drm_connector_funcs tegra_dsi_connector_funcs =3D {
> +       .reset =3D tegra_dsi_connector_reset,
>         .detect =3D tegra_output_connector_detect,
>         .fill_modes =3D drm_helper_probe_single_connector_modes,
>         .destroy =3D tegra_output_connector_destroy,
> -       .atomic_create_state =3D tegra_dsi_connector_create_state,

This is a stray change reverting commit c5c0e4821938 ("drm/tegra:
Convert to atomic_create_state")

>         .atomic_duplicate_state =3D tegra_dsi_connector_duplicate_state,
>         .atomic_destroy_state =3D drm_atomic_helper_connector_destroy_sta=
te,
>         .late_register =3D tegra_dsi_late_register,
> @@ -1013,7 +1014,7 @@ tegra_dsi_encoder_atomic_check(struct drm_encoder *=
encoder,
>          * Compute bit clock and round up to the next MHz.
>          */
>         plld =3D DIV_ROUND_UP(state->bclk * 8, USEC_PER_SEC) * USEC_PER_S=
EC;
> -       state->period =3D DIV_ROUND_CLOSEST(NSEC_PER_SEC, plld);
> +       state->period =3D DIV_ROUND_CLOSEST_ULL(1000000000000ULL, plld);

Since there is not PSEC_PER_SEC definition, you can either use PICO
from units.h or define PSEC_PER_SEC locally with TODO note. And
DIV_ROUND_CLOSEST_ULL seems not enough, you would need
DIV64_U64_ROUND_CLOSEST here.

>
>         err =3D mipi_dphy_timing_get_default(&state->timing, state->perio=
d);
>         if (err < 0)
> diff --git a/drivers/gpu/drm/tegra/mipi-phy.c b/drivers/gpu/drm/tegra/mip=
i-phy.c
> index 4fe05f2df637..60f0c34e2265 100644
> --- a/drivers/gpu/drm/tegra/mipi-phy.c
> +++ b/drivers/gpu/drm/tegra/mipi-phy.c
> @@ -17,20 +17,20 @@ int mipi_dphy_timing_get_default(struct mipi_dphy_tim=
ing *timing,
>                                  unsigned long period)
>  {
>         timing->clkmiss =3D 0;
> -       timing->clkpost =3D 70 + 52 * period;
> -       timing->clkpre =3D 8;
> -       timing->clkprepare =3D 65;
> -       timing->clksettle =3D 95;
> +       timing->clkpost =3D 70000 + 52 * period;
> +       timing->clkpre =3D 8 * period;
> +       timing->clkprepare =3D 65000;
> +       timing->clksettle =3D 95000;
>         timing->clktermen =3D 0;
> -       timing->clktrail =3D 80;
> -       timing->clkzero =3D 260;
> +       timing->clktrail =3D 80000;
> +       timing->clkzero =3D 260000;
>         timing->dtermen =3D 0;
>         timing->eot =3D 0;
> -       timing->hsexit =3D 120;
> -       timing->hsprepare =3D 65 + 5 * period;
> -       timing->hszero =3D 145 + 5 * period;
> -       timing->hssettle =3D 85 + 6 * period;
> -       timing->hsskip =3D 40;
> +       timing->hsexit =3D 120000;
> +       timing->hsprepare =3D 65000 + 5 * period;
> +       timing->hszero =3D 145000 + 5 * period;
> +       timing->hssettle =3D 85000 + 6 * period;
> +       timing->hsskip =3D 40000;
>
>         /*
>          * The MIPI D-PHY specification (Section 6.9, v1.2, Table 14, Pag=
e 40)
> @@ -43,14 +43,14 @@ int mipi_dphy_timing_get_default(struct mipi_dphy_tim=
ing *timing,
>          * not parameterize on anything other that period, so this code w=
ill
>          * assumes that reverse-direction HS mode is supported and uses n=
 =3D 4.
>          */
> -       timing->hstrail =3D max(4 * 8 * period, 60 + 4 * 4 * period);
> +       timing->hstrail =3D max(4 * 8 * period, 60000 + 4 * 4 * period);
>
> -       timing->init =3D 100000;
> -       timing->lpx =3D 60;
> +       timing->init =3D 100000000;
> +       timing->lpx =3D 60000;
>         timing->taget =3D 5 * timing->lpx;
>         timing->tago =3D 4 * timing->lpx;
>         timing->tasure =3D 2 * timing->lpx;
> -       timing->wakeup =3D 1000000;
> +       timing->wakeup =3D 1000000000;
>
>         return 0;
>  }
> @@ -62,60 +62,60 @@ int mipi_dphy_timing_get_default(struct mipi_dphy_tim=
ing *timing,
>  int mipi_dphy_timing_validate(struct mipi_dphy_timing *timing,
>                               unsigned long period)
>  {
> -       if (timing->clkmiss > 60)
> +       if (timing->clkmiss > 60000)
>                 return -EINVAL;
>
> -       if (timing->clkpost < (60 + 52 * period))
> +       if (timing->clkpost < (60000 + 52 * period))
>                 return -EINVAL;
>
> -       if (timing->clkpre < 8)
> +       if (timing->clkpre < 8 * period)
>                 return -EINVAL;
>
> -       if (timing->clkprepare < 38 || timing->clkprepare > 95)
> +       if (timing->clkprepare < 38000 || timing->clkprepare > 95000)
>                 return -EINVAL;
>
> -       if (timing->clksettle < 95 || timing->clksettle > 300)
> +       if (timing->clksettle < 95000 || timing->clksettle > 300000)
>                 return -EINVAL;
>
> -       if (timing->clktermen > 38)
> +       if (timing->clktermen > 38000)
>                 return -EINVAL;
>
> -       if (timing->clktrail < 60)
> +       if (timing->clktrail < 60000)
>                 return -EINVAL;
>
> -       if (timing->clkprepare + timing->clkzero < 300)
> +       if (timing->clkprepare + timing->clkzero < 300000)
>                 return -EINVAL;
>
> -       if (timing->dtermen > 35 + 4 * period)
> +       if (timing->dtermen > 35000 + 4 * period)
>                 return -EINVAL;
>
> -       if (timing->eot > 105 + 12 * period)
> +       if (timing->eot > 105000 + 12 * period)
>                 return -EINVAL;
>
> -       if (timing->hsexit < 100)
> +       if (timing->hsexit < 100000)
>                 return -EINVAL;
>
> -       if (timing->hsprepare < 40 + 4 * period ||
> -           timing->hsprepare > 85 + 6 * period)
> +       if (timing->hsprepare < 40000 + 4 * period ||
> +           timing->hsprepare > 85000 + 6 * period)
>                 return -EINVAL;
>
> -       if (timing->hsprepare + timing->hszero < 145 + 10 * period)
> +       if (timing->hsprepare + timing->hszero < 145000 + 10 * period)
>                 return -EINVAL;
>
> -       if ((timing->hssettle < 85 + 6 * period) ||
> -           (timing->hssettle > 145 + 10 * period))
> +       if ((timing->hssettle < 85000 + 6 * period) ||
> +           (timing->hssettle > 145000 + 10 * period))
>                 return -EINVAL;
>
> -       if (timing->hsskip < 40 || timing->hsskip > 55 + 4 * period)
> +       if (timing->hsskip < 40000 || timing->hsskip > 55000 + 4 * period=
)
>                 return -EINVAL;
>
> -       if (timing->hstrail < max(8 * period, 60 + 4 * period))
> +       if (timing->hstrail < max(8 * period, 60000 + 4 * period))
>                 return -EINVAL;
>
> -       if (timing->init < 100000)
> +       if (timing->init < 100000000)
>                 return -EINVAL;
>
> -       if (timing->lpx < 50)
> +       if (timing->lpx < 50000)
>                 return -EINVAL;
>
>         if (timing->taget !=3D 5 * timing->lpx)
> @@ -127,7 +127,7 @@ int mipi_dphy_timing_validate(struct mipi_dphy_timing=
 *timing,
>         if (timing->tasure < timing->lpx || timing->tasure > 2 * timing->=
lpx)
>                 return -EINVAL;
>
> -       if (timing->wakeup < 1000000)
> +       if (timing->wakeup < 1000000000)
>                 return -EINVAL;
>
>         return 0;
> diff --git a/drivers/gpu/drm/tegra/mipi-phy.h b/drivers/gpu/drm/tegra/mip=
i-phy.h
> index 41889a75035c..47a1dc2485de 100644
> --- a/drivers/gpu/drm/tegra/mipi-phy.h
> +++ b/drivers/gpu/drm/tegra/mipi-phy.h
> @@ -13,7 +13,7 @@
>   * Alliance Specification for D-PHY, Section 5.9 "Global Operation Timin=
g
>   * Parameters".
>   *
> - * All parameters are specified in nanoseconds.
> + * All parameters are specified in picoseconds.
>   */
>  struct mipi_dphy_timing {
>         unsigned int clkmiss;
>
> ---
> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> change-id: 20261222-tegra-dsi-dphy-ps-37047da1dcd0
>
> Best regards,
> --
> Alexandre Hamamdjian <azkali.limited@gmail.com>
>
>
