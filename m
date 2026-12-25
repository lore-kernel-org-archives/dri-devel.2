Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B2CB606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 10:51:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nqhz374Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B25E210E08E;
	Fri, 25 Dec 2026 10:51:38 +0000 (UTC)
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com
 [74.125.82.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EC7BD10E08E
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 10:51:31 +0000 (UTC)
Received: by mail-dy1-f178.google.com with SMTP id
 5a478bee46e88-38d1f92f073so917810eec.1
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 02:51:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798195891; cv=none;
 d=google.com; s=arc-20260327;
 b=IKgKKGURWpOIVoUHxLUpMi5GCI/WR0PHwk9xZfc1en6oIPAfapHacOthZJZa5GLCJ2
 9faJt9omAPQJSJFpqfGJuRQkkdtShEsjY6InHH2xA8ir5yTjlDiM20GpfXjZ/VnyKi4V
 UPUPknAeJnNZTJ1cmjMMlDE9Tf8vsQBUN5N3ZMBpLwPJJ4lAIyZexQRwjs9PkSKDmdkR
 XA8m21kHv53l4F0joWgMjCZKPX4DEjF56hUr39jjKb5N28JpBLxJbesLmZtudiFGYOtj
 JL92g/y+SXLXFNkdyYu+0VzOKVKoB30pyeICEAScD71IPqBxTflv+Qpu0d9P3PA+rdqO
 9VXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=nq64RbJ/3t1+EkokL37z6Adx4YWqZeVBOe7TSQ+IuHg=;
 fh=GRBBmgiRyGovyKuHpof01njcWSTx/uGisaqvbTZfSco=;
 b=KdVfiGGopzePQs8IeYVVygHj7AIMHIJEtGSfDfJuasTvhIS5p7o4yVi6kde2CjzJs2
 4SVELfQbtMKlZuIRNy6iE+wcZ6m2RyK0pebWYmnruxl7pQ9BHTTDDcGC+HsnXL/JUCR6
 FAQGoakMvRDyL2BQXF7r6KVQUR5hS9cbcZ66Q3i03U5FsZGZqpnHLrXKQ1idUfOuaBKU
 IYbzwJwKZJcCFukmMpv1cjrAv/pbTe8CpcTOWzb/ZvE1et8FuTfuoPDVFl1jZ724rTpn
 SScAEQCPHpNs14ysrOpnpT6xNL03hwgjkv1HdD3aXiKntdCO3w8RwODYRte0RYl/9l3f
 55fw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798195891; x=1798800691; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nq64RbJ/3t1+EkokL37z6Adx4YWqZeVBOe7TSQ+IuHg=;
 b=Nqhz374ZRGLt2Nt8Vy8li2MN2XYnvXr8Ta5PMjGydfh3AY3zQEGjD84P3LHE+8QhAN
 xWcmJQ2YScrzvvaFZtVorLoZC9oGAe2IMj/7LhLREXATrIaZRYnmPYgv6uC6WTuQnPz6
 tepbclEW+mC974YDZY4fFeTBozI6vFCp59cQ/8nNtbMGD1U5r/BDtCHzxuBcehuJmp3d
 N+yCaWTDlfMNjVV2bwL25cGK9lO3XcD/A6wgngYTD67gaFfu9kj68YGur+mpyMIGaXcU
 c38jV4x/Ewcvxqu52DeMMy+CQyIuzuCzZ/QCwkBy1U0Cv9f70vrt3vwc2k5YpiqEfpBP
 JyLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798195891; x=1798800691;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nq64RbJ/3t1+EkokL37z6Adx4YWqZeVBOe7TSQ+IuHg=;
 b=bwlspvVLNG8yzLI9Dm6xkzkWoFDdYV6aPBMlG7Ai98wG6lN7rvJf86tNZeUVSyaALK
 XPIzsiPa8nsTaYgNvc7fdNbnugLxaaFk00T6DsG1iHV0IXGJENg2Z81dzZW1BjsRpz2j
 kZMZKOggqPxs0Ibd+AFlZn1asTHF8aJpNuavuxEvnClBApXKdGTsZ0Kr2WnvfgFKOfpd
 CQxAfBfb2JioEj/pt2I4vALd7LUmnoGvzqVyd8eYaaztDd8YmbtJda3knCJCBe4qWneB
 XeZVM7JTRzfkFUkTNOB5yNqgf4sBrS0NdLZt4dsIxqDNyNc4cQFw9xCASdwaAVbtofnu
 nXKQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHkF/9bFqi2L/aY0NrT+yY946rzyRBVJGbQMsYvxN7JMMNvdhCoD2X5d0WPIxj87ByCRDOMs47vP3s=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHnLmjVSdAWenwdVqNSMe+iIJDY+XdCb3LtIc9EPKNGop6lCRyl
 bMLF37M7AJZff2kodWVE0TJt8bCGSNWj9Qa3ZW8YJ/PEPFhEDjJSBV3DkvDi/MmuC+fCaxT3pGG
 SEZSv2EbbjehM0R1HrXShJkSzy3DY/2k=
X-Gm-Gg: AZFdTZdHeyg4ZoadzEiDrPm63fJ2G5IekmpD+Pkgj3+DZYKWHpz0hXLv55I/W8ciZod
 67+jsxyKPnibhNhPbxCT4wFC7yscqFHLJA/gGH3V4fOuw6zXCmtj8zdWU8XEcNUv8KV3navIAnq
 13k+OUPFw22n+/BXadVBH3xSpWK5RWeeTurIJ8OBcI8DUUBMxWdIdp9EKrAbZUS2/Dxb2JgxmC8
 cAwYL4rrxbn4rLepYI4PCzB6Kdoj0iV0xpzFI3Yr8cRNMdBauyAe3PKV5nHPykDQbY+lFQSfEdz
 fvHRhvIc5jNkqkqd2nZZIKN1kq1ggS5L5/wOKzKnDfBPccEWoF/8+rufnGSohNCEUFjk1R3Z0dm
 xX5Th+8blLewSE+44omxMr/lAUnS0fRTlppbB3IkVOAEO4GXVbp8/3NEHTNHqhcsGxUsGqECqao
 7afAZ4hWxsTSLiB86qns8hXLgkIWwSIehiLKbII41d9v4IefM5hWYaaFTf0t/fC5PiXUZuLXMr
X-Received: by 2002:a05:7300:7b8a:b0:386:9e9c:867 with SMTP id
 5a478bee46e88-38b2795e64dmr18774536eec.10.1798195890986; Fri, 25 Dec 2026
 02:51:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261225-tegra-dsi-dphy-ps-v2-1-548eba43e97f@gmail.com>
In-Reply-To: <20261225-tegra-dsi-dphy-ps-v2-1-548eba43e97f@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Fri, 25 Dec 2026 12:51:19 +0200
X-Gm-Features: Aa3M54pPqxG-TqvS5E2iK_75UCoAzUEXof9ATJLt7srigiiIPl9nUhxE_7A2IsA
Message-ID: <CAPVz0n1u2vWv-KOqYGUni2StSc2DT9e+cv4JQ_UYJ9qYSa0dCw@mail.gmail.com>
Subject: Re: [PATCH v2] drm/tegra: dsi: Compute D-PHY timings in picoseconds
 and fix T_CLK-PRE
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

=D0=BF=D1=82, 25 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 08:3=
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
> Convert state->period (using DIV64_U64_ROUND_CLOSEST(PICO, plld)) and
> the Tegra-private mipi-phy timing table/validator to picoseconds, and
> express clkpre as 8 * period.
>
> This is a complementary fix for the LG LH500WX1-SD03 panel driver series
> (v3), whose 60 Hz mode (66347 kHz, plld =3D 399 MHz) triggers the bug.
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
> Changes in v2:
> - Drop accidental revert of commit c5c0e4821938 ("drm/tegra: Convert to
>   atomic_create_state") in dsi.c.
> - Use DIV64_U64_ROUND_CLOSEST(PICO, plld) with <linux/units.h> and
>   <linux/math64.h> to avoid truncating 64-bit plld on arm64.
> - Link to v1: https://patch.msgid.link/20261222-tegra-dsi-dphy-ps-v1-1-8b=
21cb036ae1@gmail.com
> ---
>  drivers/gpu/drm/tegra/dsi.c      |  4 ++-
>  drivers/gpu/drm/tegra/mipi-phy.c | 72 ++++++++++++++++++++--------------=
------
>  drivers/gpu/drm/tegra/mipi-phy.h |  2 +-
>  3 files changed, 40 insertions(+), 38 deletions(-)
>

LGTM

Reviewed-by: Svyatoslav Ryhel <clamor95@gmail.com>
