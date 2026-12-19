Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B32606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u3xHeGeD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA62E10E29B;
	Sun, 20 Dec 2026 11:04:05 +0000 (UTC)
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com
 [209.85.219.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 271BD10E797
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 14:02:03 +0000 (UTC)
Received: by mail-qv1-f48.google.com with SMTP id
 6a1803df08f44-9244388f85cso30206766d6.3
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 06:02:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797688922; cv=none;
 d=google.com; s=arc-20260327;
 b=fLrxC7EhJlst3D5Vej1mkr53I+WLu+E1/lLHiB/WEXuw3i2fyEwEdEb023JVzGJAv+
 Of8Q3kwFGUQL+b3yStKxaCO2na5sdrqECRFJ7gXDsH2QHDjzCQsEkQtjz6tqBhrS8phN
 y6F9jePHcj+VAbUD+H4vb6bRY0pfgYaghyXznLg1rq+3BkVZO48Zs8YtHtrly9+4Qs7j
 yZTVQ5XLc3varylW7o1+LFfvmsDZV+X23I8BsuFb2aMcnni+Em2XrSYj8id+eDW/TT1F
 RX9VMAIM3eP4AG4VupIyklucWcCDxqdO1T0N4ColMGSr6S19wZIAfCkQQPB+nOWsTEI+
 52pQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=Gg3Uc+fuK+XYstKobwwlfgCjWPpzMMdOsFvQzQ38UfM=;
 fh=qHWTn6C4w1ExQRUBKRn/EIz+Z3JrckMKZ/vqNmIaTX8=;
 b=LdGKg8Lgk5jYljvMu7H+QZ9H53+lff4l5VtcROC+VzYjlRQOIYr16B29Sw1BQyZa1z
 3NHK4G3qxUakQtfEx68tHkYlyiVLJAC7vhV81Kf8YX+9V7RNSqPsCcto+GIOGmGrVwfg
 5nUHCDAGo9C6X9yTf8OJotlmO9yK/2ULE2n2pxehYw52hBD3LIMGmMRbETVXeyQaMLtg
 z4xF3r+LOXet47cyYSw4CyK1TNYQ3nROjEuvj2NmKl54H0UZsD2mJMtMtp/h6qAmFK1O
 wzek7EUy+y7omZbIAHJrKxWpSziVgCBCJX4qiw9AMRvLM3ZERRqKTTcjiTd0nYK0nHwq
 HumQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797688922; x=1798293722; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Gg3Uc+fuK+XYstKobwwlfgCjWPpzMMdOsFvQzQ38UfM=;
 b=u3xHeGeDuKR+4e3w0q6isSdNHiglQW+sCt6+NX2iZ+MDPO/ODQ9BQbfv5A4Lln5A+s
 0FvB6AZUhGxkuFj+S4ikS9O6nNA9CdKD70SkjGrdYge68lgVDH9Gp2l2cHuMNjreI8sg
 A2WHNFyVlyISNfVHBq9cvoheq4mVSotDQVmMUdDsp9AU9Rot8n/YraOKFqFdXIOWowOs
 VjFOrn9ktJCy2J0li3D8Z7QFuLtCQTpSkRFiqZvA1OA2nMKrHUtumaiixnmAk/XknxoT
 gK7AtNvb0fnXXLMOpKloe07EdmrYJzsJwmtYGMTYn29k0nNmm6TF4PzoNBHMrNdTLBeA
 0eOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797688922; x=1798293722;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Gg3Uc+fuK+XYstKobwwlfgCjWPpzMMdOsFvQzQ38UfM=;
 b=0Av08wq8ie340PMGv9p8oHl1d7It8jbpoLqGKYjvA+lH9zJeBQdGDStOc018VJ9qef
 b/KZSsvRJLq8KPR3JKMJWpeUeCVCwQhUw4TW0DFigYeRL9bRYAEOviib0j3Jile2YsQw
 Iy7q0hhVjT0aH5SPgngapk2dVHkVcyiqp4lnGHi+yCY45vijqp305mxW2OK8NkablwNd
 Gzu2DZSp9ClX5JpvFgPYcXj62dwx5GvghuS0tijZXa+6GmgkusmCkdcjGOdWsZWfj3v4
 HIyWdaHb9UggwHVTJDrfdlZglVqmwgszzUKhFrXxIu17saO1jm/JsUcnYyPTHtYuXFOt
 3s8A==
X-Forwarded-Encrypted: i=1;
 AL+hErGckfA69cvl6QifEaxh54x14olmMB7X411AVxzlF/IPf+WmqBLwIxAiZgkNqsZmd7atk5Z+OPjldkE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGBiMevjGX2cF25Sviyp3pfT0oQrxwIwxF/K2yVOQD8GL3Ib+if
 /nvgcgTToUYplJfsVsGjiLPeCjLdfW5FszKEUo+CEggMxb3599+5Ql+EzuRG1NViZXTopdsg13j
 rJbXlZ0Ho05VFQtiIZ8Z89npj3XDURKM=
X-Gm-Gg: AZFdTZdKUAvyHZOnbGKrTxsMXG+atVeExUuP941HCi5c4uFSJi8QOUeFPkg4y376uN1
 2zTzPVO/AsVp5eN7iKnTldZBbBFo+EzrNBDdP4T1PwASyDkAU2PIY9FaWraENBWJuQaKG2BiCzN
 kwgUC7SMMJgY4/8ubCsf4SdCU8vsU7teeqyckC6QyJQnvSB8CVMo5cCIYyAewoElMEciGA+f5LC
 BSBfLHj0wsbwlrejdDoaKis/a0CACCg3dka92Kl2ym/88QjtPuklPGrIwRMVQJ2FWOb1iZ+R/3w
 a1rl7NtFzwoe7/4k/dPULWKuw3IkSpuAKUiQNx7mv7nSuBxiAOo2YNwegib1vV3jojBxeVzoSYg
 FnL9ea+5TtcI7l4hvQ4Gi+g6x5G7E1vYUhpLQj5iMFBLcyZgN+YqotbcxuQ==
X-Received: by 2002:a05:6214:3d99:b0:921:1dd0:f0f with SMTP id
 6a1803df08f44-92471bc89d4mr26691896d6.23.1797688921906; Sat, 19 Dec 2026
 06:02:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219-tegra-mipi-clk-leak-v1-1-92b329c6a8c2@gmail.com>
 <CAPVz0n0X7385BMjPerbSm8kbL7vyH+y940QK15_+D56mTxn0vA@mail.gmail.com>
In-Reply-To: <CAPVz0n0X7385BMjPerbSm8kbL7vyH+y940QK15_+D56mTxn0vA@mail.gmail.com>
From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Date: Sat, 19 Dec 2026 21:01:48 +0700
X-Gm-Features: Aa3M54rWrK7N7sVWwvU2tP7kXAIbCjxZ2PxczLm9BlETXKbT_iwRp-UtyRIjns8
Message-ID: <CAL5cOWt3J0nTrA3HJE3VAMp58iwMT7D5J2ciKpV1YP_sCwn5Dw@mail.gmail.com>
Subject: Re: [PATCH] gpu: host1x: mipi: Release the clock on power down
To: Svyatoslav Ryhel <clamor95@gmail.com>
Cc: Thierry Reding <thierry.reding@kernel.org>,
 Mikko Perttunen <mperttunen@nvidia.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Thierry Reding <treding@nvidia.com>, 
 dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org
Content-Type: multipart/alternative; boundary="0000000000009b62af0662fd116c"
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:04 +0000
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

--0000000000009b62af0662fd116c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 8:38=E2=80=AFPM Svyatoslav Ryhel <clamor95@gmail.co=
m> wrote:

> =D1=81=D0=B1, 19 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 13=
:58 Alexandre Hamamdjian via B4 Relay
> <devnull+azkali.limited.gmail.com@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
> >
> > From: Alexandre Hamamdjian <azkali.limited@gmail.com>
> >
> > tegra114_mipi_power_down() enables the calibration clock to write the
> > pad registers and never disables it again. Every power down leaks one
> > enable and the clock stays on for good.
> >
> > Fixes: 15372d4be7f0 ("gpu: host1x: mipi: Power down regulators when
> unused")
> > Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> > ---
> > Found on the NVIDIA SHIELD Portable (Tegra114) by watching the enable
> > count of the mipi-cal clock in clk_summary: it went up by one on every
> > panel power down. With this change it is back to 0 after boot and after
> > each panel off/on cycle, and the panel still comes back.
> >
> > Nobody noticed so far as mipi-cal sits under clk_m on Tegra114. A
> > separate patch for the clock driver moves it under PLL_P_OUT3, which th=
en
> > stays on because of this leak.
> >
> > Tested on top of v7.4-rc7, build tested on linux-next.
> >
> > I wrote the change. The Claude AI assistant spotted the growing enable
> > count while testing, drafted this commit message and ran the builds and
> > the tests on the device.
> > ---
> >  drivers/gpu/host1x/tegra114-mipi.c | 2 ++
> >  1 file changed, 2 insertions(+)
> >
> > diff --git a/drivers/gpu/host1x/tegra114-mipi.c
> b/drivers/gpu/host1x/tegra114-mipi.c
> > index 49ed05d1a623..06130d453b9e 100644
> > --- a/drivers/gpu/host1x/tegra114-mipi.c
> > +++ b/drivers/gpu/host1x/tegra114-mipi.c
> > @@ -197,6 +197,8 @@ static int tegra114_mipi_power_down(struct
> tegra_mipi *mipi)
> >         value |=3D MIPI_CAL_BIAS_PAD_PDVCLAMP;
> >         tegra_mipi_writel(mipi, value, MIPI_CAL_BIAS_PAD_CFG0);
> >
> > +       clk_disable(mipi->clk);
> > +
> >         return 0;
> >  }
> >
> >
> > ---
> > base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> > change-id: 20261219-tegra-mipi-clk-leak-069460561ad1
> >
> > Best regards,
> > --
> > Alexandre Hamamdjian <azkali.limited@gmail.com>
> >
> >
>
> NAK
>
> Existing patch sent 25th of Oct 2026:
>
> https://lore.kernel.org/lkml/20261025-upstream-host1x-mipi-clk-v1-1-6bc6e=
755b4cb@tsv-stahl-riesa.de/
>
> Reviewed by me and Mikko.
>
> Maybe you should consider checking LKML before sending your AI slop?
>

I will be more careful. My goal is to upstream some fixes (mixed of AIand
hand made) for T114.
I hope to submit without too much friction. Sorry for the duplicated
workload this was not my intention.

--0000000000009b62af0662fd116c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Sat, Dec 19,=
 2026 at 8:38=E2=80=AFPM Svyatoslav Ryhel &lt;<a href=3D"mailto:clamor95@gm=
ail.com">clamor95@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gm=
ail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,=
204,204);padding-left:1ex">=D1=81=D0=B1, 19 =D0=B3=D1=80=D1=83=D0=B4. 2026=
=E2=80=AF=D1=80. =D0=BE 13:58 Alexandre Hamamdjian via B4 Relay<br>
&lt;<a href=3D"mailto:devnull%2Bazkali.limited.gmail.com@kernel.org" target=
=3D"_blank">devnull+azkali.limited.gmail.com@kernel.org</a>&gt; =D0=BF=D0=
=B8=D1=88=D0=B5:<br>
&gt;<br>
&gt; From: Alexandre Hamamdjian &lt;<a href=3D"mailto:azkali.limited@gmail.=
com" target=3D"_blank">azkali.limited@gmail.com</a>&gt;<br>
&gt;<br>
&gt; tegra114_mipi_power_down() enables the calibration clock to write the<=
br>
&gt; pad registers and never disables it again. Every power down leaks one<=
br>
&gt; enable and the clock stays on for good.<br>
&gt;<br>
&gt; Fixes: 15372d4be7f0 (&quot;gpu: host1x: mipi: Power down regulators wh=
en unused&quot;)<br>
&gt; Signed-off-by: Alexandre Hamamdjian &lt;<a href=3D"mailto:azkali.limit=
ed@gmail.com" target=3D"_blank">azkali.limited@gmail.com</a>&gt;<br>
&gt; ---<br>
&gt; Found on the NVIDIA SHIELD Portable (Tegra114) by watching the enable<=
br>
&gt; count of the mipi-cal clock in clk_summary: it went up by one on every=
<br>
&gt; panel power down. With this change it is back to 0 after boot and afte=
r<br>
&gt; each panel off/on cycle, and the panel still comes back.<br>
&gt;<br>
&gt; Nobody noticed so far as mipi-cal sits under clk_m on Tegra114. A<br>
&gt; separate patch for the clock driver moves it under PLL_P_OUT3, which t=
hen<br>
&gt; stays on because of this leak.<br>
&gt;<br>
&gt; Tested on top of v7.4-rc7, build tested on linux-next.<br>
&gt;<br>
&gt; I wrote the change. The Claude AI assistant spotted the growing enable=
<br>
&gt; count while testing, drafted this commit message and ran the builds an=
d<br>
&gt; the tests on the device.<br>
&gt; ---<br>
&gt;=C2=A0 drivers/gpu/host1x/tegra114-mipi.c | 2 ++<br>
&gt;=C2=A0 1 file changed, 2 insertions(+)<br>
&gt;<br>
&gt; diff --git a/drivers/gpu/host1x/tegra114-mipi.c b/drivers/gpu/host1x/t=
egra114-mipi.c<br>
&gt; index 49ed05d1a623..06130d453b9e 100644<br>
&gt; --- a/drivers/gpu/host1x/tegra114-mipi.c<br>
&gt; +++ b/drivers/gpu/host1x/tegra114-mipi.c<br>
&gt; @@ -197,6 +197,8 @@ static int tegra114_mipi_power_down(struct tegra_m=
ipi *mipi)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0value |=3D MIPI_CAL_BIAS_PAD_PDVCLAMP=
;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0tegra_mipi_writel(mipi, value, MIPI_C=
AL_BIAS_PAD_CFG0);<br>
&gt;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0clk_disable(mipi-&gt;clk);<br>
&gt; +<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
&gt;=C2=A0 }<br>
&gt;<br>
&gt;<br>
&gt; ---<br>
&gt; base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7<br>
&gt; change-id: 20261219-tegra-mipi-clk-leak-069460561ad1<br>
&gt;<br>
&gt; Best regards,<br>
&gt; --<br>
&gt; Alexandre Hamamdjian &lt;<a href=3D"mailto:azkali.limited@gmail.com" t=
arget=3D"_blank">azkali.limited@gmail.com</a>&gt;<br>
&gt;<br>
&gt;<br>
<br>
NAK<br>
<br>
Existing patch sent 25th of Oct 2026:<br>
<a href=3D"https://lore.kernel.org/lkml/20261025-upstream-host1x-mipi-clk-v=
1-1-6bc6e755b4cb@tsv-stahl-riesa.de/" rel=3D"noreferrer" target=3D"_blank">=
https://lore.kernel.org/lkml/20261025-upstream-host1x-mipi-clk-v1-1-6bc6e75=
5b4cb@tsv-stahl-riesa.de/</a><br>
<br>
Reviewed by me and Mikko.<br>
<br>
Maybe you should consider checking LKML before sending your AI slop?<br></b=
lockquote><div><br></div>I will be more careful. My goal is to upstream som=
e fixes (mixed of AIand hand made) for T114.<br>I hope to submit without to=
o much=C2=A0<span style=3D"background-color:transparent">friction. Sorry fo=
r the duplicated workload this was not my intention.</span><span style=3D"b=
ackground-color:transparent">=C2=A0</span></div></div>

--0000000000009b62af0662fd116c--
