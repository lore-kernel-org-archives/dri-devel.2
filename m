Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 571B5606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:35:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZEgCSWpm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A9EF111222C;
	Wed,  9 Dec 2026 11:35:48 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0276111222D;
 Wed,  9 Dec 2026 11:35:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D993F43260;
 Wed,  9 Dec 2026 11:35:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 946991F0092B;
 Wed,  9 Dec 2026 11:35:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796816142;
 bh=baUJHOTfHLXCamJS8u3SHwgEHYtWGzl3GCpER+A1oqE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZEgCSWpmpQnh5QloxYcHLT9xiPmR7IZVzdZWSoE6zVTLUVM1ZBiVKSbEwrLkRm+Fr
 zURqOXddEmyjlFeCRgMWp50MjMV060cjlAi+Cx87qVAx9aefvxba2nflxF7uAjhu5v
 P/uXLJQhlTvFowsl0C07kSJMbAtLL1gRZItS39EfSnfNIjbtPPR+jLcGNxiPvVERV7
 K5M17F0EOqAWev7PQkap8XcPYweGkUW0eoaxQQytOGqQzUYPBbWeEM1Itg9BZGJv6w
 LQtho9w+ehBsbnHPBg+1cXqlfVs6aHuf1Cv4ZK0tCvqhf2pifz+f1pkF4/OYILcp8Q
 j43a4ivZ48NMw==
Message-ID: <sashiko-outbox-258597@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 9/9] drm/i915/display: remove ifdef I915
To: "Jani Nikula" <jani.nikula@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <580238e764b1eb864c8277b0a874dc82ad26582a.1796814624.git.jani.nikula@intel.com>
References: <cover.1796814624.git.jani.nikula@intel.com>
 <580238e764b1eb864c8277b0a874dc82ad26582a.1796814624.git.jani.nikula@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 11:35:42 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/i915/display: RT sleeping spinlock in
  intel_vblank_section_enter()
- [Medium] drm/i915/display: unneeded mmio.lock in
  intel_vblank_section_enter()
--

commit 9a641090902fe4d2bf00fada4f059885ed0b4b48
Author: Jani Nikula <jani.nikula@intel.com>

drm/i915/display: remove ifdef I915

This commit removes the -DI915 build flag along with all #ifdef I915
conditionals and their !I915 fallback stubs across the display code now that
it is built into the intel-display.ko module.

> diff --git a/drivers/gpu/drm/i915/display/intel_vblank.c b/drivers/gpu/dr=
m/i915/display/intel_vblank.c
> index 114ff43381b53..4a994396de4cf 100644
> --- a/drivers/gpu/drm/i915/display/intel_vblank.c
> +++ b/drivers/gpu/drm/i915/display/intel_vblank.c
> @@ -286,7 +286,6 @@ static int __intel_get_crtc_scanline(struct intel_crt=
c *crtc)
>   * all register accesses to the same cacheline to be serialized,
>   * otherwise they may hang.
>   */
> -#ifdef I915
>  static void intel_vblank_section_enter(struct intel_display *display)
>  	__acquires(display->mmio.lock)
>  {
> @@ -298,15 +297,6 @@ static void intel_vblank_section_exit(struct intel_d=
isplay *display)
>  {
>  	spin_unlock(&display->mmio.lock);
>  }
> -#else
> -static void intel_vblank_section_enter(struct intel_display *display)
> -{
> -}
> -
> -static void intel_vblank_section_exit(struct intel_display *display)
> -{
> -}
> -#endif

[Severity: High]
Can removing #ifdef I915 cause sleeping in atomic context on Xe under
CONFIG_PREEMPT_RT by acquiring display->mmio.lock with hard IRQs disabled?

Unlike DRM_I915, DRM_INTEL_DISPLAY and DRM_XE do not depend on !PREEMPT_RT.
display->mmio.lock is a regular spinlock_t (sleeping under PREEMPT_RT),
while i915_get_crtc_scanoutpos() and intel_get_crtc_scanline() disable hard
IRQs with local_irq_save() right before calling intel_vblank_section_enter(=
).

Every vblank timestamp query or scanline readout on Xe with CONFIG_PREEMPT_=
RT
will hit a sleeping-in-atomic-context splat and can schedule or deadlock
under contention.  Gating the locking on platforms that actually require MM=
IO
lock serialization would avoid this regression.

[Severity: Medium]
Does unconditionally taking display->mmio.lock in
intel_vblank_section_enter() introduce unnecessary cross-pipe stalls on Xe?

Platforms with DISPLAY_VER >=3D 12 (all Xe platforms) never use
display->mmio.lock for MMIO serialization in intel_de.c.  Inside this
device-wide lock, __intel_get_crtc_scanline() can busy-wait for up to 100
udelay(1) iterations when HAS_DDI(display) is true and PIPEDSL reads 0.

On multi-display Xe setups, holding display->mmio.lock across that wait can
stall concurrent pipes past the 100 us VBLANK_EVASION_TIME_US budget during
vblank evasion, in addition to adding lock contention on every vblank IRQ a=
nd
MMIO atomic commit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796814624.gi=
t.jani.nikula@intel.com?part=3D9
