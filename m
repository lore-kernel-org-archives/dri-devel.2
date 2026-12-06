Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA84606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 16:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+DJ54OA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0DC0010E3DB;
	Sun,  6 Dec 2026 16:53:10 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C3EBF10E3DB
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 16:53:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DF8AC61191;
 Sun,  6 Dec 2026 16:53:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 867A51F0093B;
 Sun,  6 Dec 2026 16:53:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796575982;
 bh=UxBNN7uduaiINPwQc9OUVUVQ64yAgx7ocVBNTY88X7g=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Z+DJ54OAWLYugZuwoW1G629pGUr4368g94FbZsZP/B09OzWHDbz1YTJcjHX7JBfQf
 aoA4P/cKF97sPgdaVKrgn1XUDx1tTjLy87ScsjCIYt/KMDLzcspzfqpK1HB/jQPUML
 jxbIKRFfB/ctILohH+MV8ae1u+IGHucIBAD1xMrsEO2XyVRW85l5dsaQ9SGPamMtCC
 gvO2qQmEaPXKJNpautYzNl+ZRGw/ZtThX3SLw8DR6gPkdc0iNxcBCR11HSNNuKbZsr
 P0Ehpyh7qpcEx7UId/IG6xrW6xUWFD8W2byHk5jPGK8J49KVJHPLbce5dTN+Ps9RVY
 wGtu1g6kzmd+g==
Message-ID: <sashiko-outbox-252568@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] drm/nouveau: add KUnit tests for gt215_pll_calc()
To: "Munique Feitoza" <muniquefeitoz4@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206164205.172896-3-muniquefeitoz4@gmail.com>
References: <20261206162110.136454-1-muniquefeitoz4@gmail.com>
 <20261206164205.172896-1-muniquefeitoz4@gmail.com>
 <20261206164205.172896-3-muniquefeitoz4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 16:53:02 +0000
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
- [Low] drm/nouveau: unmentioned rename of nv50_head_test module in
  Makefile
--

commit 5335881885fc00612c6b27e183ae36834e6db13c
Author: Munique Feitoza <muniquefeitoz4@gmail.com>

drm/nouveau: add KUnit tests for gt215_pll_calc()

This commit exports gt215_pll_calc() for KUnit testing and adds a KUnit
test suite covering its integer mode, fractional mode, and post-divider
clamping.

[ ... ]

> diff --git a/drivers/gpu/drm/nouveau/tests/Makefile b/drivers/gpu/drm/nou=
veau/tests/Makefile
> index a22e8e3a0df12..a6ebf7712791b 100644
> --- a/drivers/gpu/drm/nouveau/tests/Makefile
> +++ b/drivers/gpu/drm/nouveau/tests/Makefile
> @@ -5,4 +5,8 @@ ccflags-y +=3D -I $(src)/../include/nvkm
>  ccflags-y +=3D -I $(src)/../nvkm
>  ccflags-y +=3D -I $(src)/..
> =20
> -obj-$(CONFIG_DRM_NOUVEAU_KUNIT_TEST) +=3D nv50_head_test.o
> +nouveau_nv50_head_kunit-y :=3D nv50_head_test.o
> +nouveau_nvkm_pll_kunit-y :=3D nvkm_pll_test.o
> +
> +obj-$(CONFIG_DRM_NOUVEAU_KUNIT_TEST) +=3D nouveau_nv50_head_kunit.o
> +obj-$(CONFIG_DRM_NOUVEAU_KUNIT_TEST) +=3D nouveau_nvkm_pll_kunit.o

[Severity: Low]
This renames the dispnv50 head KUnit module introduced in commit
"drm/nouveau: add KUnit tests for dispnv50 head helpers" from
nv50_head_test to nouveau_nv50_head_kunit without mentioning it in the
commit message.  Since the module name is user-visible for modprobe and
KUnit filtering, should this rename either be folded into the earlier
commit or described in this changelog?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206164205.1728=
96-1-muniquefeitoz4@gmail.com?part=3D2
