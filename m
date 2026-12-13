Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D78F4606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 17:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mVHfshcJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D23F10E0F6;
	Sun, 13 Dec 2026 17:59:08 +0000 (UTC)
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9E97C10E0F6
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 17:59:02 +0000 (UTC)
Received: by mail-dl1-f52.google.com with SMTP id
 a92af1059eb24-1b5d5f3d5b8so2081548c88.0
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 09:59:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797184742; cv=none;
 d=google.com; s=arc-20260327;
 b=I2TK7ZgKC5/v9khnpjqKP3azg03kEsk+PcMjO59eAD6ifeKL4bPFp8LY6YuTtyxDcX
 2/m/NJTxo/Nm4yS5XaJOYci/lVDyZZcXheteGGHnfX4+PO42ipSyEOH5rn1ZcEiORdhp
 TWc81SzexXOlxAfSU+vTD01nUkDgVwBCmQvJeRLYhX3EE4PLG1PRL2GS4SD0JQbpt6Qt
 vas2BjjoOr2a7bXEq6ny9ZbWR4m+NztdZ/hqGKZGGzfZtsAxYXoY0ZQnvqbBNvqTcpEp
 7H5F5587IRqkS8Rls6yZkBcBBTTTo/YAsBhGgWqYiOQRW9A0yOrYkifWU6i/G9Ad7BtC
 6g2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=7Dn1dYd2sCl92Xz1fs6D9xXiNFcJh8bY6STvjSe1Dpc=;
 fh=ZgXVaXdJrx1jLaQWjwjI4Puu91+lijHS3I9n1HgqGNQ=;
 b=JTs9Y4LKyiUXUMwDCwBSz4P37IuuyupJp7cQLyYlqelHlRAIf1KfDM9iYWftOmknY6
 C4FrTof93BA7bJGXFxq+KZ41DWyqXZNNxWf7hxltZLzWH7i/DDKo4R8R7SojpdsMag08
 dRX5kWJh0zs38Qe6g6T7V6GlQD5Llq4aWKHGc4sajpFRXIRmELj1RAgEf9Z3nanoe5/0
 +kevj/+kQzSkcNBhGsRkesteHIZOSmuTCOiEMwBRxCHQV8d2Z22GV5gMPWOma88+mYut
 p3ri856NMh4UUxOAwbstosOcfhEmop15BYKO0qJQXFSozQdFaLz9GGRRyiXFua27HBlB
 nHaQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797184742; x=1797789542; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=7Dn1dYd2sCl92Xz1fs6D9xXiNFcJh8bY6STvjSe1Dpc=;
 b=mVHfshcJDBUQOA+oSFZfDFxPmzO+yMNauMsACUR5IjC+EYRqp6ReKb2bR7KJfEj7N6
 sElJy2UdU9MPDlqFNpBFP8Q4tEYnDu96NjUVCKcL/PVMxR9UnroXIQVxo/2LNpCZUrIv
 2PEzuYV0hAa59t4kGLxRzJAZmq3PvEj6w/qsAwbmNYhf35nDRYr7kIegzoG/lnwGRW/O
 olr+rUq45qv725JIBQK8q/zB012zspvmt7F9sDqEeSMpSwyBselnpYEkTXVP+PJijeTT
 C0dB4u/nPDwRc3KZRo6Xt7wqDJ54vk4icOTYYzSQOiyhP/VsCOsQQFByvKyoPcq6AoJw
 qpGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797184742; x=1797789542;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=7Dn1dYd2sCl92Xz1fs6D9xXiNFcJh8bY6STvjSe1Dpc=;
 b=HnEbzwDmS+P4toO+Oje/lm6vA/VVmW8OVUbBADuGtg3AQKklHNNhILhC+QJe+9wD8b
 vi+OS0AAsxjlN/sc662mHWK7od/pLqmOn4dAwnuBvvtlUEuTN/wjb92kmxg6YxAP4G3i
 FX1HV4M2NaCwuaB/DcbPWFkM2EldaksffzQfY4bJUoTfjfGHQ/gbsI9n16q2Jd65/CIJ
 ZC5OmLshRmkH5lXThLjWXpewkr5pmIYSjPbmpsvrsCrdi5Xzu2RhKl7lOcijb4TH3ObS
 JW1+6E+C9UZv9Pi+ogxbbfDyrvOd37ekC0hPbGHbARdoGNSGCOHQrk18zsHL6/qFLMqN
 PNTw==
