Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5233D606A335
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dqUfCmrN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B7721112203;
	Wed,  9 Dec 2026 11:29:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 756CC1121F9;
 Wed,  9 Dec 2026 11:29:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5EA1342A3A;
 Wed,  9 Dec 2026 11:29:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A7FF1F0092B;
 Wed,  9 Dec 2026 11:29:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796815744;
 bh=PL73VGt1i2rFXegD9br4eKOQa4+8L84lUfxzdc2Rbyk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dqUfCmrNDnn6Ewviz4i70N0ReLZJKqn02S+pql0qBblCmhlhLc2BRK4rW3DVv95ND
 EReThD0gA9XkSg8P28oadNk4IhHdo3kcM/lD9rJpz9WhmeBEZF3pHT4OEfiJ79dpz/
 ifELpUVKJ44qVPNx27s025bZ/PwGRJZIvO2OM3f58MwV1SShkZe+tUPFiMgPMd6TDu
 1lCIG9tEECwZifh/3kicjeRJ+obI84OGiF6fHo4ivDyz3UOMjNguPOWPjdc9Cy3JCS
 O7dhTFtGBlYS4M73853PSgkxkGNYIA/85JD1NDwgxXDWHCN5nMe279oJxguo1D9ZbQ
 YxFjhg9ddy0GQ==
Message-ID: <sashiko-outbox-258585@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/9] drm/xe/display: remove xe display kunit tests
To: "Jani Nikula" <jani.nikula@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <6b4b8d386338c07d0dc0ae46b32c1efdc7dcd80a.1796814624.git.jani.nikula@intel.com>
References: <cover.1796814624.git.jani.nikula@intel.com>
 <6b4b8d386338c07d0dc0ae46b32c1efdc7dcd80a.1796814624.git.jani.nikula@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 11:29:03 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/xe: orphaned .kunitconfig-display and .gitignore entry left
  behind
--

commit 20ca0d0852b26ee6099e38bc93aa57f74ac16e89
Author: Jani Nikula <jani.nikula@intel.com>

drm/xe/display: remove xe display kunit tests

This commit removes the xe display KUnit test build rules and the xe-side
display test ops exports in preparation for a dedicated display module.

[ ... ]

> diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
> index 3bfffdf5cbf62..1350e28ff05bf 100644
> --- a/drivers/gpu/drm/xe/Makefile
> +++ b/drivers/gpu/drm/xe/Makefile
> @@ -383,9 +383,6 @@ xe-$(CONFIG_DRM_XE_DP_TUNNEL) +=3D \
> =20
>  obj-$(CONFIG_DRM_XE) +=3D xe.o
>  obj-$(CONFIG_DRM_XE_KUNIT_TEST) +=3D tests/
> -ifeq ($(CONFIG_DRM_XE_DISPLAY),y)
> -	obj-$(CONFIG_DRM_XE_KUNIT_TEST) +=3D display/tests/
> -endif
> =20
>  # header test
>  hdrtest_find_args :=3D -not -path xe_rtp_helpers.h

[Severity: Low]
Should this also remove drivers/gpu/drm/xe/.kunitconfig-display and its
!.kunitconfig-display entry in drivers/gpu/drm/xe/.gitignore?

Commit 82ae0ce1ffd0 ("drm/xe/kunit: Add display test config") added that
config solely for the xe display KUnit tests.  With display/tests/
removed, no xe KUnit tests use CONFIG_DRM_XE_DISPLAY, leaving a dead
test config that builds no display tests.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796814624.gi=
t.jani.nikula@intel.com?part=3D5
