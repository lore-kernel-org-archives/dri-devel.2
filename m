Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ECE0606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 14:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EwnWyh/I
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 916AA10E797;
	Sat, 19 Dec 2026 14:10:04 +0000 (UTC)
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com
 [74.125.82.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D862E10E7A1
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 14:09:58 +0000 (UTC)
Received: by mail-dy1-f174.google.com with SMTP id
 5a478bee46e88-38692f62b22so5440005eec.0
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 06:09:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797689398; cv=none;
 d=google.com; s=arc-20260327;
 b=cqD0k0BPnfgnWJA/tffukUiMxUdHkrSbGIgaba1vfQXBM4VZHKio1YHfICfbUt6VOz
 iQk1WHUojruu4LRZv0SWXBNQFtw3S+i0g8vve1u8B2IN9wdzh5AiGraEzqZyb3IFcsg5
 TQC/79PW7cRp2ibCeDxJ215vLFm1jHremjjOQRv52qvlXjppJx0untXa9OTkXNecC+7n
 9L0pWYDv3NDRPKAATFnvnQoOgcWjdnlE67C91kKbuIW07MmBvxfzgfc9q7gN6nGK4d3w
 HBV1QEP1FWidfDLH25sgrEupY/y8dmksdHLl180PmPvpajcdLOu8wrFvIvYbgjLskvAp
 rJyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=7oyrO9u1nmz0mja52oYQ+isQcpkkDuaKvcY4XGMIEEQ=;
 fh=4nxcihMrGFTeIG+y2WGXS7VnqUwlBt03lA/MOtvIIjE=;
 b=MgP9QndnqnWHmHcdCjRhogRo9E7pGiPQU3511C4cS/pDyThZidQbcJcbe7Xg7SCC10
 qPbXbP6SKyCBk6/v404Ws7gmTU6UIwQ+nyly7Lyq7sYe5SflbX7OQgsMQpKqr1lZ7Tye
 FP20kYrXBgVrU2Bxs6q6AcloP06Eh8QDxe6vO433qkp2BqTg0cg9FJbT8dA8W7n8s5Qw
 abJzTxOuPulUxz4YAXssz0Q0UpDPz0akS+AgQa1X1PTQLPfbDTcWBcWP/C0Sw3Rd6/7g
 Tceu4XA3Kw4SRg4yq6std+cjOSu1xPZlR41q5ZeDUuJ2qTilxQPrQsGRjwBUAbh2sT8x
 goqw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797689398; x=1798294198; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7oyrO9u1nmz0mja52oYQ+isQcpkkDuaKvcY4XGMIEEQ=;
 b=EwnWyh/IXuvE+mfNE1DFnamIo2lv6g4DrO8cHkIsLl4BRKygZQNXmbziF8ZDpfbLDB
 9rJ/JcDvyM30OQtKOeeJjdo9Kuofaj5bp8vYaqGGfP/VCFm+5VMJZzUaCoTRfbgpWcUJ
 7dGl0m7rfYnNy9RXGmOKhSXaJth6j5HL4cPsxneULdgUFSNOCyCguC2GaizGGkFlqIUi
 sxEL0k4j840hSF2xCH7qCKxM3P4CQ8x4pVU2nvVKlEgLl7Qth46BuiwZi24E3OvRH+cd
 Fj34k5I1ab9Bj+AQhf1TT0tStgRUBWGIcWZYRasaOMOeUeE4YA8xYLwOhWZndmnpW8oD
 8Lgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797689398; x=1798294198;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7oyrO9u1nmz0mja52oYQ+isQcpkkDuaKvcY4XGMIEEQ=;
 b=SpUfQndFN7+/IEs4eaGO4+6dvpYyWeDLhCKRXmn/jOlmNL3lVs5mf0kVVE4jbrKJ0x
 ymnKPokSfy1g/ZAkv3y+tJ8yOakM0AJV5flIcDpCevlbAZ1dZFAksqSWK0wSKIvjihDc
 5W7q61+6yAiq99sWXngiDPhIPQFhO3K3Qx1wsh1A2R4IJzMYnG+kWoJgQP1Vf/oCdPk2
 g7/s44BZDNIozRG4dL3nKyzB4fdDsHNkkJ5wHzI9QAvkY/EUvPtSU5O/8HflO6mQBF0u
 7WEio77HvqofbdYZIxJ8iRpzxi+jNt2+XIYa2sxGhRx4WVlt/ZZBuRiq0bZxCd5uLpg0
 rBBA==
X-Forwarded-Encrypted: i=1;
 AL+hErFm725wjP1TuFvDHnRku0/4YCSSWybk5BDwPjluHy0aQhHQfdMgAro+82zGFkoNOh99sERSeVqsX8A=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEyVh4LvuvLDfJektebqF6sq5ZNVm/M6ZT0n0OSSVP+7cMO+e3y
 XWDQvN9+bMo4kDi9+hpY/VvnNg1uZysTz/gx9dIh/7SNHGYQniaRZOp0JRn5ble/wP6Gb8Q04I0
 MB7GRmdtOivSAOYBnzr5mcqf41wcrehPm3g==
X-Gm-Gg: AZFdTZewzY5lfYAm8enAI1QGWOPC8+7lr4oxm4O0yok1n20/wnNC6T2Wp3kmrm4Mkjl
 rnLbg7W2nOWLodQyPpYv4bNOrk2wZzukIhoavucJ9eZdh01Im4klRuOo8/7fCtIvlHPj7n8YEfW
 PCYfMZ5xloqHYHM/L0W0nCrJtkrqq3NxnJsuanW0uY1xgslXiGsxE97C8gErTF61OPcbN3cdVQU
 4bk5GnKqSarKnI8CgfPqeCRLeOP12PODfPf/GtcIMz4yt63vMdqutnlb8qX2UFL//0mJQ+0MUkb
 jO4YmTWR1iUuOtplXCbStHXpQxMscAjRbvEIL2a7Kv4bZ6ZE8SwW1+thqe6g5YlNPk6EltCe6Tl
 4+7tfYlyez94YwtqMfn9skq//NNhUBB7hdAMXOt5Eb90FAfQT0OeoUsFxAkkLofE4X1xMy9qegX
 /dvTv/x9QH+/gCZq6hu00nQB06z5YywWfIK9HSGfVvPdnI+G8AGFDn
X-Received: by 2002:a05:7300:5415:b0:386:8d2:929b with SMTP id
 5a478bee46e88-38a9a08b170mr2807821eec.23.1797689397955; Sat, 19 Dec 2026
 06:09:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219-tegra-mipi-clk-leak-v1-1-92b329c6a8c2@gmail.com>
 <CAPVz0n0X7385BMjPerbSm8kbL7vyH+y940QK15_+D56mTxn0vA@mail.gmail.com>
 <CAL5cOWt3J0nTrA3HJE3VAMp58iwMT7D5J2ciKpV1YP_sCwn5Dw@mail.gmail.com>
In-Reply-To: <CAL5cOWt3J0nTrA3HJE3VAMp58iwMT7D5J2ciKpV1YP_sCwn5Dw@mail.gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Sat, 19 Dec 2026 16:09:45 +0200
X-Gm-Features: Aa3M54okhsNSxrql_FWlzHBHYgLgv0c5jTfBoOtZ_voU6N4UOehB3ZNcphGi5xw
Message-ID: <CAPVz0n1yQR0AU5gSHN-WUcjizFJgUXjzTMLdfSMLa29DmHx46w@mail.gmail.com>
Subject: Re: [PATCH] gpu: host1x: mipi: Release the clock on power down
To: Alexandre Hamamdjian <azkali.limited@gmail.com>
Cc: Thierry Reding <thierry.reding@kernel.org>,
 Mikko Perttunen <mperttunen@nvidia.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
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

=D1=81=D0=B1, 19 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 16:0=
2 Alexandre Hamamdjian
<azkali.limited@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
>
>
> On Sat, Dec 19, 2026 at 8:38=E2=80=AFPM Svyatoslav Ryhel <clamor95@gmail.=
com> wrote:
>>
>> =D1=81=D0=B1, 19 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 1=
3:58 Alexandre Hamamdjian via B4 Relay
>> <devnull+azkali.limited.gmail.com@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>> >
>> > From: Alexandre Hamamdjian <azkali.limited@gmail.com>
>> >
>> > tegra114_mipi_power_down() enables the calibration clock to write the
>> > pad registers and never disables it again. Every power down leaks one
>> > enable and the clock stays on for good.
>> >
>> > Fixes: 15372d4be7f0 ("gpu: host1x: mipi: Power down regulators when un=
used")
>> > Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
>> > ---
>> > Found on the NVIDIA SHIELD Portable (Tegra114) by watching the enable
>> > count of the mipi-cal clock in clk_summary: it went up by one on every
>> > panel power down. With this change it is back to 0 after boot and afte=
r
>> > each panel off/on cycle, and the panel still comes back.
>> >
>> > Nobody noticed so far as mipi-cal sits under clk_m on Tegra114. A
>> > separate patch for the clock driver moves it under PLL_P_OUT3, which t=
hen
>> > stays on because of this leak.
>> >
>> > Tested on top of v7.4-rc7, build tested on linux-next.
>> >
>> > I wrote the change. The Claude AI assistant spotted the growing enable
>> > count while testing, drafted this commit message and ran the builds an=
d
>> > the tests on the device.
>> > ---
>> >  drivers/gpu/host1x/tegra114-mipi.c | 2 ++
>> >  1 file changed, 2 insertions(+)
>> >
>> > diff --git a/drivers/gpu/host1x/tegra114-mipi.c b/drivers/gpu/host1x/t=
egra114-mipi.c
>> > index 49ed05d1a623..06130d453b9e 100644
>> > --- a/drivers/gpu/host1x/tegra114-mipi.c
>> > +++ b/drivers/gpu/host1x/tegra114-mipi.c
>> > @@ -197,6 +197,8 @@ static int tegra114_mipi_power_down(struct tegra_m=
ipi *mipi)
>> >         value |=3D MIPI_CAL_BIAS_PAD_PDVCLAMP;
>> >         tegra_mipi_writel(mipi, value, MIPI_CAL_BIAS_PAD_CFG0);
>> >
>> > +       clk_disable(mipi->clk);
>> > +
>> >         return 0;
>> >  }
>> >
>> >
>> > ---
>> > base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
>> > change-id: 20261219-tegra-mipi-clk-leak-069460561ad1
>> >
>> > Best regards,
>> > --
>> > Alexandre Hamamdjian <azkali.limited@gmail.com>
>> >
>> >
>>
>> NAK
>>
>> Existing patch sent 25th of Oct 2026:
>> https://lore.kernel.org/lkml/20261025-upstream-host1x-mipi-clk-v1-1-6bc6=
e755b4cb@tsv-stahl-riesa.de/
>>
>> Reviewed by me and Mikko.
>>
>> Maybe you should consider checking LKML before sending your AI slop?
>
>
> I will be more careful. My goal is to upstream some fixes (mixed of AIand=
 hand made) for T114.
> I hope to submit without too much friction. Sorry for the duplicated work=
load this was not my intention.

Please do not take this personally, but this is like 4th or 5th report
of same issue. Integrating patches may take quite some time
unfortunately.
