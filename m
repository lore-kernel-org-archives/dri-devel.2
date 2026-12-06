Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD436606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 09:10:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFe+ptwZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E4B7E10E0C4;
	Sun,  6 Dec 2026 09:10:26 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 576B510E0C4
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 09:10:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 28C9F600FB;
 Sun,  6 Dec 2026 09:10:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C32951F0093B;
 Sun,  6 Dec 2026 09:10:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796548218;
 bh=yWBk7CAe8JMgVKthUUOTKnEhvoDlpeBsZgZ0fcQ3y94=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=WFe+ptwZwFPs5cK28cCLP9io/yyYqEeNXJ0B2LcoXJUC9N76BhY2pH2aOdwsRsfiC
 9MeKqf/IPIWzA+ImPXuJnB21DKptVcDIDd2jpaOJBPG3bKXTx4Ltz05UFGsps4q+TU
 UIhKAI+KLFe6mj3Zs+YiQF5xMX4gyn2LGToa5srN83y/Z6aD1dZcDdA71wa8PoE8Nd
 RNmvL22xOvmeThQzKetGArbSKlviyHCaEkxK6wEUDiJb6Ed6U0XMN/s2Dth0z/8QLL
 F8+dbjm4Flb9R17Z8ws58yIsd7s5BgNufs7LY1hwbk8g1UI3jDUfB6NsEL3J6UR+JM
 SnlWdH0S9HeLA==
Message-ID: <sashiko-outbox-252304@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] drm/nouveau: add KUnit tests for gt215_pll_calc()
To: "Munique Feitoza" <muniquefeitoz4@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206085043.76059-3-muniquefeitoz4@gmail.com>
References: <20261206085043.76059-1-muniquefeitoz4@gmail.com>
 <20261206085043.76059-3-muniquefeitoz4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 09:10:18 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/nouveau: nvkm_pll_test_gt215_fractional() never verifies
  fN
- [Low] drm/nouveau: non-fatal KUNIT_EXPECT before division by M and P
- [Low] drm/nouveau: duplicate module metadata in nouveau-kunit-tests
  module
- [Low] drm/nouveau: KUnit tests pass NULL subdev to gt215_pll_calc()
--

commit ef7fe6ed9c23f3dc9ed1423159b010f102d83222
Author: Munique Feitoza <muniquefeitoz4@gmail.com>

drm/nouveau: add KUnit tests for gt215_pll_calc()

This commit exports gt215_pll_calc() for KUnit testing and adds a KUnit test
suite covering integer mode, fractional mode, and post-divider P clamping.

> diff --git a/drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c b/drivers/gpu/=
drm/nouveau/tests/nvkm_pll_test.c
> new file mode 100644
> index 0000000000000..72ea1831deef6
> --- /dev/null
> +++ b/drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c

[ ... ]

> +static void nvkm_pll_test_gt215_integer(struct kunit *test)
> +{
> +	struct nvbios_pll info =3D make_gf108_vpll();
> +	int N =3D 0, M =3D 0, P =3D 0;
> +	int ret;
> +
> +	ret =3D gt215_pll_calc(NULL, &info, 148500, &N, NULL, &M, &P);

[Severity: Low]
Can passing NULL for subdev cause a NULL pointer dereference in
gt215_pll_calc()?

On its -EINVAL path, gt215_pll_calc() calls nvkm_error(subdev, ...), which
expands through nvkm_printk_ok() and dereferences subdev->debug whenever
CONFIG_NOUVEAU_DEBUG >=3D NV_DBG_ERROR (the default is 5).  Because all four
calls in this file pass NULL, a regression that makes gt215_pll_calc() fail
will oops instead of reporting a KUnit failure.  Passing a zero-initialized
struct nvkm_subdev avoids this since subdev.debug is 0.

> +
> +	KUNIT_EXPECT_GT(test, ret, 0);
> +	KUNIT_EXPECT_GE(test, P, (int)info.min_p);
> +	KUNIT_EXPECT_LE(test, P, (int)info.max_p);
> +	KUNIT_EXPECT_GE(test, M, (int)info.vco1.min_m);
> +	KUNIT_EXPECT_LE(test, M, (int)info.vco1.max_m);
> +	KUNIT_EXPECT_GE(test, N, (int)info.vco1.min_n);
> +	KUNIT_EXPECT_LE(test, N, (int)info.vco1.max_n);
> +	KUNIT_EXPECT_EQ(test, ret, (int)(info.refclk * N / M / P));

[Severity: Low]
Can this divide by zero if gt215_pll_calc() fails or returns zero divisors?

M and P start at 0, and KUNIT_EXPECT_* records a failure without aborting
the test case.  If gt215_pll_calc() returns an error and leaves M at 0, the
final KUNIT_EXPECT_EQ() triggers a kernel divide-by-zero exception instead
of a clean test failure.  Using KUNIT_ASSERT_* for ret > 0, P, and M avoids
that.

[ ... ]

> +static void nvkm_pll_test_gt215_fractional(struct kunit *test)
> +{
> +	struct nvbios_pll info =3D make_gf108_vpll();
> +	int N =3D 0, fN =3D 0, M =3D 0, P =3D 0;
> +	int ret;
> +
> +	ret =3D gt215_pll_calc(NULL, &info, 106500, &N, &fN, &M, &P);
> +
> +	KUNIT_EXPECT_EQ(test, ret, 106500);
> +	KUNIT_EXPECT_GE(test, P, (int)info.min_p);
> +	KUNIT_EXPECT_LE(test, P, (int)info.max_p);
> +	KUNIT_EXPECT_GE(test, M, (int)info.vco1.min_m);
> +	KUNIT_EXPECT_LE(test, M, (int)info.vco1.max_m);
> +	KUNIT_EXPECT_GE(test, N, (int)info.vco1.min_n);
> +	KUNIT_EXPECT_LE(test, N, (int)info.vco1.max_n);
> +}

[Severity: Medium]
Does this test verify fN or the fractional frequency calculation at all?

In fractional mode, gt215_pll_calc() returns the input freq verbatim without
recomputing the output clock, and fN is never checked here.  Any bug in the
*pfN formula, 4096 bias, or N adjustment will still pass ret =3D=3D 106500.

In addition, 106500 kHz with make_gf108_vpll() gives P =3D 9, M =3D 2, and
106500 * 9 * 2 =3D 71 * 27000, so the remainder is zero and the test never
exercises a non-zero fractional part or the fN >=3D refclk / 2 branch.
Testing frequencies with non-zero remainders on both sides of refclk / 2
and verifying the reconstructed clock with the gk104_calc_pll_output()
formula would actually cover fractional mode.

[ ... ]

> +MODULE_DESCRIPTION("KUnit tests for Nouveau nvkm PLL helpers");
> +MODULE_LICENSE("GPL");

[Severity: Low]
Do these MODULE_* declarations (and MODULE_IMPORT_NS() at the top of this
file) duplicate the module metadata already in nv50_head_test.c?

drivers/gpu/drm/nouveau/tests/Makefile links both nv50_head_test.o and
nvkm_pll_test.o into a single nouveau-kunit-tests.o module.  Because
copy_modinfo_import_ns() copies every import_ns entry without deduplication,
this emits duplicate license and import_ns entries (including duplicate
lines in /sys/module/nouveau_kunit_tests/import_ns) along with two
conflicting descriptions in modinfo.  Keeping one module-wide set of
MODULE_* tags in a single translation unit, or building each test file as
its own module, would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206085043.7605=
9-1-muniquefeitoz4@gmail.com?part=3D2
