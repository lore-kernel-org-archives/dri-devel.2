Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA0B606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 16:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CApLJn8P
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7757F10E25E;
	Sun,  6 Dec 2026 16:12:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 11DCB10E25E
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 16:11:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E2E0760137;
 Sun,  6 Dec 2026 16:11:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88FFE1F0092B;
 Sun,  6 Dec 2026 16:11:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796573514;
 bh=TmpX6iI5y0s59OVs1Eix2sy+K4JH1cxeVNRPCm+4wkQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=CApLJn8Pg+/NvtX7IwEazK3iZEJItqVDNV3tZnWdxPNW05TAgGVAqF42jLIi6ksnr
 MqnLqHIi7+5pz7fJ7nRjvDedN1xe0hn69wv6cDmqAFzC76uJlkKfE6aLMUncfu2agw
 CaBfqsih6/To/0CdGqwfNhTsg4ZYZC0yVC8e/h+4qfTvrGZlVxdJaYKJfDphe2pHj+
 SYDUAB+Au/jbTXUU4AgBZ9LRvzasP8bNIGH3M4iXGcH6UxRPcL7WH2D/NwJ7HQN092
 /SS80J9pFqMrkbYEFys3z726LN0a8nJGw9ygcjDKhD1cEGGRlx/LKQ8NNTyq8YxhLW
 zn3TErB0RynQw==
Message-ID: <sashiko-outbox-252520@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] drm/nouveau: add KUnit tests for gt215_pll_calc()
To: "Munique Feitoza" <muniquefeitoz4@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206160217.108624-3-muniquefeitoz4@gmail.com>
References: <20261206085043.76059-1-muniquefeitoz4@gmail.com>
 <20261206160217.108624-1-muniquefeitoz4@gmail.com>
 <20261206160217.108624-3-muniquefeitoz4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 16:11:54 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/nouveau: nvkm_pll_test_gt215_fractional() never tests fN
  >=3D refclk / 2
- [Low] drm/nouveau: DRM_NOUVEAU_KUNIT_TEST Kconfig help text omits nvkm
  PLL tests
--

commit 12c94bc956f852ba188a8cb030e013721eaa2611
Author: Munique Feitoza <muniquefeitoz4@gmail.com>

drm/nouveau: add KUnit tests for gt215_pll_calc()

This commit exports gt215_pll_calc() for KUnit testing and adds a KUnit
test suite covering integer mode, fractional mode, and post-divider P
clamping.

> diff --git a/drivers/gpu/drm/nouveau/tests/Makefile b/drivers/gpu/drm/nou=
veau/tests/Makefile
> index a22e8e3a0df12..9041a9222a261 100644
> --- a/drivers/gpu/drm/nouveau/tests/Makefile
> +++ b/drivers/gpu/drm/nouveau/tests/Makefile
> @@ -6,3 +6,4 @@ ccflags-y +=3D -I $(src)/../nvkm
>  ccflags-y +=3D -I $(src)/..
> =20
>  obj-$(CONFIG_DRM_NOUVEAU_KUNIT_TEST) +=3D nv50_head_test.o
> +obj-$(CONFIG_DRM_NOUVEAU_KUNIT_TEST) +=3D nvkm_pll_test.o

[Severity: Low]
Should the DRM_NOUVEAU_KUNIT_TEST help text in
drivers/gpu/drm/nouveau/Kconfig also be updated?  It currently states
that the option covers dispnv50 head mode and view calculations, omitting
the nvkm PLL tests added here.

> diff --git a/drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c b/drivers/gpu/=
drm/nouveau/tests/nvkm_pll_test.c
> new file mode 100644
> index 0000000000000..0ada49b819be1
> --- /dev/null
> +++ b/drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c

[ ... ]

> +static void nvkm_pll_test_gt215_fractional(struct kunit *test)
> +{
> +	struct nvbios_pll info =3D make_gf108_vpll();
> +
> +	/* Exact integer multiple (remainder =3D=3D 0) */
> +	check_fractional_freq(test, &info, 106500);
> +	/* Non-zero remainder below refclk / 2 */
> +	check_fractional_freq(test, &info, 100000);
> +	/* Non-zero remainder at/above refclk / 2 */
> +	check_fractional_freq(test, &info, 107000);
> +}

[Severity: Medium]
Does 107000 kHz actually exercise the fN >=3D refclk / 2 branch in
gt215_pll_calc()?

With make_gf108_vpll(), refclk and vco1.max_inputfreq are both 27000, so
gt215_pll_calc() starts at lM =3D (27000 + 27000) / 27000 =3D 2 and returns
on M =3D 2.  For 107000 kHz, *P is 9, giving tmp =3D 107000 * 9 * 2 =3D 192=
6000
and remainder fN =3D 9000, which is still below refclk / 2 (13500).

As a result, all three fractional cases take the fN < info->refclk / 2
branch, leaving the non-decrementing N path untested.  Using a frequency
in [107250, 108000), such as 107500 kHz (remainder 18000), would cover
the fN >=3D refclk / 2 branch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206160217.1086=
24-1-muniquefeitoz4@gmail.com?part=3D2
