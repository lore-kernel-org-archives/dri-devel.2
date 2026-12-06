Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B2C606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 16:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mWE9FkMT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 161E310ED82;
	Sun,  6 Dec 2026 16:21:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F2FFD10EE29
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 16:21:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id ECBB960ED0;
 Sun,  6 Dec 2026 16:21:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95F101F0092B;
 Sun,  6 Dec 2026 16:21:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796574091;
 bh=e/9BoRl9bBALkpFPmp4EXraybDmuHzmD9eaevKvjx90=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mWE9FkMTjdA0GiERtAmdq8p4BP/MVSzjsT9iRQyB1j4hyF5Ac9TIb8CmDgY0Ruxy7
 X9ex7KcEbka72DX/WMYX73+KaD3nLAkz49WbSdRacvvdvR4y4JNqzh6ERGL9oyXhRp
 LkFGNiRKotzjU2+nv8gbdnrDyEXpi8lwkB56SdpjShwMIm4+YKg45eKjjpe4/WBCds
 5mERn3eYNilsUAvcRZUbvnSAsVQcINv+AWKfzWtavSJ6NsqrnApTwTbfVTO3dIDdGK
 18aZw8Wd5EPDEW9/f3aoZUncTRSy9t0xfmPb+CLPDYa8TpBTSI7g7KIeyjYtEfLUdm
 OH7hcSWyCUgZw==
Message-ID: <sashiko-outbox-252526@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] drm/nouveau: add KUnit tests for dispnv50 head
 helpers
To: "Munique Feitoza" <muniquefeitoz4@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206160217.108624-2-muniquefeitoz4@gmail.com>
References: <20261206085043.76059-1-muniquefeitoz4@gmail.com>
 <20261206160217.108624-1-muniquefeitoz4@gmail.com>
 <20261206160217.108624-2-muniquefeitoz4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 16:21:31 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/nouveau: unprefixed KUnit module name and hyphenated suite
  name
--

commit 45ce0568e37e27c9711bfd21fa5770bd4cb7faf2
Author: Munique Feitoza <muniquefeitoz4@gmail.com>

drm/nouveau: add KUnit tests for dispnv50 head helpers

This commit adds CONFIG_DRM_NOUVEAU_KUNIT_TEST and a KUnit test suite for
nv50_head_atomic_check_mode() and nv50_head_atomic_check_view().

> diff --git a/drivers/gpu/drm/nouveau/tests/Makefile b/drivers/gpu/drm/nou=
veau/tests/Makefile
> new file mode 100644
> index 0000000000000..a22e8e3a0df12
> --- /dev/null
> +++ b/drivers/gpu/drm/nouveau/tests/Makefile
> @@ -0,0 +1,8 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +
> +ccflags-y +=3D -I $(src)/../include
> +ccflags-y +=3D -I $(src)/../include/nvkm
> +ccflags-y +=3D -I $(src)/../nvkm
> +ccflags-y +=3D -I $(src)/..
> +
> +obj-$(CONFIG_DRM_NOUVEAU_KUNIT_TEST) +=3D nv50_head_test.o
> diff --git a/drivers/gpu/drm/nouveau/tests/nv50_head_test.c b/drivers/gpu=
/drm/nouveau/tests/nv50_head_test.c
> new file mode 100644
> index 0000000000000..a54a2cebfed3a
> --- /dev/null
> +++ b/drivers/gpu/drm/nouveau/tests/nv50_head_test.c

[ ... ]

> +static struct kunit_suite nv50_head_test_suite =3D {
> +	.name =3D "nouveau-nv50-head",
> +	.test_cases =3D nv50_head_test_cases,
> +};

[Severity: Low]
Should this test module carry a nouveau prefix (and follow the _kunit
naming convention), or be built as part of a composite Nouveau test
module?

Because CONFIG_DRM_NOUVEAU_KUNIT_TEST is tristate, building
nv50_head_test.o directly installs an unprefixed nv50_head_test.ko into
the global kernel module namespace, which diverges from other DRM KUnit
modules and Documentation/dev-tools/kunit/style.rst.

Also, nv50_head_test_suite.name uses hyphens ("nouveau-nv50-head")
instead of underscores ("nouveau_nv50_head") as recommended by
Documentation/dev-tools/kunit/style.rst.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206160217.1086=
24-1-muniquefeitoz4@gmail.com?part=3D1
