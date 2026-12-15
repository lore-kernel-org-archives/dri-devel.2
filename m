Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F9BA606A327
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Di/2OemS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F42511221C;
	Tue, 15 Dec 2026 19:23:09 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 16A5810EC8C;
 Tue, 15 Dec 2026 19:23:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 75DED41899;
 Tue, 15 Dec 2026 19:23:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0025A1F00936;
 Tue, 15 Dec 2026 19:23:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797362582;
 bh=WDuOPG/AOGZozZU66/phrUA45KZLlPHojs4dO/Ttbhg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Di/2OemSJ44QUvEB0/p209jE0Inn5yz6SAFjtrTwoJprDoCOXRCeysGphzfSjTK93
 Zeq+hzC5MvDPTKfHHgm6tVaLXDxuV0lg6cEVMWNhffX0T3seTZ/Lx11d19rSvLW+I6
 BptxRE4rKlpjPr8k1OuoBvg8bByLTelSSAvZo6st6TJyKE0jxCAJeBHgZFaLe3uC2P
 Jmov+tGF6jLOwjRBqcQT2gYvZqzmjLZ91vNQzjcDB0jAPrjiMPCUGDAtDGTdM59hRh
 bDdxHAeeyvLf6g9ZnDYHc6aVu+9XyacDp8tfnVsNo3NRul2Mgry83OrpF4/Qd5L4eX
 0EuSiB04ynlwg==
Message-ID: <sashiko-outbox-271325@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] drm/i915: remove local Makefile header test
To: "Jani Nikula" <jani.nikula@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Cc: ryszard.knop@intel.com, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, linux-kbuild@vger.kernel.org
In-Reply-To: <0903e1b366f154d2c96bc1c4d1a7d44d3e0435cd.1797275828.git.jani.nikula@intel.com>
References: <cover.1797275828.git.jani.nikula@intel.com>
 <0903e1b366f154d2c96bc1c4d1a7d44d3e0435cd.1797275828.git.jani.nikula@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 19:23:01 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915: headercheck drops kernel-doc -Werror under
  CONFIG_DRM_I915_WERROR
--

commit 692567a1590e8d0a82746e819194cb59aa7150b1
Author: Jani Nikula <jani.nikula@intel.com>

drm/i915: remove local Makefile header test

This commit removes the local Makefile header test rule and its .gitignore
entry from i915 in favor of the generic kbuild headercheck target.

> diff --git a/drivers/gpu/drm/i915/Makefile b/drivers/gpu/drm/i915/Makefile
> index ba7eecfffdca1..5e84c27c711b9 100644
> --- a/drivers/gpu/drm/i915/Makefile
> +++ b/drivers/gpu/drm/i915/Makefile
> @@ -444,20 +444,3 @@ obj-$(CONFIG_DRM_I915_GVT_KVMGT) +=3D gvt/
>  ifdef CONFIG_DRM_I915_WERROR
>      cmd_checkdoc =3D PYTHONDONTWRITEBYTECODE=3D1 $(PYTHON3) $(KERNELDOC)=
 -none -Werror $<
>  endif
> -
> -# header test
> -
> -# exclude some broken headers from the test coverage
> -no-header-test :=3D \
> -	display/intel_vbt_defs.h
> -
> -always-$(CONFIG_DRM_I915_WERROR) +=3D \
> -	$(patsubst %.h,%.hdrtest, $(filter-out $(no-header-test), \
> -		$(shell cd $(src) && find * -name '*.h')))
> -
> -quiet_cmd_hdrtest =3D HDRTEST $(patsubst %.hdrtest,%.h,$@)
> -      cmd_hdrtest =3D $(CC) $(filter-out $(CFLAGS_GCOV), $(c_flags)) -S =
-o /dev/null -x c /dev/null -include $<; \
> -		$(KERNELDOC) -none -Werror $<; touch $@
> -
> -$(obj)/%.hdrtest: $(src)/%.h FORCE
> -	$(call if_changed_dep,hdrtest)

[Severity: Low]
Does removing cmd_hdrtest drop kernel-doc -Werror enforcement on i915 heade=
rs
under CONFIG_DRM_I915_WERROR=3Dy?

In scripts/Makefile.build, cmd_header_check only passes -Werror to kernel-d=
oc
when W=3De, CONFIG_WERROR=3Dy, or KDOCFLAGS sets it, ignoring cmd_checkdoc.
Since DRM_I915_WERROR depends on !COMPILE_TEST while WERROR defaults to
COMPILE_TEST, CONFIG_WERROR=3Dn is the default with CONFIG_DRM_I915_WERROR=
=3Dy.

Without -Werror, kernel-doc exits 0 on markup warnings, so the command in t=
he
commit message succeeds, creates the .header-check stamp, and skips those
headers on later runs.  Adding -Werror to KDOCFLAGS under
CONFIG_DRM_I915_WERROR would preserve the old behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797275828.gi=
t.jani.nikula@intel.com?part=3D1
