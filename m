Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B5EA606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TBOPSQLz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F28E610E5E3;
	Sun, 20 Dec 2026 11:04:17 +0000 (UTC)
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com
 [209.85.219.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C853410E6EB
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 14:13:33 +0000 (UTC)
Received: by mail-qv1-f45.google.com with SMTP id
 6a1803df08f44-91e7af9a67fso17360106d6.2
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 06:13:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797689613; cv=none;
 d=google.com; s=arc-20260327;
 b=TiNUWfguei7Bu9r8d++43HEmizoEAqWOSp4eY6aDoSaKu9ki/mIWtM44nBLu1dAi6B
 s8SiLTRPYFvWfmWdKly4sCz2xD/ob5aM46bLFdkQoqcZmDt8BaXqLvG7RNPqJ+VlQO8c
 JJpp/dTjK7JgAl74JQkx2rgo7hxjQhOkaSAuqX3h3VIQxMvzzVEXU40yBYEPMk/srV11
 voP8fKW5SR0jHotoqA5hmU0BsjvL7WQsyGM0t+sKUU1O8NQ/bPvfG+qv6pRg05JSSCQQ
 5V+a21j3x+YCINCnJZpO55zhu3Dt5kCT7Vb0cZRVk0nCgGny3JCFyuVZAVZk/BYcW6nO
 aSTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=YA1gPGKezfuc/kdhlFrZ7PVpVL2EDtp/ZwAjx7XOezQ=;
 fh=AtBjqzWb9uiY9DD3jGwjH92fPr6Ott5FsE0iGiAfu1w=;
 b=ELhsvPIcOmu4kPNInPfuLUxC/+jVvr1IrcIYyUkdwXhGn59kLGdydiWdI9deTi3zOt
 Zlxd0d+hQnp6XyFQVgb5vXWOE7C6gN4K9yoKu2IIEw65m6SoPm7NaHvCPg8NRp0AR2yS
 10FTqg9WmxRp+co+/1eWmmeCEaCFr+AmJr4p3hVjMSoll/H0eglYsqRBtZSImT50PNHO
 fi+NlglD9E6TOm2ujmRZsE+JTysj9PxYIandjbiyIK6PlBjIRvk1wJyTGiSlokqSCk4b
 SrnynIWYBKR946vuOd15hOH0IIS1t3nyTe2Z1wBT8zFPXpHmaZtGEZeDOFRWj95EeGX4
 bATA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797689613; x=1798294413; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=YA1gPGKezfuc/kdhlFrZ7PVpVL2EDtp/ZwAjx7XOezQ=;
 b=TBOPSQLzIqkNvI6/kDM/lfyVGW6QaPEd1GoSfFtC4fEChEwAXHqKqew6NaCPZ7Xmyp
 1gVVc9awNju2kfHDd+bfETlBB/PLyLfAY7UDxGKrTqx3ykxxDetIaJF/FKhE/Ppky9Sf
 0E8BbD17oBRP3XYVGuJJysAmTv054OXKDg+jX5RAfZsF75tdiuvJ5gS5YELIhWSWegXu
 5kOIAuixmNwjPJN9Ak96eyi/MMfp51n4DDEzgQYPOV/JyR9p67snW9bnUNOp8HXrxVb0
 sQmUnAzVFrsaAjXs/JuGkIJwSY/mE88TW9By+aucORzzLU+KH8smgRYaz1ikUjxkm+wJ
 eDig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797689613; x=1798294413;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YA1gPGKezfuc/kdhlFrZ7PVpVL2EDtp/ZwAjx7XOezQ=;
 b=aA1bkqRHBLpb8fTXaKn/+ZezWgeII7ZEVB6zk2mHTOArBzO2aMGUhZoHCgNtCcJr1M
 kt74dgoaSM7OE07J/IbaLc2U/FT0SzngpFJELw12KuhuARHsq/VnD4c/cx3mIOw7+cxm
 QcLwJCqAKugPqnQN6MbAkSgPa8Lcf/RLOh1fqhLwbwvykdFzseTzjycJIyfpvaUZH9vH
 RuB9ZQCHL8gIz9siRvfnJrW59CvmURpeMPBqQlZnM9ZlMXrf66g1a7eXUP8mqmdW27mB
 SVTQGyIKBIH8QJovdq00oux6LsikgLYr91xWZDu/8e3+2cLy/LUjouA61vBgZYs8XiT5
 4u0g==
X-Forwarded-Encrypted: i=1;
 AL+hErHIU5nBuwGpspZWbxuuDe3ZVKJPQQQXok7+UEm90xaQD13sjXGw2C5tPSoYzfh3qDym98U7GGqrjAw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEDBuYL/rycr+3UttM/QDu+xx2yoBJ393YmPILU3EZOKkj3+SUW
 gTEZm+xQKzu0AQfWe+QUhKlJiKqWAularI3wm16kHI5ZJThL3YqDQpxCZYKS83ZgxYlO8qQ24Ek
 tDmYHzR0KIyWhgRSzUzBYueW7rDGs4hU=
X-Gm-Gg: AZFdTZfMgl58iwhLvUITowSBZSmh8qtqI38wE8RlIxXtpp5S68BYuDG4gsPhMF9+xJW
 n8mGmIuOqWyjCz2IlKQNKs6xM0kTwmOWWp8iLTi3ffvEnsIA5qUklGc/WqhlIKIb2rn8MNO6Zib
 pG9Z1d0+qp5KSr2yqz0folumcTBuEj/Dc27bmhEPEGpvcSOyqkgOONE9iGYyD6pDEbLK9BDi18Z
 tUdhgaXT88hTeKadDTT62tPHVzylYBTEaJ1F30lmlNBADsyizOV1B8fpimdamGntNuMLpwagR62
 Wuu3bcQWeE4ANcLL8MKFcjJY8aqRck1TpYZeSeKOlW+2kpSs0XDYW+MXnj5TJuBOIyWXHCew7FH
 YJrCSPvt7iC6fsVT8UJtPO8VbP1QnIR8zKBEvGzTHIphnunC5/Giq+FXuUhgQJ50N5IaX7Htum+
 KsEg==
X-Received: by 2002:a05:6214:f2b:b0:924:329f:3c88 with SMTP id
 6a1803df08f44-9246edad1aamr33026196d6.56.1797689612593; Sat, 19 Dec 2026
 06:13:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219-tegra-mipi-clk-leak-v1-1-92b329c6a8c2@gmail.com>
 <CAPVz0n0X7385BMjPerbSm8kbL7vyH+y940QK15_+D56mTxn0vA@mail.gmail.com>
 <CAL5cOWt3J0nTrA3HJE3VAMp58iwMT7D5J2ciKpV1YP_sCwn5Dw@mail.gmail.com>
 <CAPVz0n1yQR0AU5gSHN-WUcjizFJgUXjzTMLdfSMLa29DmHx46w@mail.gmail.com>
In-Reply-To: <CAPVz0n1yQR0AU5gSHN-WUcjizFJgUXjzTMLdfSMLa29DmHx46w@mail.gmail.com>
From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Date: Sat, 19 Dec 2026 21:13:21 +0700
X-Gm-Features: Aa3M54p-30euvuid12HiY81gf0Hy0DjuZZp_GKoYAay9s1RFdyIQXxTgu16SL6c
Message-ID: <CAL5cOWs4e9FNzycqF+=FK7OU8x1vRZZtVjfEtZ-W+Y8_grNpEw@mail.gmail.com>
Subject: Re: [PATCH] gpu: host1x: mipi: Release the clock on power down
To: Svyatoslav Ryhel <clamor95@gmail.com>
Cc: Thierry Reding <thierry.reding@kernel.org>,
 Mikko Perttunen <mperttunen@nvidia.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Thierry Reding <treding@nvidia.com>, 
 dri-devel@lists.freedesktop.org, linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I understand that the role of reviewers is not to handhold
contributors, who are expected to be fully aware of and in control of
their submission. This is even more true given the kernel's welcoming
public position towards LLM-assisted development. I respect your
position and point of vue.


On Sat, Dec 19, 2026 at 9:09=E2=80=AFPM Svyatoslav Ryhel <clamor95@gmail.co=
m> wrote:
>
> =D1=81=D0=B1, 19 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 16=
:02 Alexandre Hamamdjian
> <azkali.limited@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
> >
> >
> >
> > On Sat, Dec 19, 2026 at 8:38=E2=80=AFPM Svyatoslav Ryhel <clamor95@gmai=
l.com> wrote:
> >>
> >> =D1=81=D0=B1, 19 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE=
 13:58 Alexandre Hamamdjian via B4 Relay
> >> <devnull+azkali.limited.gmail.com@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5=
:
> >> >
> >> > From: Alexandre Hamamdjian <azkali.limited@gmail.com>
> >> >
> >> > tegra114_mipi_power_down() enables the calibration clock to write th=
e
> >> > pad registers and never disables it again. Every power down leaks on=
e
> >> > enable and the clock stays on for good.
> >> >
> >> > Fixes: 15372d4be7f0 ("gpu: host1x: mipi: Power down regulators when =
unused")
> >> > Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> >> > ---
> >> > Found on the NVIDIA SHIELD Portable (Tegra114) by watching the enabl=
e
> >> > count of the mipi-cal clock in clk_summary: it went up by one on eve=
ry
> >> > panel power down. With this change it is back to 0 after boot and af=
ter
> >> > each panel off/on cycle, and the panel still comes back.
> >> >
> >> > Nobody noticed so far as mipi-cal sits under clk_m on Tegra114. A
> >> > separate patch for the clock driver moves it under PLL_P_OUT3, which=
 then
> >> > stays on because of this leak.
> >> >
> >> > Tested on top of v7.4-rc7, build tested on linux-next.
> >> >
> >> > I wrote the change. The Claude AI assistant spotted the growing enab=
le
> >> > count while testing, drafted this commit message and ran the builds =
and
> >> > the tests on the device.
> >> > ---
> >> >  drivers/gpu/host1x/tegra114-mipi.c | 2 ++
> >> >  1 file changed, 2 insertions(+)
> >> >
> >> > diff --git a/drivers/gpu/host1x/tegra114-mipi.c b/drivers/gpu/host1x=
/tegra114-mipi.c
> >> > index 49ed05d1a623..06130d453b9e 100644
> >> > --- a/drivers/gpu/host1x/tegra114-mipi.c
> >> > +++ b/drivers/gpu/host1x/tegra114-mipi.c
> >> > @@ -197,6 +197,8 @@ static int tegra114_mipi_power_down(struct tegra=
_mipi *mipi)
> >> >         value |=3D MIPI_CAL_BIAS_PAD_PDVCLAMP;
> >> >         tegra_mipi_writel(mipi, value, MIPI_CAL_BIAS_PAD_CFG0);
> >> >
> >> > +       clk_disable(mipi->clk);
> >> > +
> >> >         return 0;
> >> >  }
> >> >
> >> >
> >> > ---
> >> > base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> >> > change-id: 20261219-tegra-mipi-clk-leak-069460561ad1
> >> >
> >> > Best regards,
> >> > --
> >> > Alexandre Hamamdjian <azkali.limited@gmail.com>
> >> >
> >> >
> >>
> >> NAK
> >>
> >> Existing patch sent 25th of Oct 2026:
> >> https://lore.kernel.org/lkml/20261025-upstream-host1x-mipi-clk-v1-1-6b=
c6e755b4cb@tsv-stahl-riesa.de/
> >>
> >> Reviewed by me and Mikko.
> >>
> >> Maybe you should consider checking LKML before sending your AI slop?
> >
> >
> > I will be more careful. My goal is to upstream some fixes (mixed of AIa=
nd hand made) for T114.
> > I hope to submit without too much friction. Sorry for the duplicated wo=
rkload this was not my intention.
>
> Please do not take this personally, but this is like 4th or 5th report
> of same issue. Integrating patches may take quite some time
> unfortunately.
