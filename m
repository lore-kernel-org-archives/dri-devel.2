Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C477606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:30:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ngDkSNLp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C6621121FF;
	Wed,  9 Dec 2026 11:30:37 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C7E0011221C;
 Wed,  9 Dec 2026 11:30:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9293343D5F;
 Wed,  9 Dec 2026 11:30:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DABB1F0092B;
 Wed,  9 Dec 2026 11:30:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796815831;
 bh=h5vH6zrKCVwI/Po+12WSxtqirE1Kw2U6f+4qzXgY2GA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ngDkSNLpMoWTSp+CBPHNhUMO3xGF3/kJNn8R1o2pwYDNl4rV7G4W6FDXfX1xvJT1u
 ZfJx4DeTN8NUvhCwyBBqO8oawH/v32FHlnp0mAHji0aIXMSCVPUPxgA5k5UkpbAO0a
 TRyMNHzS23rqBA+/k9hnpf14KgPsIclSVfbk+ZNaGHfGme3MPQoh+wMXLKviej7lJU
 UVi+f4AcY9fV1MeHFlp5AiMyD3GHzLlHF4PwYF8z+v/qHo7BTN0oc3kaO6eT9ku6mb
 /rGf9hbUtrhYO2mbw+54HrDq+uoS6vVoU/DvqH7inqTgGLPx4qiafO8klTfxYZxoVN
 G/FkI0EszI7Cw==
Message-ID: <sashiko-outbox-258587@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/9] drm/i915/de: Nuke driver_is_i915()
To: "Jani Nikula" <jani.nikula@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <bbdee1e301afa1ce2a125511fe2238f935397606.1796814624.git.jani.nikula@intel.com>
References: <cover.1796814624.git.jani.nikula@intel.com>
 <bbdee1e301afa1ce2a125511fe2238f935397606.1796814624.git.jani.nikula@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 11:30:30 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe: missing unclaimed MMIO suspend/resume hooks in
  xe_display_pm_*()
--

commit 02b7139d4d7eee3873abe4b20a5ab26a3a475ec0
Author: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>

drm/i915/de: Nuke driver_is_i915()

This commit removes driver_is_i915() and unifies the display MMIO
function table selection in intel_de_init() for i915 and xe.

> diff --git a/drivers/gpu/drm/i915/display/intel_de.c b/drivers/gpu/drm/i9=
15/display/intel_de.c
> index 9fec9229c9aea..b05535178690b 100644
> --- a/drivers/gpu/drm/i915/display/intel_de.c
> +++ b/drivers/gpu/drm/i915/display/intel_de.c
> @@ -594,46 +594,27 @@ static const struct intel_mmio_funcs ptl_mmio_funcs=
 =3D {

[ ... ]

> +	if (DISPLAY_VER(display) >=3D 30)
> +		display->mmio.funcs =3D &ptl_mmio_funcs;
> +	else if (DISPLAY_VER(display) >=3D 20)
> +		display->mmio.funcs =3D &lnl_mmio_funcs;
> +	else if (DISPLAY_VER(display) >=3D 12)
> +		display->mmio.funcs =3D &tgl_mmio_funcs;

[Severity: Medium]
Now that xe enables FPGA_DBG unclaimed MMIO detection on display versions
12 through 14 via tgl_mmio_funcs, should xe also wire up
intel_display_driver_mmio_resume_early() and
intel_display_driver_mmio_suspend_late()?

Unlike i915_drm_resume_early() and i915_pm_runtime_resume(),
xe_display_pm_resume_early() and xe_display_pm_runtime_resume_early()
never call intel_display_driver_mmio_resume_early().  Any
FPGA_DBG_RM_NOCLAIM bit latched by BIOS during suspend stays set.

On the next modeset, intel_de_arm_unclaimed_mmio_detection() consumes
that stale bit, disables display->mmio.unclaimed_mmio_check, and arms
display->mmio.mmio_debug_oneshot, adding two extra FPGA_DBG reads to
every display register access until another unclaimed access clears it.

xe_display_pm_runtime_suspend_late() also omits
intel_display_driver_mmio_suspend_late(), leaving unclaimed accesses
before runtime suspend unchecked on xe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796814624.gi=
t.jani.nikula@intel.com?part=3D2
