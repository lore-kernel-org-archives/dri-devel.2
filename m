Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10B44606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 00:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rb4oN1+M
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 67A6610FF36;
	Wed,  9 Dec 2026 00:01:27 +0000 (UTC)
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com
 [209.85.208.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0726410E0F1
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 00:01:20 +0000 (UTC)
Received: by mail-ed1-f43.google.com with SMTP id
 4fb4d7f45d1cf-6b7ddb99db4so475644a12.0
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 16:01:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796774479; cv=none;
 d=google.com; s=arc-20260327;
 b=ex89fqNnSEeyTsuQXe7V4hLNHR/1GHBsV/G737N6+cj9amN2D7cvnCmnQDz9XNny9c
 h/OW3Rh/vTK/89XXnQrlI7kCtr2QpnCaSObg5vg3tYvlNoxvrPG1dpwg/2PXURfNfedD
 Mly/8B1XnpTl1HU769pMkytnkT0Wh0cW3yF+St/yw2RtNzbwDTASYAwcfYSrhEYzE6VS
 IQwFxUresZ7ReP1g/h8rNcXQOQkFb2PNYQjq0HMH3jpScmoRCXpbd4MmvuxXZGg4qep6
 CZ8wJLyucXni6XwSgM7H5nHR8FbXNjTUJSzEe+y1WcTfMcPoownD/nMwGyW9+Q52y8PA
 +xQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=ZNycc9v9LkdHTrtry46wqJRKAsBiI9cLHCYwW06IU+o=;
 fh=YWRb136gOuSo26JPcajZ6zq2gK52kR1lxYjz7EkbF5E=;
 b=YOJ16VERaTnGBs2+mNOWjeMugfh6fVNU2EZolVa37BYKbSoxoxmawgu7Sn7JIwUsMf
 usCbUQmC/qerqywsnAWPrXLb7tNq2gmqoSKTXRXGBgCL0Hv0UBvpS72/M09KQ5z6S5h3
 TjS9k7ZbzRPG+QKjzq8w+qKjI2rbVjfmroOsWY5WbS1xs2NaN70unTXCEENCDN/lcv2v
 jQUvJ5ZJp+euuJjG18bpBtE6JY+CUvFS/1Y9TlmC//VdWM2CwAnUHXvF3JmeGZfk6yND
 np9J5S1hzHC5dzfICY3ylV6iV6m5EWab8VbPZe7qMI8FP7YSVmArFeo31mcMCyKdkilg
 03qA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796774479; x=1797379279; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ZNycc9v9LkdHTrtry46wqJRKAsBiI9cLHCYwW06IU+o=;
 b=rb4oN1+MoNeRCkfHpEl7h6RYHHdfgXP165K1hi4g08KjZaJ4qU97z0XfoQYvCMfn5Z
 NffaS/nDzV4jIf8pgq3An8vwIhfKkAUGU7nBfski+riXCuv2PULuuzlt0z+pWpfEkSob
 daXc1/Uw3VoO+31vd+yiVDYKTZH21zYKtj8/u0TENXugc4pn8jT4zgrLCHCWi8Z2h2eC
 Lu5UfgB7nZjsgu+yQy+YjH8I+Vp5XwpfvK9Xiix+t6GCEhj8nXdHq8CNYSNYq0uNY53b
 uuhR5F2gdWMap07438ArhfWYTi05aT+nLkJh+FcSpO6aafqGjrHIGcDvsRHlW3KpEilC
 mGEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796774479; x=1797379279;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ZNycc9v9LkdHTrtry46wqJRKAsBiI9cLHCYwW06IU+o=;
 b=cJqYzuSHOU0hJbJqc0N7Z1B+AlUUdWzdfL4iuTxpufA+W646uZGNJAaAyVNCKZyzv0
 1Hr2WudvDwutm7bz1uNYsz3rROjUOC6zt+W85HHraLn/+vYJxgHNPxgb6YSyZCuKvI80
 BenO//yVPtxZNsZnTsGMyB0r6/f25xr7lHQ22n67Wdz5CUfeMgFh1lR4sH1+4A5Frlml
 77IurAVuOmGte7tger+y+/MSAL8Ejy7bE8FHpCKtXItbeU6/ksZ5BAKiB3+KtV2FmjeH
 FUTtsTrYvI/uRYn2moOT9rffZ0lgSrgNWrG+30rOwfQdXg1nEKeFsZ8ikIfleXFu8nIg
 ap8Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFzg+PdnBJA2wgKUPJA17wW0UUGsCSZ0EMlVFVi+yqhBLe+ji2a2LjiI/VDGE7NCRqGMBYcIUsFtEk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHd4jSaVUHYtYJGUk+o63kIQVOgR392euqzgkahta44gzuBz+RS
 KWV/IWxtL8Remx2mk8tcBqXzC/bL+OA9/9kdyXLseepopmc/O2yHxzyzC63wa5AvH1xE6vb/23E
 zfwQZv+EExYkH6KbIZI3HY5fbtuWH+RU=
X-Gm-Gg: AZFdTZcg/IgEMoQ9c6eWsSIDDQRck2CgbuB+S9hQGGMmgz2JHu3YmLEUqWop4ZQOpk9
 b0cXVo3AwMKI9/TVw8He4Julgk/fbvAJNg6U9BYJOfOSrq9M7iktqFPIXXs8teUs7e0aSGdQqkd
 gNxZSeh5aRS6FebeiNj/sX0Eck5MpU3tjVV+nYYP/kEYlkXtOVkWvgUrJdW0XRdSvISDO8ykJh7
 hu/2vmc5Cei5R7AetZHfEdXhpyV0OJ3NAZFBDIqIwo804B2qbvitFIMGwqJHRJizYmB1Ku1ms9I
 2pdl20BTvcS/gwQ2CnGZnuzaOdXksyd2Rh9Setxs/n41+oH/xUOK5MX4OJD2+gWHyD9djrfZ969
 Le/bmsVdH7K3nyIEoUSe1bopAskuo1ssIpKsXxGbrZ1KRAUNz6gybEVCz6YrOH4lzlCJKlQvNuX
 g6bjnsLs+KkQKXFxBvM0iAT2sLmZmYuq1dnZap8eaKpDzzsMg=
X-Received: by 2002:a05:6402:5d3:b0:6bd:6e10:9426 with SMTP id
 4fb4d7f45d1cf-6be65de3ae9mr452988a12.11.1796774479133; Tue, 08 Dec 2026
 16:01:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123072951.2239442-1-wenst@chromium.org>
 <CAGXv+5H+RP6Q5p_e_eReLnqE54m_e0Zsw0sG5OrP7=YqRvp6=A@mail.gmail.com>
In-Reply-To: <CAGXv+5H+RP6Q5p_e_eReLnqE54m_e0Zsw0sG5OrP7=YqRvp6=A@mail.gmail.com>
From: Inki Dae <daeinki@gmail.com>
Date: Wed, 9 Dec 2026 09:01:07 +0900
X-Gm-Features: Aa3M54qfQzI7X9zDKOPDuwPwU_UTYrHXKTeakPolJ0K9LGP6b3BHMYJ3odRhj2k
Message-ID: <CAAQKjZNJX4iJYdEUqoox-BFrzCbSN1=Y0yRo=18ydsv9hs9Wfg@mail.gmail.com>
Subject: Re: [PATCH RESEND] drm/exynos/gem: Drop extra "0x" prefix in front of
 "%pad" format
To: Chen-Yu Tsai <wenst@chromium.org>
Cc: Seung-Woo Kim <sw0312.kim@samsung.com>,
 Kyungmin Park <kyungmin.park@samsung.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 DRI mailing list <dri-devel@lists.freedesktop.org>, 
 "open list:ARM/SAMSUNG S3C,
 S5P AND EXYNOS ARM ARCHITECTURES" <linux-samsung-soc@vger.kernel.org>, 
 "moderated list:ARM/SAMSUNG S3C,
 S5P AND EXYNOS ARM ARCHITECTURES" <linux-arm-kernel@lists.infradead.org>, 
 open list <linux-kernel@vger.kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>
Content-Type: multipart/alternative; boundary="00000000000092019b06622828d3"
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

--00000000000092019b06622828d3
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

2026=EB=85=84 12=EC=9B=94 8=EC=9D=BC (=ED=99=94) =EC=98=A4=ED=9B=84 5:55, C=
hen-Yu Tsai <wenst@chromium.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:

> Inki,
>
> Ping?
>

I will pick it up soon.

Thanks,
Inki Dae


> On Mon, Nov 23, 2026 at 4:29=E2=80=AFPM Chen-Yu Tsai <wenst@chromium.org>=
 wrote:
> >
> > The recent size_t format string fix for exynos DRM driver left the "0x"
> > prefix in front of "%pad" format around. Since the pointer format outpu=
t
> > already provides "0x" prefix, this ends up adding an extra prefix.
> >
> > Drop the redundant "0x" prefix".
> >
> > Fixes: 3470274dca48 ("drm/exynos: fix size_t format string")
> > Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
> > Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
> > ---
> >  drivers/gpu/drm/exynos/exynos_drm_gem.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/drivers/gpu/drm/exynos/exynos_drm_gem.c
> b/drivers/gpu/drm/exynos/exynos_drm_gem.c
> > index 0208c9259572..acb8def747de 100644
> > --- a/drivers/gpu/drm/exynos/exynos_drm_gem.c
> > +++ b/drivers/gpu/drm/exynos/exynos_drm_gem.c
> > @@ -80,7 +80,7 @@ static void exynos_drm_free_buf(struct exynos_drm_gem
> *exynos_gem)
> >                 return;
> >         }
> >
> > -       DRM_DEV_DEBUG_KMS(dev->dev, "dma_addr(0x%pad), size(0x%zx)\n",
> > +       DRM_DEV_DEBUG_KMS(dev->dev, "dma_addr(%pad), size(0x%zx)\n",
> >                           &exynos_gem->dma_addr, exynos_gem->base.size)=
;
> >
> >         dma_free_attrs(drm_dev_dma_dev(dev), exynos_gem->base.size,
> exynos_gem->cookie,
> > --
> > 2.56.1.831.g720f3f5937-goog
> >
>
>

--00000000000092019b06622828d3
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">2026=EB=85=84 12=EC=9B=94 8=EC=9D=BC (=ED=99=94) =EC=
=98=A4=ED=9B=84 5:55, Chen-Yu Tsai &lt;<a href=3D"mailto:wenst@chromium.org=
" target=3D"_blank" rel=3D"noreferrer">wenst@chromium.org</a>&gt;=EB=8B=98=
=EC=9D=B4 =EC=9E=91=EC=84=B1:<br></div><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Inki,=
<br>
<br>
Ping?<br></blockquote></div></div><div dir=3D"auto"><br></div><div dir=3D"a=
uto">I will pick it up soon.=C2=A0</div><div dir=3D"auto"><br></div><div di=
r=3D"auto">Thanks,</div><div dir=3D"auto">Inki Dae</div><div dir=3D"auto"><=
br></div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"=
gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-=
left:1ex">
<br>
On Mon, Nov 23, 2026 at 4:29=E2=80=AFPM Chen-Yu Tsai &lt;<a href=3D"mailto:=
wenst@chromium.org" rel=3D"noreferrer noreferrer" target=3D"_blank">wenst@c=
hromium.org</a>&gt; wrote:<br>
&gt;<br>
&gt; The recent size_t format string fix for exynos DRM driver left the &qu=
ot;0x&quot;<br>
&gt; prefix in front of &quot;%pad&quot; format around. Since the pointer f=
ormat output<br>
&gt; already provides &quot;0x&quot; prefix, this ends up adding an extra p=
refix.<br>
&gt;<br>
&gt; Drop the redundant &quot;0x&quot; prefix&quot;.<br>
&gt;<br>
&gt; Fixes: 3470274dca48 (&quot;drm/exynos: fix size_t format string&quot;)=
<br>
&gt; Reviewed-by: Peter Griffin &lt;<a href=3D"mailto:peter.griffin@linaro.=
org" rel=3D"noreferrer noreferrer" target=3D"_blank">peter.griffin@linaro.o=
rg</a>&gt;<br>
&gt; Signed-off-by: Chen-Yu Tsai &lt;<a href=3D"mailto:wenst@chromium.org" =
rel=3D"noreferrer noreferrer" target=3D"_blank">wenst@chromium.org</a>&gt;<=
br>
&gt; ---<br>
&gt;=C2=A0 drivers/gpu/drm/exynos/exynos_drm_gem.c | 2 +-<br>
&gt;=C2=A0 1 file changed, 1 insertion(+), 1 deletion(-)<br>
&gt;<br>
&gt; diff --git a/drivers/gpu/drm/exynos/exynos_drm_gem.c b/drivers/gpu/drm=
/exynos/exynos_drm_gem.c<br>
&gt; index 0208c9259572..acb8def747de 100644<br>
&gt; --- a/drivers/gpu/drm/exynos/exynos_drm_gem.c<br>
&gt; +++ b/drivers/gpu/drm/exynos/exynos_drm_gem.c<br>
&gt; @@ -80,7 +80,7 @@ static void exynos_drm_free_buf(struct exynos_drm_ge=
m *exynos_gem)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return;<b=
r>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0DRM_DEV_DEBUG_KMS(dev-&gt;dev, &quot;dma_a=
ddr(0x%pad), size(0x%zx)\n&quot;,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0DRM_DEV_DEBUG_KMS(dev-&gt;dev, &quot;dma_a=
ddr(%pad), size(0x%zx)\n&quot;,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;exynos_gem-&gt;dma_addr, exynos_gem-&gt;bas=
e.size);<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dma_free_attrs(drm_dev_dma_dev(dev), =
exynos_gem-&gt;base.size, exynos_gem-&gt;cookie,<br>
&gt; --<br>
&gt; 2.56.1.831.g720f3f5937-goog<br>
&gt;<br>
<br>
</blockquote></div></div></div>

--00000000000092019b06622828d3--
