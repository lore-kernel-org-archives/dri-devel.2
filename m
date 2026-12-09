Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC496606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:35:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W/1b7jwm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E0EF9112234;
	Wed,  9 Dec 2026 11:35:53 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1562411222E;
 Wed,  9 Dec 2026 11:35:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 651F161F01;
 Wed,  9 Dec 2026 11:35:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDCEC1F0092B;
 Wed,  9 Dec 2026 11:35:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796816142;
 bh=xzFDuhNzvvBkjUu8qD7OrjxxhUnFKeRj+MdAVgqO2Z0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=W/1b7jwmDdGbn2qEghZBtg8t7VHQ6lSPvoAqtYXK8sOX2JPPJT7pYBUx0r6WM6RfO
 YCHqBbOhRs3xlmH7bJOd5Mo8AJxWi4wf59MiIcPrgfkdAI3phxfIuUl0PthyqMOBjG
 E6I/43MosUlMxQ2qvHlCc/LM6q3cWvC5Q4XpsvmjS2UIF7sdLJqitIkRzJuNxFAxzw
 dSAfaB1CtswVVEuWACmoDNOeW3OC9S/eThRvRoXDCOetiPymaO/Mh+4+6CdgOiAshV
 UFUuCtZu7LX+WYiwbwxqnr86OnMQ1FQMh9OpZzjebwOMkbf7EGLnxn6mY2NXFP1Qct
 wQrpViw7VsqXg==
Message-ID: <sashiko-outbox-258596@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/9] drm/xe: Enable unclaimed register detection on xe
 for pre-LNL
To: "Jani Nikula" <jani.nikula@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <bb0cd8cbebfeecd6cc3f6db132e14925b4aa917b.1796814624.git.jani.nikula@intel.com>
References: <cover.1796814624.git.jani.nikula@intel.com>
 <bb0cd8cbebfeecd6cc3f6db132e14925b4aa917b.1796814624.git.jani.nikula@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 11:35:41 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/xe: intel_de_init() enables unclaimed MMIO detection on
  Battlemage (14.01)
- [Medium] drm/xe: missing display MMIO suspend/resume hooks with
  unclaimed MMIO enabled
- [Low] drm/i915/de: intel_de_arm_unclaimed_mmio_detection() hardcodes
  i915.mmio_debug
--

commit 526cd80a2a05d299a6a2ef69ab1b5ba81358c5ca
Author: Ville Syrj=C3=A4l=C3=A4 <ville.syrjala@linux.intel.com>

drm/xe: Enable unclaimed register detection on xe for pre-LNL

This commit switches xe from i9xx_mmio_funcs to tgl_mmio_funcs in
intel_de_init() for platforms with display version below 20, enabling
unclaimed MMIO register detection on pre-LNL hardware.

> diff --git a/drivers/gpu/drm/i915/display/intel_de.c b/drivers/gpu/drm/i9=
15/display/intel_de.c
> index ed91e70fdabb1..9fec9229c9aea 100644
> --- a/drivers/gpu/drm/i915/display/intel_de.c
> +++ b/drivers/gpu/drm/i915/display/intel_de.c
> @@ -632,7 +632,7 @@ void intel_de_init(struct intel_display *display)
>  		else if (DISPLAY_VER(display) >=3D 20)
>  			display->mmio.funcs =3D &lnl_mmio_funcs;
>  		else
> -			display->mmio.funcs =3D &i9xx_mmio_funcs;
> +			display->mmio.funcs =3D &tgl_mmio_funcs;
>  	}
> =20
>  	if (display->mmio.funcs->check_for_unclaimed_mmio)

[Severity: Medium]
Does this fallback also enable unclaimed MMIO detection on Battlemage?

Battlemage (xe2_hpd_display in gmdid_display_map[]) reports display version
14.01, so DISPLAY_VER(display) < 20 matches it.  Because Battlemage is only
supported by xe, it has not run unclaimed MMIO detection on i915.

If Battlemage has latent unclaimed display accesses on xe, this will emit
drm_WARN splats or latch mmio_debug_oneshot and triple display MMIO reads.
Consider excluding display->platform.battlemage (or DISPLAY_VERx100(display)
=3D=3D 1401) unless enabling it here is intentional.

[Severity: Medium]
Should xe also wire up intel_display_driver_mmio_resume_early() and
intel_display_driver_mmio_suspend_late() when enabling tgl_mmio_funcs?

Unlike i915, xe_display_pm_resume_early(),
xe_display_pm_runtime_resume_early(), and
xe_display_pm_runtime_suspend_late() never call these helpers.  If firmware
leaves FPGA_DBG_RM_NOCLAIM set across suspend or D3cold, nothing clears it.

With mmio_debug =3D=3D 0, the post-resume modeset in intel_atomic_commit_ta=
il()
trips intel_de_arm_unclaimed_mmio_detection(), disables unclaimed_mmio_chec=
k,
and latches mmio_debug_oneshot =3D true.

Because check_unclaimed_mmio_post() only clears mmio_debug_oneshot on a
later unclaimed access, a clean driver keeps it latched for the rest of
uptime, adding two FPGA_DBG reads around every intel_de_read() and
intel_de_write().  Unclaimed accesses before runtime suspend are also misse=
d.

[Severity: Low]
Can intel_de_arm_unclaimed_mmio_detection() avoid hardcoding
i915.mmio_debug=3D1 now that it is reachable on xe?

When display->params.mmio_debug is 0 and an unclaimed access is detected, it
logs "Please use i915.mmio_debug=3D1 for more information.", which does not=
hing
on xe (where the parameter is xe.mmio_debug=3D1).  Formatting the driver na=
me
via display->drm->driver->name would point users to the right parameter.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796814624.gi=
t.jani.nikula@intel.com?part=3D1
