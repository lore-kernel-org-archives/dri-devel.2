Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4214606A321
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 16:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FC2lglbc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F16A910EE3C;
	Sun,  6 Dec 2026 16:42:32 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ABE8B10EE42
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 16:42:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8DFBB4494D;
 Sun,  6 Dec 2026 16:42:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62D401F0093B;
 Sun,  6 Dec 2026 16:42:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796575346;
 bh=X21QAnS/BWeRCytMtsWbUgHgZOp545MlfCSR2cfh934=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FC2lglbcnSRwse+DOcyqCJ/Mdol96W546ERRhX9BQ2eqW2AAdCgXw/qy5LXXDSZbw
 D7MAR9mx9s+7XcAvFevCnExbWajwaNXDbtfNHx3sPO8RKVGLMgPOpKC/oVF7y65ztF
 9BS1zTC7HjqeJtMyrcDp0GGgoBG6ILCEXm2SQPSzKmHWq2YCLtjXqMS+yp7LK+syI+
 hQffR2nLNOCQaGk1ujjqoXtpj6WtNyP+/arwasCujE554g2ApJ7atl+U2p66FTMq/L
 vxmaxFkMnt1jL6YY0ih/2YAu6MHXdk1UQpX3AZp49DlZXhSXudRRHid2iMbG0PGOsp
 JOURZH/JO0i+A==
Message-ID: <sashiko-outbox-252552@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] drm/nouveau: add KUnit tests for dispnv50 head
 helpers
To: "Munique Feitoza" <muniquefeitoz4@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261206162110.136454-2-muniquefeitoz4@gmail.com>
References: <20261206160217.108624-1-muniquefeitoz4@gmail.com>
 <20261206162110.136454-1-muniquefeitoz4@gmail.com>
 <20261206162110.136454-2-muniquefeitoz4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 16:42:26 +0000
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

commit fe4bfb095e453ec0d0f5307d42dcaec29730fce0
Author: Munique Feitoza <muniquefeitoz4@gmail.com>

drm/nouveau: add KUnit tests for dispnv50 head helpers

This commit adds CONFIG_DRM_NOUVEAU_KUNIT_TEST, exports
nv50_head_atomic_check_mode() and nv50_head_atomic_check_view() for KUnit,
and introduces a KUnit test suite for dispnv50 head mode and view
calculations.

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
Should this build a nouveau-prefixed KUnit module instead of a standalone
nv50_head_test.ko, and use underscores in the suite name?

Because CONFIG_DRM_NOUVEAU_KUNIT_TEST is tristate, adding nv50_head_test.o
directly installs an unprefixed nv50_head_test.ko in the global module
namespace, making discovery and collision avoidance harder as more Nouveau
suites are added.

Documentation/dev-tools/kunit/style.rst recommends separating subsystem and
suite components with underscores (for example nouveau_nv50_head instead of
nouveau-nv50-head) and naming the module after the suite with a _kunit
suffix.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206162110.1364=
54-1-muniquefeitoz4@gmail.com?part=3D1