X-Forwarded-Encrypted: i=1;
 AL+hErFgwMKRNjl3SuE06WV32mTVF35lC/zuAYXO8uWcEXUYzcA5guQ56lPRleBNjEZTcoV3hglEY09Nifg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8q3FxpT6sLYwycJxfHnNHZr+9WxN94Dq/AhaRq9UjmP/bUbxlN
 LUUBQSdO+xlFgt0TljYnTeceg6Ih/xWTWLpqj41yXGL9HTTGNu85LxBI9J7ac1lbERh/jt6N2XY
 tprEg0GdcnddX9ooYuWG+fM0T78lfVIw=
X-Gm-Gg: AZFdTZcMDuzURx6upZI+wKfT2Vk0hrke7lJrCe0m7+1xxfBTH8WqtbTtTtonCA5d+53
 pxVOX20qv5prV0powtxcqOa1iqBK0bwzkDKnT37wUUafcu6whcB6upLysxRREOmj7inWfSXwpS0
 2zvEmlH2UgWZTHO1tEpZ1FXiiRCYPtfWdvZFA8W2YRhSXeJuU+0VVnYr2vYl9lWVN30QUyaeA9c
 aPDBALEI8ByZweJLjk9Klxgzjn2dF8dMiqq+rVnGAjQ/UMctFCPYdXjax4bMZceG+FeX27tRHTl
 tFqvE3YpqvG3M/J9sE7Pmv0Ajb5iANjGu2uHZnUzxGUpbhQIryBbJnzRg0KdlJhBTsNbjNHgKsu
 jVhOw2LI/czoI/XDc27FoNGeCwgQhj4bqaXbqwejce5lQ1/S3Wnii4GkssHP5hfhhMFpp0+ascG
 /MFxbf7dIGUtTGviOR/g==
X-Received: by 2002:a05:701a:cbe1:20b0:1b5:2746:8cee with SMTP id
 a92af1059eb24-1b621b2a21emr3413440c88.18.1797184741676; Sun, 13 Dec 2026
 09:59:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261212-dce-argb16161616f-v1-1-f52667a5f09c@etsu.edu>
In-Reply-To: <20261212-dce-argb16161616f-v1-1-f52667a5f09c@etsu.edu>
From: Mario Kleiner <mario.kleiner.de@gmail.com>
Date: Sun, 13 Dec 2026 18:58:25 +0100
X-Gm-Features: Aa3M54oWu3JHVZsR9LKgaCkYQAwD46TW3VivTiHl4EhTAKnXgyyM8IJiO7Bp-vs
Message-ID: <CAEsyxyiieaDg4S+iEanYeXGNu_79gj=t4yX+cNBP1TLk2SoA4g@mail.gmail.com>
Subject: Re: [PATCH] drm/amd/display: fix XRGB16161616F scanout on DCE
To: hornejd@etsu.edu
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>,
 amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: multipart/alternative; boundary="0000000000001f9d93066287ae60"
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000001f9d93066287ae60
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 1:34=E2=80=AFAM Joshua Horne via B4 Relay <
devnull+hornejd.etsu.edu@kernel.org> wrote:

