Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC8B606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 04:29:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v/+Mct/9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C6AFE10FA22;
	Thu, 10 Dec 2026 04:29:14 +0000 (UTC)
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com
 [209.85.167.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DBCF410FA22
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 04:29:08 +0000 (UTC)
Received: by mail-lf1-f49.google.com with SMTP id
 2adb3069b0e04-5c3a343c47bso122271e87.1
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 20:29:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796876947; cv=none;
 d=google.com; s=arc-20260327;
 b=a8ny2x/6cxIGD0rThIIVRtcajlktoLzV1udtDzNuWdgn0l6tZz+NrptF463lvsJxSW
 GnrOl0zNMK407mGJoLCfZd9jH7rQYyt0Xms7QrksZaf8epvJcaC5u7WOUXXgBoLyeOZd
 575LhGcblll8n9TNoE4V+QkRmhOp/QGqWt2Bj0C07TIqxMZ3mxTpntcCVwNdYdTgQa1r
 AGpK/vWDyuvvrDHowevLwILgRUlUJOHCWvoGjh6505GuSqnDcpNWMuzzTydIrE1YkDD5
 Bw7N1XWtUDzZdAGWy/Riw/YgzaO49zNgav/YCoJ2OSQuR7UK/J8Nqf+nPmGIzvo0Kwxo
 wgNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=vfeDo9osR9JERmuHDXtkG2KZmqzuicbunFlE99T/5Bk=;
 fh=HzBBE3yRhSeSvlF58YX/al33MQukv33z28oic6iIGmM=;
 b=miGsFn4A9ZO07tQgalTHRuyq0q4dWibfVoDVYi1Vf6gsDIBClnGBPxxWQIFN+rZNio
 IOozKHVv02ompfboxahJoSbsQc744iwBzug0NwAuUshbw/ZzVAvNfdaxYvInGbpVcAeK
 WTu8fxj5DSpAYiBAyogcmRmO7A8ZbJ/XNeznw7lewZefdQScNvRNvutowL0mhZwDtnss
 87gyCr9pA5cF7dsSyLhXupj0VF3dxyE5UkB+2V/qtJzF1WtYMW34EieTB/BE92bQfM/x
 Nmnn2GFt761ClCe+5Qf0BgkE5y31lAlEnf4hslP/i8vBX7JI/Bqrb7U8Ew2hujrsa2fi
 9hGw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796876947; x=1797481747; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vfeDo9osR9JERmuHDXtkG2KZmqzuicbunFlE99T/5Bk=;
 b=v/+Mct/9HPY5M8uyfqS/tNM1Ql0Aa05nMjXW1dPwc4671eAfrkwVHp54YuxbhStiXZ
 GxI8jRkFv2gVxnrNT2YILIZggeuS/b6CDE81KDaFPA8jL5c11VTyV1aBCtNBOk8TC9YH
 N9NEumVYQgIzyyUebxUQTzrmclVLOg/S8ftNgaFmTOFWQBRp1F/gdV7I3zRUx23HfbnL
 ujkYLZcJpb8Y1Q3AeWERsQu1qBHBB7S2PIl2YktsRSJBomEC+v/SlYmYqBmX6vKUc/iB
 hN0c7Q5q43aCH4Fg8uZKnFDafewaE+abzsESWAmIx/oeGBCEJJMXrnF4xt4QxK5CdQ0L
 uI3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796876947; x=1797481747;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vfeDo9osR9JERmuHDXtkG2KZmqzuicbunFlE99T/5Bk=;
 b=Hlv905h+5D8C8uOmGZ0/C4fzgOxq20Qbif7vmHAK57dscc/5j51q1Z5bwHpG/62VKi
 3n5wv3gEyVdQcpdDrf0iD8nWCokIB8ZkqyGkKm1RQhbflQiM5ZiqKazQSGsd84All+IQ
 Pa8IDbZVD4RoGV2/NkRNuUsHRWL5okIWndS9EPKGHvE0ux4f86uaKiuwDzUOPU+Pf+hz
 6EGgrk5uRYlE6sjzHq8dMVQsBmG1eh1ds4q7oUPGtkymJUVB5NG/2mY7bMEjk/WC4FNs
 Zx2BKlag+P5CZE3s88tCiKvI908L46z8k3qe69ogAWpyigCqWq2Us7R9CbcMKOK44qwi
 ReJw==
X-Forwarded-Encrypted: i=1;
 AL+hErH4aSwxvJz9ggcA6UBFu0LJWyQ/gOsxwc6d0jv8BhNtYCfuNCjVGC8LgwHxSV7ii+ccP9pOG8b80+g=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGugmnzrUvo5E0B7+YIvNq1SFUlA6ZTghXRrVcMYJiOD0Jb7KsK
 7mqjKUKXg2WAkOWRkIZNXNgagZuJwWPm4sAtk9t5JPRRdCbTIuHilTEJjg4WefHhmXpGwyN8gnW
 cTF4+8rmktRwAIMf9Zg8ByoC9Y5W6zb0=
X-Gm-Gg: AZFdTZfwN8YJzvifcQf+n9PsQBMmOQRVR/Vfh/gyUrAMa/b5XS/LqreINzZAV/WHQ5p
 iXfWwGupDfdEQguttotSN1rKdvtEMiP+dogQgtuPPiVprC2Ttr566/gaQv6EPenhrNEJeLjCwH9
 /IA1lyfEZxMCgXmmeq/V88o1Gj3w83grgvv5BEVJ4ITOwisoZaXCAc0QSRJUrLOkSm+QaJT50WP
 W3mXW2z4fWRgPy30dDPHaectMpRk1+uNgmaMCoMAK1sI2EQYJtjvNcCW7fOXbGQUTPTnHNJoDGr
 YtybR0oilxH7WrnKimwe4EJf/AmSBJlynYA4BWXlMS8BI3z4qMGVr4oKAh6XVM/+OzYEAriNURX
 BqAJO7rT/Rc6C7FY/l1gw0OCu5UBS6WUqd7UcSSfxDPQ3wusrwSx6Rpkl9FrrImv8wunU2ri4Vf
 Ocf3PPU1zKSHItfk2kTIaspw==
X-Received: by 2002:a05:6512:ac6:b0:5c3:9d33:248c with SMTP id
 2adb3069b0e04-5c3b4ba60f3mr1207231e87.58.1796876946974; Wed, 09 Dec 2026
 20:29:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-ch13726a-drop-120-v1-0-955aa0fdfef5@gmail.com>
 <20261209-ch13726a-drop-120-v1-1-955aa0fdfef5@gmail.com>
In-Reply-To: <20261209-ch13726a-drop-120-v1-1-955aa0fdfef5@gmail.com>
From: Aaron Kling <webgeek1234@gmail.com>
Date: Wed, 9 Dec 2026 22:28:54 -0600
X-Gm-Features: Aa3M54pO5Nn5YgH5yoGFBnmSCYyooPwaShqm-fkONowPfgbPY8tmGwV-aHRvkDA
Message-ID: <CALHNRZ_DPr2C6RbQS=ay4r69ngPmKXL0pvR5KmW8mku9eOp1Dw@mail.gmail.com>
Subject: Re: [PATCH 1/2] drm/panel: chipwealth-ch13726a: Drop 120hz mode
To: webgeek1234@gmail.com
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 6:28=E2=80=AFPM Aaron Kling via B4 Relay
<devnull+webgeek1234.gmail.com@kernel.org> wrote:
>
> From: Aaron Kling <webgeek1234@gmail.com>
>
> The mode displays with incorrect colors and no proper fix has been
> found.
>
> Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
> ---
>  drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c | 12 ------------
>  1 file changed, 12 deletions(-)
>
> diff --git a/drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c b/drivers/=
gpu/drm/panel/panel-chipwealth-ch13726a.c
> index e72636919d5aa..3d13f257c4456 100644
> --- a/drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c
> +++ b/drivers/gpu/drm/panel/panel-chipwealth-ch13726a.c
> @@ -126,18 +126,6 @@ static int ch13726a_unprepare(struct drm_panel *pane=
l)
>  }
>
>  static const struct drm_display_mode thor_bottom_modes[] =3D {
> -       {
> -               /* 120Hz */
> -               .clock =3D (1080 + 28 + 4 + 36) * (1240 + 16 + 4 + 8) * 1=
20 / 1000,
> -               .hdisplay =3D 1080,
> -               .hsync_start =3D 1080 + 28,
> -               .hsync_end =3D 1080 + 28 + 4,
> -               .htotal =3D 1080 + 28 + 4 + 36,
> -               .vdisplay =3D 1240,
> -               .vsync_start =3D 1240 + 16,
> -               .vsync_end =3D 1240 + 16 + 4,
> -               .vtotal =3D 1240 + 16 + 4 + 8,
> -       },
>         {
>                 /* 60Hz */
>                 .clock =3D (1080 + 28 + 4 + 36) * (1240 + 16 + 4 + 8) * 6=
0 / 1000,
>
> --
> 2.56.0

As sashiko reminded me, I forgot to add a fixes tag. But that raises a
question about the second patch. I'd like to keep these paired, but
switching from video to cmd mode technically isn't a fix. Thoughts?

Aaron
