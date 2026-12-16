Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1191E606A332
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nadox.se header.i=@nadox.se header.a=rsa-sha256 header.s=google header.b=hGxTPA12
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 76582112742;
	Wed, 16 Dec 2026 10:43:02 +0000 (UTC)
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com
 [209.85.208.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 85E6A112712
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:32:17 +0000 (UTC)
Received: by mail-ed1-f47.google.com with SMTP id
 4fb4d7f45d1cf-6b587538a37so1886727a12.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:32:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797417135; cv=none;
 d=google.com; s=arc-20260327;
 b=dTJ71SS2TMOg8tnvXiVePEJ8HQzn9hLk9paqoP64Mewqmd7Dnzc4rjqY7fM9xn2Ugb
 oEiyKqKZ86MgO4319/H+6oWT7XSaWODSeP69hUZAFkH0FvGlxmXWGKNPZbE4LI8KvgRY
 Z58sKxyRo82dp9z8COmJYMnuJXW61eVUXqHJ419ykszdTcyQJ0JYXGInweKQ8Jd2Ivxk
 zXM1r4V+eNmD0E2c7QnKafNryWq+roW9XrkLkfuJSHX3nbT8j3mBGtxoP5U4B8kcvNQB
 4GDl6Wkrq0PCvy3clWwqkM6dBntrxSsmfksKusXvw1uP6x4ZuhbHcYaLYHRBe7wHBQkw
 nQxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Uu8DjbQBYOqfQG6oDXf45LE3MvcIuboOcHg1PhA7fGk=;
 fh=cNPQIn1dyUIfUutmnV1kSHigB4Z+UqBOeg7yqq2wFmU=;
 b=jecxpclIkEQOkfuVCpq7WVB4UjefPJBpvbAUWIxTLnhFUPjEgLR0dzWDezyTG+VpM3
 civ80mOw7kuvvN4b1Jk2HyEkMBZqAyscBEVzb+7VP+ESGGssbjoD2mii3QA8QzmOtNZ3
 WfoeXV/x3YP5dSZWx401qRJQ7ESuzdEdl+GU/7kIMQa1eCXEgDwr2PyrTRgiZQMTvHF1
 3HERLmnFgoNB5BHqTBY8nV9/mJhpGyNaUK1977Un8YMSBYTIFzksGD3OlPahLUpwG1c5
 Fk8Q3EW6GOE9DB946rPYGPlx13+vPImVnLJQ0gX3iauHA4jsHJFjS7WtjMpFGmlnVbZw
 Ilbw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=nadox.se; s=google; t=1797417135; x=1798021935; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Uu8DjbQBYOqfQG6oDXf45LE3MvcIuboOcHg1PhA7fGk=;
 b=hGxTPA12hcyALA35/pDLyoS4iHk4F0Qef05BGEdUZVqKMLQ35tlqTavUrJ1hIOhTKr
 eEvpAmyNV3gZ2Rr+PLMZzxELNwDVDfz/I5c3MsfNVAaWLE6lcOdkIKNXPqKEIOYQaj3y
 JjC9WOWUQLBfxWvOoTmdXjy3d4E9Tg4ln7VbB8oO1X2UUR7JECU3T3ClgVYFIq5PULTW
 zADSqfQ+xPbcGqMXCIYwyB/zj2kCvttZDxTmkCTUBIkFE+ZE8rYQfyCApaAFAoorVxNZ
 TBcrp5jNnO9N8apqX2nmTLCveXJ/ElFbzDB9/dHB+wEby39YFUjlsYrYTAD9ul3zSpdy
 4Law==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797417135; x=1798021935;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Uu8DjbQBYOqfQG6oDXf45LE3MvcIuboOcHg1PhA7fGk=;
 b=WDZoD4Q9WNl8tVxI5y6URplsMum3seHJ5qxumsjC/Px3BEIdESI9AL8PLOZlYxT/fJ
 9JFD35sjrH7QTcGvvlwgXHljwD4/FLp7fTPz0AxGRmt6dHCS4go3MOCRKJ7KFoosjd+v
 TooqZXWX+YmgxInVJ/HORTV4H8vT0KVvJ+R3h5TBnyLOAE6zo8fEMZO5GagY3H1MQ3mz
 FiZ3ayqdXcdQmyJ7JUzp24JM+KLn00x4bD6oaKPLK/DPgpOrIjGtHfN5lrpA1Ag1q6Dg
 LPX6ImgXpC8yIoLRnDjlOD9dBKfw95gMCts1gkZnNZjCLpb7e/TJ4bNwWWrmn9eDTbjs
 8WtA==
X-Forwarded-Encrypted: i=1;
 AL+hErGxMG8z5LusOLN4ZglvgvAs9kde6Evh2FwitRCPNRb8pwtlX6vgh3gp3DASdXebEvdjVbU+bJAZPBg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE1PLL5C0/c7X74l9OI6iQ5IBypGTlChRLIEuISsCrzLA4dID+R
 544mGcXeVjiRcbHtehbca9aXuV3BOFewcuLBtuipLbs34Uj5vWNPdV/rJQNIW9W6tiESrKI2uV4
 45l05h4XSB3qtGrvO+33AOFVITThJxBlhuArqI8Xltu9FtFu3NEqDoA==
X-Gm-Gg: AZFdTZfMGDwScOzy9azoAbPh0o5ZdEmz6lKWt41hxxFE8lhwOzRco4yRydiOm9izlkv
 ucrBtC3HDajhuuwqfg5S1FP+XbOoqGdQIsr99yhsoJLwzVQ6Ch5KzHnWua35yRFBAsVyRDFzaOw
 DwMS/p/hhu2ytNX55tIwvMIr2gypk+Eerw7bfJLWezaswZYdlARIY7ChDiuaPu/kk4moLPjbd3A
 Vc4JgI/6ZX3PQy7pXZ3myLCbDKqztsFyW3zXqM6tmVu3KoyLi8C5g6Z0dB/IgH0Kz0xZN01Va7b
 JVpELR+LNYopIs45+emUSsobBhQ3ne3uwtRlw1TqvpE2FJw1akP+hMJ+yvo0CanawwT5UtAbsrG
 6y7sd/ZVEqAx+WrquhTOy0xwPMCA5S7xJC7tWh8dwSyXy5U+rWwpfzMN7cENl9zGDwNSKKcXhN8
 WEG6ZTDZcJSZn/xDBazRUOyHrL8uPpuhWCcV5aA0+R9VYdGJQsDE22kWkwRsdilXdd+8gZr7ojd
 2Sw
X-Received: by 2002:a05:6402:c881:b0:6bc:2073:15d5 with SMTP id
 4fb4d7f45d1cf-6c92ed30908mr1216722a12.3.1797417134998; Wed, 16 Dec 2026
 02:32:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-i915-edp-ssc-v1-1-24763ef7a783@nadox.se>
 <ayFkUqImPsDgcfkU@intel.com>
 <CAMN5Sjb38h-JtvOT_2j2mwqaXPDoGDNZSx=pUs75y4N0qoY+wQ@mail.gmail.com>
 <ayG9arV1OfGdru4j@intel.com>
In-Reply-To: <ayG9arV1OfGdru4j@intel.com>
From: =?UTF-8?Q?Andr=C3=A9_Jerleke_=2D_NaDox?= <andre@nadox.se>
Date: Wed, 16 Dec 2026 11:31:55 +0100
X-Gm-Features: Aa3M54q4cl7ets85TnNjfIDUmsRqisaQVt_SHwIN1YJER_JxlAbQsDKP5vE2vhA
Message-ID: <CAMN5Sja0OYb6oA1SPcEYUxVFQpZDx1TfgacKE6gn==w20J8aHQ@mail.gmail.com>
Subject: Re: [PATCH] drm/i915: Avoid a modeset at boot if only the SSC of the
 eDP PLL differs
To: ville.syrjala@linux.intel.com
Cc: rodrigo.vivi@intel.com, uma.shankar@intel.com, 
 joonas.lahtinen@linux.intel.com, tursulin@ursulin.net, airlied@gmail.com, 
 simona@ffwll.ch, intel-gfx@lists.freedesktop.org, 
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Wed, 16 Dec 2026 10:42:52 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 12:21:30AM +0200, Ville Syrj=C3=A4l=C3=A4 wrote:
> For eDP is should be based on the combination of VBT block 40
> ssc_bits (we should rename that to ssc_enable) and the DPCD
> caps. The VBT block 2 ssc stuff is apparently only meant for
> external DP, which I think we can ignore for now.

Thanks, and thanks for the crtc_state->ssc patch. On this laptop the
block 40 bit is set for the panel type (panel_type 2, ssc_bits
0x0004), and the panel has DP_MAX_DOWNSPREAD_0_5.

I have a small series on top of your patch for SKL/KBL:

1. rename ssc_bits to ssc_enable and parse it per panel
2. for eDP, set crtc_state->ssc from that bit and the DPCD caps,
put such a port on DPLL1-3 (DPLL0 drives CDCLK and can't do
SSC), set DPLL_CTRL1_SSC, read it back in skl_ddi_get_config(),
and set DP_SPREAD_AMP_0_5 in DP_DOWNSPREAD_CTRL

I tested it on the X1 Carbon Gen 6 (KBL) with 7.3.8. At boot the
readout now matches the computed state (ssc yes, DPLL1, ctrl1 0x13,
same M/N), so the initial commit is a fastset and the panel stays on.
A later full modeset also works: link training passes at the first
try on DPLL1 with SSC.

One question before I send it. The GOP scales M up by about 0.25%
when SSC is on:

GOP: data_m 5734864, link_m 477905
i915: data_m 5720564, link_m 476713 (no SSC, same mode and link)

Plain M * 1.0025, rounded, gives data_m 5734865, one off, so the
initial commit would still be a full modeset. Computing M from a link
clock 0.25% lower doesn't match either (5734902). The only formula I
found that gives exactly the GOP values is M * 4204789 / 2^22 (1.0025
in .22 fixed point, rounded), and that is what I tested. But it's
from one machine only. Do you know how the GOP computes it? Or is
there a better way to handle this than copying the GOP's rounding?

The pixel clock readout also has to undo the 0.25%, otherwise it
comes out at 246114 instead of 245500.


Andr=C3=A9