> From: Joshua Horne <hornejd@etsu.edu>
>
> DRM_FORMAT_XRGB16161616F and DRM_FORMAT_ARGB16161616F map to
> SURFACE_PIXEL_FORMAT_GRPH_ARGB16161616F, which the DCE code handles only
> in part:
>
> - dce110_prescale_params() has no case for it, so the prescale scale
>   stays 0 while prescale is enabled, and every channel is multiplied by
>   0. On Carrizo (DCE 11.0) the screen stays black and the per-channel
>   CRTC CRCs are 0.
> - program_grph_pixel_format() selects float prescale and signed channels
>   only for ABGR16161616F, so ARGB16161616F is prescaled as unsigned
>   fixed point.
> - populate_initial_data() counts 4 bytes per pixel for it instead of 8,
>   so the bandwidth calculation of DCE 11 and 12 assumes half the memory
>   traffic of the plane.
>
> Handle ARGB16161616F as ABGR16161616F in all three places. The two
> formats differ only in channel order, which program_grph_pixel_format()
> sets through the crossbar.
>
> DC advertises the fp16 formats on every DCE version except DCE 6.
>
> Fixes: 4562236b3bc0 ("drm/amd/dc: Add dc display driver (v2)")
> Fixes: 492548dcb045 ("drm/amd/display: Support FP16 pixel format")
> Signed-off-by: Joshua Horne <hornejd@etsu.edu>
> ---
> Sashiko pointed out the missing prescale case [2] in its review of the
> DCE 11.0 64 bpp series [1]; the other two places came up while checking
> where DC handles ABGR16161616F but not ARGB16161616F.
>
> I could only test on Carrizo (DCE 11.0), where fp16 does not scan out
> correctly for any channel order, so the series in [1] stops advertising
> it there. On an A10-8700P (ASUS X555DA) with an eDP panel, on v7.4-rc3
> with only this patch applied, XRGB16161616F and ARGB16161616F now show
> the same kind of wrong colors as XBGR16161616F instead of a black
> screen (their per-channel CRTC CRCs go from 0 to the R and B values of
> XBGR16161616F), on display pipes 0 and 1, and XBGR16161616F and
> XRGB8888 give the same CRCs as before. The run had KASAN and lockdep
> enabled and showed no reports.
>
> fp16 scanout is reported to work on DCE 8 and DCE 11.2 (4b6b7437b19d,
> fa63ed81705a). I have no DCE 8, 10, 11.2 or 12 hardware, so a test of
> XRGB16161616F on one of them would be welcome.
>
> I used an AI coding assistant (Claude Code) for this patch. It wrote
> the code, the commit message and a draft of these notes, and wrote and
> ran the test scripts on my hardware. I reviewed the patch and the test
> results, and I am responsible for it.
>
> [1]
> https://lore.kernel.org/amd-gfx/20261212-dce11-64bpp-v1-0-ffb9ccb42dd4@et=
su.edu/
> [2] https://lore.kernel.org/amd-gfx/sashiko-outbox-265804@kernel.org/
> ---
>  drivers/gpu/drm/amd/display/dc/basics/dce_calcs.c         | 2 ++
>  drivers/gpu/drm/amd/display/dc/dce/dce_mem_input.c        | 2 +-
>  drivers/gpu/drm/amd/display/dc/hwss/dce110/dce110_hwseq.c | 1 +
>  3 files changed, 4 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/amd/display/dc/basics/dce_calcs.c
> b/drivers/gpu/drm/amd/display/dc/basics/dce_calcs.c
> index 1ff1a6c23c65..0ae2a471eb5c 100644
> --- a/drivers/gpu/drm/amd/display/dc/basics/dce_calcs.c
> +++ b/drivers/gpu/drm/amd/display/dc/basics/dce_calcs.c
> @@ -2863,6 +2863,7 @@ static void populate_initial_data(
>                         break;
>                 case SURFACE_PIXEL_FORMAT_GRPH_ARGB16161616:
>                 case SURFACE_PIXEL_FORMAT_GRPH_ABGR16161616:
> +               case SURFACE_PIXEL_FORMAT_GRPH_ARGB16161616F:
>                 case SURFACE_PIXEL_FORMAT_GRPH_ABGR16161616F:
>                         data->bytes_per_pixel[num_displays + 4] =3D 8;
>                         break;
> @@ -2968,6 +2969,7 @@ static void populate_initial_data(
>                                 break;
>                         case SURFACE_PIXEL_FORMAT_GRPH_ARGB16161616:
>                         case SURFACE_PIXEL_FORMAT_GRPH_ABGR16161616:
> +                       case SURFACE_PIXEL_FORMAT_GRPH_ARGB16161616F:
>                         case SURFACE_PIXEL_FORMAT_GRPH_ABGR16161616F:
>                                 data->bytes_per_pixel[num_displays + 4] =
=3D
> 8;
>                                 break;
> diff --git a/drivers/gpu/drm/amd/display/dc/dce/dce_mem_input.c
> b/drivers/gpu/drm/amd/display/dc/dce/dce_mem_input.c
> index 4f1b8b2750d9..290ffc8f0d37 100644
> --- a/drivers/gpu/drm/amd/display/dc/dce/dce_mem_input.c
> +++ b/drivers/gpu/drm/amd/display/dc/dce/dce_mem_input.c
> @@ -618,11 +618,11 @@ static void program_grph_pixel_format(
>                 grph_depth =3D 2;
>                 grph_format =3D 1;
>                 break;
> +       case SURFACE_PIXEL_FORMAT_GRPH_ARGB16161616F:
>         case SURFACE_PIXEL_FORMAT_GRPH_ABGR16161616F:
>                 sign =3D 1;
>                 floating =3D 1;
>                 fallthrough;
> -       case SURFACE_PIXEL_FORMAT_GRPH_ARGB16161616F: /* shouldn't this
> get float too? */
>         case SURFACE_PIXEL_FORMAT_GRPH_ARGB16161616:
>         case SURFACE_PIXEL_FORMAT_GRPH_ABGR16161616:
>                 grph_depth =3D 3;
> diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dce110/dce110_hwseq.c
> b/drivers/gpu/drm/amd/display/dc/hwss/dce110/dce110_hwseq.c
> index 3db6a408129d..9d88aad44f81 100644
> --- a/drivers/gpu/drm/amd/display/dc/hwss/dce110/dce110_hwseq.c
> +++ b/drivers/gpu/drm/amd/display/dc/hwss/dce110/dce110_hwseq.c
> @@ -280,6 +280,7 @@ static void dce110_prescale_params(struct
> ipp_prescale_params *prescale_params,
>                 break;
>         case SURFACE_PIXEL_FORMAT_GRPH_ARGB16161616:
>         case SURFACE_PIXEL_FORMAT_GRPH_ABGR16161616:
> +       case SURFACE_PIXEL_FORMAT_GRPH_ARGB16161616F:
>         case SURFACE_PIXEL_FORMAT_GRPH_ABGR16161616F:
>                 prescale_params->scale =3D 0x2000;
>                 break;
>
> ---
> base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9
> change-id: 20261212-dce-argb16161616f-639ac59243ea
>
>
> This patch looks good to me and covers the missing cases, as far as I can
see.

Reviewed-by: Mario Kleiner <mario.kleiner.de@gmail.com>

--0000000000001f9d93066287ae60
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Sun, Dec 13, 2026 at 1:34=E2=80=AFAM J=
oshua Horne via B4 Relay &lt;<a href=3D"mailto:devnull%2Bhornejd.etsu.edu@k=
ernel.org">devnull+hornejd.etsu.edu@kernel.org</a>&gt; wrote:</div><div cla=
ss=3D"gmail_quote gmail_quote_container"><blockquote class=3D"gmail_quote" =
style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);pa=
dding-left:1ex">From: Joshua Horne &lt;<a href=3D"mailto:hornejd@etsu.edu" =
target=3D"_blank">hornejd@etsu.edu</a>&gt;<br>
<br>
DRM_FORMAT_XRGB16161616F and DRM_FORMAT_ARGB16161616F map to<br>
SURFACE_PIXEL_FORMAT_GRPH_ARGB16161616F, which the DCE code handles only<br=
>
in part:<br>
<br>
- dce110_prescale_params() has no case for it, so the prescale scale<br>
=C2=A0 stays 0 while prescale is enabled, and every channel is multiplied b=
y<br>
=C2=A0 0. On Carrizo (DCE 11.0) the screen stays black and the per-channel<=
br>
=C2=A0 CRTC CRCs are 0.<br>
- program_grph_pixel_format() selects float prescale and signed channels<br=
>
=C2=A0 only for ABGR16161616F, so ARGB16161616F is prescaled as unsigned<br=
>
=C2=A0 fixed point.<br>
- populate_initial_data() counts 4 bytes per pixel for it instead of 8,<br>
=C2=A0 so the bandwidth calculation of DCE 11 and 12 assumes half the memor=
y<br>
=C2=A0 traffic of the plane.<br>
<br>
Handle ARGB16161616F as ABGR16161616F in all three places. The two<br>
formats differ only in channel order, which program_grph_pixel_format()<br>
sets through the crossbar.<br>
<br>
DC advertises the fp16 formats on every DCE version except DCE 6.<br>
<br>
Fixes: 4562236b3bc0 (&quot;drm/amd/dc: Add dc display driver (v2)&quot;)<br=
>
Fixes: 492548dcb045 (&quot;drm/amd/display: Support FP16 pixel format&quot;=
)<br>
Signed-off-by: Joshua Horne &lt;<a href=3D"mailto:hornejd@etsu.edu" target=
=3D"_blank">hornejd@etsu.edu</a>&gt;<br>
---<br>
Sashiko pointed out the missing prescale case [2] in its review of the<br>
DCE 11.0 64 bpp series [1]; the other two places came up while checking<br>
where DC handles ABGR16161616F but not ARGB16161616F.<br>
<br>
I could only test on Carrizo (DCE 11.0), where fp16 does not scan out<br>
correctly for any channel order, so the series in [1] stops advertising<br>
it there. On an A10-8700P (ASUS X555DA) with an eDP panel, on v7.4-rc3<br>
with only this patch applied, XRGB16161616F and ARGB16161616F now show<br>
the same kind of wrong colors as XBGR16161616F instead of a black<br>
screen (their per-channel CRTC CRCs go from 0 to the R and B values of<br>
XBGR16161616F), on display pipes 0 and 1, and XBGR16161616F and<br>
XRGB8888 give the same CRCs as before. The run had KASAN and lockdep<br>
enabled and showed no reports.<br>
<br>
fp16 scanout is reported to work on DCE 8 and DCE 11.2 (4b6b7437b19d,<br>
fa63ed81705a). I have no DCE 8, 10, 11.2 or 12 hardware, so a test of<br>
XRGB16161616F on one of them would be welcome.<br>
<br>
I used an AI coding assistant (Claude Code) for this patch. It wrote<br>
the code, the commit message and a draft of these notes, and wrote and<br>
ran the test scripts on my hardware. I reviewed the patch and the test<br>
results, and I am responsible for it.<br>
<br>
[1] <a href=3D"https://lore.kernel.org/amd-gfx/20261212-dce11-64bpp-v1-0-ff=
b9ccb42dd4@etsu.edu/" rel=3D"noreferrer" target=3D"_blank">https://lore.ker=
nel.org/amd-gfx/20261212-dce11-64bpp-v1-0-ffb9ccb42dd4@etsu.edu/</a><br>
[2] <a href=3D"https://lore.kernel.org/amd-gfx/sashiko-outbox-265804@kernel=
.org/" rel=3D"noreferrer" target=3D"_blank">https://lore.kernel.org/amd-gfx=
/sashiko-outbox-265804@kernel.org/</a><br>
---<br>
=C2=A0drivers/gpu/drm/amd/display/dc/basics/dce_calcs.c=C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0| 2 ++<br>
=C2=A0drivers/gpu/drm/amd/display/dc/dce/dce_mem_input.c=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 | 2 +-<br>
=C2=A0drivers/gpu/drm/amd/display/dc/hwss/dce110/dce110_hwseq.c | 1 +<br>
=C2=A03 files changed, 4 insertions(+), 1 deletion(-)<br>
<br>
diff --git a/drivers/gpu/drm/amd/display/dc/basics/dce_calcs.c b/drivers/gp=
u/drm/amd/display/dc/basics/dce_calcs.c<br>
index 1ff1a6c23c65..0ae2a471eb5c 100644<br>
--- a/drivers/gpu/drm/amd/display/dc/basics/dce_calcs.c<br>
+++ b/drivers/gpu/drm/amd/display/dc/basics/dce_calcs.c<br>
@@ -2863,6 +2863,7 @@ static void populate_initial_data(<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 break;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case SURFACE_PIXEL_=
FORMAT_GRPH_ARGB16161616:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case SURFACE_PIXEL_=
FORMAT_GRPH_ABGR16161616:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case SURFACE_PIXEL_=
FORMAT_GRPH_ARGB16161616F:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 case SURFACE_PIXEL_=
FORMAT_GRPH_ABGR16161616F:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 data-&gt;bytes_per_pixel[num_displays + 4] =3D 8;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 break;<br>
@@ -2968,6 +2969,7 @@ static void populate_initial_data(<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 case SURFACE_PIXEL_FORMAT_GRPH_ARGB16161616:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 case SURFACE_PIXEL_FORMAT_GRPH_ABGR16161616:<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0case SURFACE_PIXEL_FORMAT_GRPH_ARGB16161616F:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 case SURFACE_PIXEL_FORMAT_GRPH_ABGR16161616F:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 data-&gt;bytes_per_pixel[num_display=
s + 4] =3D 8;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
diff --git a/drivers/gpu/drm/amd/display/dc/dce/dce_mem_input.c b/drivers/g=
pu/drm/amd/display/dc/dce/dce_mem_input.c<br>
index 4f1b8b2750d9..290ffc8f0d37 100644<br>
--- a/drivers/gpu/drm/amd/display/dc/dce/dce_mem_input.c<br>
+++ b/drivers/gpu/drm/amd/display/dc/dce/dce_mem_input.c<br>
@@ -618,11 +618,11 @@ static void program_grph_pixel_format(<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grph_depth =3D 2;<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grph_format =3D 1;<=
br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0case SURFACE_PIXEL_FORMAT_GRPH_ARGB16161616F:<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 case SURFACE_PIXEL_FORMAT_GRPH_ABGR16161616F:<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sign =3D 1;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 floating =3D 1;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 fallthrough;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0case SURFACE_PIXEL_FORMAT_GRPH_ARGB16161616F: /=
* shouldn&#39;t this get float too? */<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 case SURFACE_PIXEL_FORMAT_GRPH_ARGB16161616:<br=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 case SURFACE_PIXEL_FORMAT_GRPH_ABGR16161616:<br=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grph_depth =3D 3;<b=
r>
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dce110/dce110_hwseq.c b/dr=
ivers/gpu/drm/amd/display/dc/hwss/dce110/dce110_hwseq.c<br>
index 3db6a408129d..9d88aad44f81 100644<br>
--- a/drivers/gpu/drm/amd/display/dc/hwss/dce110/dce110_hwseq.c<br>
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dce110/dce110_hwseq.c<br>
@@ -280,6 +280,7 @@ static void dce110_prescale_params(struct ipp_prescale_=
params *prescale_params,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 case SURFACE_PIXEL_FORMAT_GRPH_ARGB16161616:<br=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 case SURFACE_PIXEL_FORMAT_GRPH_ABGR16161616:<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0case SURFACE_PIXEL_FORMAT_GRPH_ARGB16161616F:<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 case SURFACE_PIXEL_FORMAT_GRPH_ABGR16161616F:<b=
r>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 prescale_params-&gt=
;scale =3D 0x2000;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
<br>
---<br>
base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9<br>
change-id: 20261212-dce-argb16161616f-639ac59243ea<br>
<br>
<br></blockquote><div>This patch looks good to me and covers the missing ca=
ses, as far as I can see.</div><div><br></div><div>Reviewed-by: Mario Klein=
er &lt;<a href=3D"mailto:mario.kleiner.de@gmail.com">mario.kleiner.de@gmail=
.com</a>&gt;=C2=A0</div><div><br></div></div></div>

--0000000000001f9d93066287ae60--
