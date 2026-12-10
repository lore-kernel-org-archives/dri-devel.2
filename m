Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82926606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 00:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CoEuVyFP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DCB1010E18A;
	Thu, 10 Dec 2026 00:03:07 +0000 (UTC)
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com
 [209.85.208.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0A33110E18A
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 00:03:02 +0000 (UTC)
Received: by mail-lj1-f181.google.com with SMTP id
 38308e7fff4ca-3b04277e6f6so13297711fa.2
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 16:03:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796860980; cv=none;
 d=google.com; s=arc-20260327;
 b=pqgEQTZPfE7r8HIOnd++sL2wu0h9ZGUwJnBcNV48ESaf2TYZn+sLe4eLuleB5UMo3d
 tIE5MuNSOuvNL0LB3nzWs3taGrE3an82JEF/S/FtQvE0LYhPocuA63cF0AJfIDKrgiqo
 Y7JHMNvJWnXs4vXOqC2zbBELD5w6pyr4A8NbuVvTxB9kj8YXgK3SO2tTZEiwJ/XCM0iw
 IgN9pU9+9CP5Buzj9sx1GUkzM9+a/DLmv9JtQ2THETCOBJnmVdsqXMqvTdKmNcU8jZq2
 KMHDsLIkW2Xb0K7f9pvwVLOX8jst3fW8Ms+PoMl1BMVs8vJ5viPz2XYDsa74Xl0DmsRb
 cmfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=0UM7fmKNuVk5NOlkFAcrwHNjHvcqeWEzsRllnd+wtfo=;
 fh=5+lMt3wNPr9wjVKUsGLp881WUuFuW3ZdekirbdR+Mtk=;
 b=bqzMehFztduDc96WvI3q94fr5jCnKs7Vzu8FBr2awmP/Ytn1hUk5ieiGbPEUR1Vtaq
 zbTVlgQtWBB2Dfk5bqchynuhL+NVKcHUIpypdtnp71znry7M9TbHRvnT+XBM+CE7u24H
 4euxeKRv0Hb2Mm83mQwu5yZENeiw71Qf5/26AnTAKgMKYFn5UsehwLXvvJL1jOe38MJd
 Zxe8Qsk+sJXdP1lAkaYeYn04HWiJW35eFneaQSaiMyUllFTlCRJgL40TwxFBF+ILNfyr
 Y9oc4qzBvS7058Z/zhQqvauApheExf5o3x0nWzLZSBzxTYyjBiD/Ri+TqVIcdLA2nw1t
 WA2A==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796860980; x=1797465780; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=0UM7fmKNuVk5NOlkFAcrwHNjHvcqeWEzsRllnd+wtfo=;
 b=CoEuVyFPBuVRWk4z68uSpu5y/XoSjQkIA18ZhIIYcfnQSHk4NXewB6o+BVG7g9TRUJ
 AVS4ahyyYYctR8cFlickO9n/WZtqRX35+GDcrGTnFRxgy9OmNYE7Ld3mVgbprmKSJuum
 ZJ0nXY2WTuy9QCUWmiy3qQLIm844+n+XdLoXlGmSbCjYuMoSxG+Q2bWZBdDXb1ZDe0gl
 UFS8lj2C4VuIeB7EfJtqj8ezmAori1d+HzaeuqmeT3eau4kfhqEsT6evA+JZ0L7XP9/d
 e/hfesyVlq+XT8b2F6vC05b5C0UNWok1smO6rXJYcQ9zSlk1rvvrLURKed2rjTRnjEPf
 q9qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796860980; x=1797465780;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0UM7fmKNuVk5NOlkFAcrwHNjHvcqeWEzsRllnd+wtfo=;
 b=RmZ2jQ7MElWiBOl5entHSV20E3+hCkXMrp0oqPl4g5XMYGMFTiUJSUNjNaV9tBEzFT
 W1GfsIyKSAydh8YZgW2hvdYIasCLBjL7l6HPe+Mwuc3E1pJK5IukQBgRbY1w8t/r/hEY
 eA1XXSEYjHbcgF3uZSseSSxmtKNHqW7YfnOEKOYAtSchON+Vp8XF7HIas3oSA9WYFDRI
 2+wS39SdEPcVkBMdJT1p9mld7MZP3aoWFyZhZlTAmYa1uqcWkrNmUPnl1iBC4+BY0ABS
 PIE2You2hcM97f1lApSOkmW4IrcSfgrYPZQpO2YwzRvItiBS3K+OLJ5VOEX594wE2v2S
 ZxQg==
X-Forwarded-Encrypted: i=1;
 AL+hErF79Gde/07LigeJOm7EmrwBER3KwpvFLLC/l1YZ8oD5Bie6ZVKlJ9kgaKdKr2h38a9GWfN6qYwiHVk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFLTC7R1Izw0Mnv1M+WfS5hLtlTStaMXJKzygX9zBhoQXNVT+pY
 SXBWcWYaG+J33LpeOapsiKktUeviHuCaXo8UOLhbw1Jiz3t5Py+xkU91h+vMc9HXO5T7/MsSykW
 Eu9+Vuz2Af19wqdvaEjJ0cg3xGsV3h+k=
X-Gm-Gg: AZFdTZe2n+t2m42wXmG6SqegGBn3rI4Gw1aafrq+CTF/wF16voN0MQdMW6umgjJmkXi
 yT76mWyLzwTZdgSlw4JKBHmgvY6sQ7E2xo5LgH6Cw+yxwLXHSwyBpZDczwz33090uWvi312lEiY
 tr4nzqLmRGTpaDiGriXixLCayIPdYaZO43EG83afkpkb0K2I0o+/5xaXxqDsk7HKo05SLd47isl
 wMvewNJY5BQivetLAKefomgO1BdGdOiahdTKJVGz/UrkIdPnxHP4aoAYwPPH5s8bgb9Tq3ms5N/
 Hf/gneuUvQTVfDyyvlh45a1B3r49+XaUGcEcVH4cLf9vV/785RQOkMt1CZllSNKLmU4KJlv8I9O
 m4i5wcNRvGvyKHQXM46d6HsOroCXqbUE40MBrthRImDS2vVXQI0J4ty5G8Bnpedv6rNRAeYjm+w
 CDVSQ5TCGZS1xREHqeGw2qoQ==
X-Received: by 2002:a05:651c:509:b0:3b0:2bbb:e811 with SMTP id
 38308e7fff4ca-3b044597600mr10498781fa.1.1796860979821; Wed, 09 Dec 2026
 16:02:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-icna35xx-pps-v2-1-6353f7f478c7@gmail.com>
In-Reply-To: <20261209-icna35xx-pps-v2-1-6353f7f478c7@gmail.com>
From: Aaron Kling <webgeek1234@gmail.com>
Date: Wed, 9 Dec 2026 18:02:47 -0600
X-Gm-Features: Aa3M54pyDkBlpIJXotNlYBymUKgm7LZmtFNxZLlMvq7irOWuczkUl28qLn5bZ5E
Message-ID: <CALHNRZ-5hnun4eKjd2SoaN9EkrKOMyVh7+Pwo9H5bwVHWogRHg@mail.gmail.com>
Subject: Re: [PATCH v2] drm/panel: chipone-icna35xx: Fix picture parameter set
To: webgeek1234@gmail.com
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Teguh Sobirin <teguh@sobir.in>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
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

On Wed, Dec 9, 2026 at 6:01=E2=80=AFPM Aaron Kling via B4 Relay
<devnull+webgeek1234.gmail.com@kernel.org> wrote:
>
> From: Aaron Kling <webgeek1234@gmail.com>
>
> These ddic's do not handle the standard mipi dsi command for pps.
> Instead, there are per chip vendor commands to write the packed struct
> directly to manufacturer registers.
>
> Fixes: f747473a838ec ("drm/panel: Add panel driver for Chipone ICNA35XX b=
ased panels")
> Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
> ---
> This patch results in no change at runtime because the ddic defaults to
> the config being set by the existing mode. The issue was found while
> doing testing running the panel in a 10-bit mode. But since it is a real
> problem, better to fix it early.
> ---
> Changes in v2:
> - Rebase on current linux-next
> - Link to v1: https://lore.kernel.org/r/20260727-icna35xx-pps-v1-1-691d79=
d13ee4@gmail.com
> ---
>  drivers/gpu/drm/panel/panel-chipone-icna35xx.c | 20 ++++++++++++++++++--
>  1 file changed, 18 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/panel/panel-chipone-icna35xx.c b/drivers/gpu=
/drm/panel/panel-chipone-icna35xx.c
> index 2cc16494a4cef..b2422ffc1d1c5 100644
> --- a/drivers/gpu/drm/panel/panel-chipone-icna35xx.c
> +++ b/drivers/gpu/drm/panel/panel-chipone-icna35xx.c
> @@ -69,6 +69,7 @@ static int icna3512_init_sequence(struct panel_info *pi=
nfo)
>  {
>         struct mipi_dsi_multi_context dsi_ctx =3D { .dsi =3D pinfo->dsi }=
;
>         struct drm_dsc_picture_parameter_set pps;
> +       u8 *pps_ptr =3D (u8 *)&pps;
>
>         pinfo->dsi->mode_flags |=3D MIPI_DSI_MODE_LPM;
>
> @@ -91,7 +92,14 @@ static int icna3512_init_sequence(struct panel_info *p=
info)
>         mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0x48, 0x20);
>
>         drm_dsc_pps_payload_pack(&pps, &pinfo->desc->dsc);
> -       mipi_dsi_picture_parameter_set_multi(&dsi_ctx, &pps);
> +       mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0x9F, 0x01);
> +       mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xC6, 0x11, 0x88);
> +
> +       mipi_dsi_dcs_write(dsi_ctx.dsi, 0xC7, pps_ptr, 32);
> +       mipi_dsi_dcs_write(dsi_ctx.dsi, 0xC8, pps_ptr + 32, 32);
> +       mipi_dsi_dcs_write(dsi_ctx.dsi, 0xC9, pps_ptr + 64, 24);
> +
> +       mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xFD, 0xA5, 0xA5);
>
>         mipi_dsi_msleep(&dsi_ctx, 20);
>
> @@ -104,6 +112,7 @@ static int icna3520_init_sequence(struct panel_info *=
pinfo)
>  {
>         struct mipi_dsi_multi_context dsi_ctx =3D { .dsi =3D pinfo->dsi }=
;
>         struct drm_dsc_picture_parameter_set pps;
> +       u8 *pps_ptr =3D (u8 *)&pps;
>
>         pinfo->dsi->mode_flags |=3D MIPI_DSI_MODE_LPM;
>
> @@ -133,7 +142,14 @@ static int icna3520_init_sequence(struct panel_info =
*pinfo)
>         mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xB2, 0x24);
>
>         drm_dsc_pps_payload_pack(&pps, &pinfo->desc->dsc);
> -       mipi_dsi_picture_parameter_set_multi(&dsi_ctx, &pps);
> +       mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0x9F, 0x01);
> +       mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xC0, 0x1A, 0x71);
> +
> +       mipi_dsi_dcs_write(dsi_ctx.dsi, 0xC1, pps_ptr, 32);
> +       mipi_dsi_dcs_write(dsi_ctx.dsi, 0xC2, pps_ptr + 32, 32);
> +       mipi_dsi_dcs_write(dsi_ctx.dsi, 0xC3, pps_ptr + 64, 24);
> +
> +       mipi_dsi_generic_write_seq_multi(&dsi_ctx, 0xFD, 0xA5, 0xA5);
>
>         mipi_dsi_msleep(&dsi_ctx, 20);
>
>
> ---
> base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
> change-id: 20261209-icna35xx-pps-b0bd6f008e75
>
> Best regards,
> --
> Aaron Kling <webgeek1234@gmail.com>

The previous revision of this patch has been sitting for almost five
months without a response. Sending a new revision with no changes
except a rebase and picking up trailers in hopes of getting it moving.

Aaron
