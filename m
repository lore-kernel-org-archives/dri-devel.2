Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF092606A32C
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 11:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z3jKoypf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2D31F10EF9A;
	Thu, 17 Dec 2026 11:59:06 +0000 (UTC)
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com
 [209.85.218.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1155D10EFC3
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 11:59:00 +0000 (UTC)
Received: by mail-ej1-f44.google.com with SMTP id
 a640c23a62f3a-c55995a9ca3so91573666b.1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 03:58:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797508738; cv=none;
 d=google.com; s=arc-20260327;
 b=ljsnszbGa00k+ztwq3u4t6vtZf6zt9toxPLaVj6XUlog8DRFeWSANkSfLqqizS3SfD
 +U7WeKiFhjShPlarbOR/LuOUj9NVPAjCr5AdgO4QGegTPeAwdlS2XKDDPLJNHGQO96hH
 ByCsmMy0dIARmjcgspWH1Qh2K+jbRQb+CLsFyJh7qqEvT/Go+TLj8gd7aDXkEVgXI3Nt
 xC4g8F2bKPKBOWbn6Kjkx1q/iHwPG8cpmaIv/9PAOVQ6ep1we6ziQczDh2fuTNubsc8A
 1YhCZqxbSO40QO5hVGo8B40iqqfGFjOjyPStpHT3sUdOtTA5vyX7HN7P7kaiR6HEY7sp
 F4Yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Exus+yVv2Ka5Pmd0nQLZRYMbBrUBW8tRvWEHT+jdJQo=;
 fh=0OQYp4r4T0TOExmVSSI0Qw6bNEVfZ72QzmxgZnvNeKo=;
 b=ezpC0kSr83Il5xeTQitIip+woaqQxt+KFS156lDJBa184nX1mYADmzn3BfvuzM1j2V
 oGoS6AuKP6OYdSivMM9K43teELel5knuni3E5Gq+/v5VgPESbCUaWW6SupszwXxTilOC
 FnCPMrLnotJTb+lVcocxTH6yNKFlihhSV5tURlZzs1IH7tKkKCSuvomBf4bc3odMjFRn
 5fZV8rOxa7XqF5+yLkT1K5fNCj/yJiuDcBfBnx+tsntxB/Q2MDhOysTMA7Y9Hvfcl09p
 47eMpRqM+mgo9nic0mEhETP5xVcSkhXEnlvUN+v7CFasVZhbIX0Lmai5NX+d0j+LU5MT
 pzfQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797508738; x=1798113538; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Exus+yVv2Ka5Pmd0nQLZRYMbBrUBW8tRvWEHT+jdJQo=;
 b=Z3jKoypfhsxW9RB2I4wNRH+gheXaAyMvN50Ln43SJIWyPii5Q4Uu8eYRwyrzBXUilk
 XTXc9I+y7uE1cJ3ZVYufo/EdFs8l1L6UbPToVe6mchLczmZtZPex4CCG20a7imFYtCgT
 V2t0k2YeFKLKcS9mdZqeeWluX/l0OHa+/YQ0Kk2Q3fq9zKgXw70AbHDKG3h45rcP12fj
 /oqJ4LiDmc+Q2SbHeZ5xvOflG7kU4Uz31EB+NORYsGzhwTuqTZ9MyzQc2N4C1PzR19r8
 g9kDMRZAGpcGcUaYMKFOHG9MOAYtpC0BOAe6hVQ5aYBOdXtv8yPcrIe5nmf2Wp01xeWO
 FWbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797508738; x=1798113538;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Exus+yVv2Ka5Pmd0nQLZRYMbBrUBW8tRvWEHT+jdJQo=;
 b=WmNZ9i7YxmNFb71kn3I9bJqZy9UzqCDvAxEdINmLhFlbKS9zn+pxlzPr5PH+02j+MR
 K7baUXyAXdPx/BQZAKjnLeCxJDJZpTp2YRIuZ10FkAPkaz4ZW9rMAmgGVJ2UrbERZfiZ
 +mevTf27RFQy/Xz3pJr2iQ3BW+J7z1t5X1IFoyM+Y2N/FCn3YMsfEZ7OagWIsl/b+Jb2
 QT3Bjvm4UjMoekJN9ZChVaqru9mdIuYiBJBlDIM4DFXD+vv9e6G2FPv+fejTPv9h31fr
 utzLNYG1jCWt1T3V03zOghVYP8cbPZ2irdM8rLZGIZu3TwVuZV2r9bsCbQW3A+Dgwh1/
 hbDA==
X-Forwarded-Encrypted: i=1;
 AL+hErF8Jj0Li1vGU4X79CM/+OAv0E1TPuxXfoZMAXKTDgTbaA6zYaFqvITAfrumG58BplXUqf1pWPGZtdE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGbjlQed5Sd52ahFSXi/YrclyDAJzO1C80CpOiHO8bZ4dY27IaS
 8O9w4NR9QLZJlB1y4wpT0nwzHQ7UrYX1axk+SOBpvrAzZdv78GBELg/srxtP3vWr5WkhYKyFY6y
 2xLpHn7M8C43lYwVvWrFlPqbK2PbKgkYtzdCEcEM=
X-Gm-Gg: AZFdTZfKwhJT3rB48ACyHEdw/Lp3qo9BTBL03hYzAodKVkTljLzhazlKyuOIptvkQgN
 MFLtWSlZqOaH+YsEXQlTCQYW4n+5v1anaT1qY+EnZx5gZst2nTXvulGjTDCTSU6Fm8EqrsiBGyk
 W+cDY9AkwDeFGVWsNBmWdAVnP/pqbuFie8L25XYdAh1lK8h1Uw0tcl5VIJxcG7t2yQ0Mvo55bYC
 lKmlgTOgZfcVEv1C0RyCf7lcCQXY55qvUOwgPsZ62VnTn4o3Ez4vTc2Q4AxrvsDT4jtwIecfEm3
 1flSwIfsOZj+KpHRvwMAzh69A1rXvmAbGkPyeRLOJH/CZ2oqOayvPMsBUIkEN83OACS6/oZBHAJ
 8iFp7739gKDq7rV7Hd6L59tjAiIV3Rep3dpNUvvvCExlxMaQ5t/yiNBC2kB4lYFXd2gkzazMQmy
 jjD1ektO9kmOtxT7km0Ni5kxY5rnQhWBNnTg==
X-Received: by 2002:a17:907:fd8a:b0:c50:475d:980e with SMTP id
 a640c23a62f3a-c56a36f77f7mr113981966b.38.1797508738157; Thu, 17 Dec 2026
 03:58:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260514174008.4515-1-ms.bulatov7@gmail.com>
 <CAEyM3Y1QBGHedKixcW7o+9F=p7wQfDow6p2vzaK3fS4ZWP5Fxg@mail.gmail.com>
 <13c1438d479b292a81db412766a499a771ff7a85.camel@maintainer.cc>
In-Reply-To: <13c1438d479b292a81db412766a499a771ff7a85.camel@maintainer.cc>
From: =?UTF-8?B?0JzQsNGA0Log0JHRg9C70LDRgtC+0LI=?= <ms.bulatov7@gmail.com>
Date: Thu, 17 Dec 2026 14:58:46 +0300
X-Gm-Features: Aa3M54oz-JXXnvYIWdWdmYWoj93piNaWl4cxUMf-9ttSmgOvHTPNJELphsD-VSE
Message-ID: <CAEyM3Y0E4crMfz7BWZwE3bU3TVVbXbeTZ4xuNuKem20fdoztmA@mail.gmail.com>
Subject: Re: [PATCH] drm/nouveau: handle nouveau_hw_get_clock() return value
To: Lyude Paul <lyude.paul@maintainer.cc>
Cc: Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Ben Skeggs <bskeggs@redhat.com>, 
 Dave Airlie <airlied@redhat.com>, dri-devel@lists.freedesktop.org, 
 nouveau@lists.freedesktop.org, linux-kernel@vger.kernel.org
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

No problem, thanks for the feedback.

I=E2=80=99ll look forward to the review, then.

On Sat, 5 Dec 2026 at 00:51, Lyude Paul <lyude.paul@maintainer.cc> wrote:
>
> Sorry about the delay btw! I spent pretty much all of November moving
> into a new house so I'm only just catching up with the huge patch queue
> for nouveau. Will review this in one moment
>
> On Wed, 2026-11-25 at 15:46 +0300, =D0=9C=D0=B0=D1=80=D0=BA =D0=91=D1=83=
=D0=BB=D0=B0=D1=82=D0=BE=D0=B2 wrote:
> > Hi,
> > Gentle ping on this patch. Please let me know if any changes or
> > further
> > information are needed.
> > Thanks,
> > Mark.
> >
> >
> > On Thu, 14 May 2026 at 20:41, Bulatov Mark <ms.bulatov7@gmail.com>
> > wrote:
> > >
> > > From: Mark Bulatov <ms.bulatov7@gmail.com>
> > >
> > > In the nv04_update_arb() function, MClk and NVClk are passed to
> > > nv04_calc_arb() or nv10_calc_arb(), where they are used as
> > > divisors.
> > > MClk and NVClk are calculated using nouveau_hw_get_clock(), which,
> > > via
> > > nouveau_hw_pllvals_to_clk(), can return 0, resulting in division by
> > > 0.
> > >
> > > The result of nouveau_hw_get_pllvals() in the
> > > nouveau_hw_get_clock()
> > > function can also return -ENOENT, which is not checked anywhere.
> > >
> > > Fix all this by adding a check.
> > >
> > > Found by Linux Verification Center (linuxtesting.org) with SVACE.
> > >
> > > Fixes: 6ee738610f41 ("drm/nouveau: Add DRM driver for NVIDIA GPUs")
> > > Signed-off-by: Mark Bulatov <ms.bulatov7@gmail.com>
> > > ---
> > >  drivers/gpu/drm/nouveau/dispnv04/arb.c | 3 +++
> > >  1 file changed, 3 insertions(+)
> > >
> > > diff --git a/drivers/gpu/drm/nouveau/dispnv04/arb.c
> > > b/drivers/gpu/drm/nouveau/dispnv04/arb.c
> > > index 1d3542d6006b..2f59b8739fc1 100644
> > > --- a/drivers/gpu/drm/nouveau/dispnv04/arb.c
> > > +++ b/drivers/gpu/drm/nouveau/dispnv04/arb.c
> > > @@ -202,6 +202,9 @@ nv04_update_arb(struct drm_device *dev, int
> > > VClk, int bpp,
> > >         uint32_t cfg1 =3D nvif_rd32(device, NV04_PFB_CFG1);
> > >         struct pci_dev *pdev =3D to_pci_dev(dev->dev);
> > >
> > > +       if (MClk <=3D 0 || NVClk <=3D 0)
> > > +               return;
> > > +
> > >         sim_data.pclk_khz =3D VClk;
> > >         sim_data.mclk_khz =3D MClk;
> > >         sim_data.nvclk_khz =3D NVClk;
> > > --
> > > 2.39.5
> > >
