Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F285606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:32:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EK1dtUAS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A8F2E1121F0;
	Wed,  9 Dec 2026 11:32:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BF26811220C;
 Wed,  9 Dec 2026 11:32:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E4100618C3;
 Wed,  9 Dec 2026 11:32:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 781861F00936;
 Wed,  9 Dec 2026 11:32:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796815946;
 bh=gyQ80HWhYzF+pZHE8iReqvw+euwSPUK/vAIP73Qs60s=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=EK1dtUASYOr53nvlNhJ2HYSrdbp0Zam3776vND9DKrAFw0CB+cLknJA8T/5nYr5l3
 6Mqul0//h+kU/hTEkEoQdNKDXqPbdiLPKn88tPI9xnlvGCcktskjRnrSeVzov38518
 idWlfoNB5MiUrCb5z6hPxGFC+H/4vPweB3MYcrW5g31+OZa1cW96qXopWSJDjDOft2
 Fic1oBo0+bRCkIUUc3gsUcCNSAg3709sA2KcY4+IxJ/uN8EEf11daIGxRHfXp+ZQrK
 ECWSX/ix3yVSWPFldCxVvMzETWdg+FP5LcXtYoCErK07bbAivkny+ROOsef9/eNNPa
 fKCbZixjCHO+w==
Message-ID: <sashiko-outbox-258591@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 8/9] drm/intel-display: use intel_display for TRACE_SYSTEM
To: "Jani Nikula" <jani.nikula@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <d57610c9f17bfcb23ca0561903cf6c270ad07c13.1796814624.git.jani.nikula@intel.com>
References: <cover.1796814624.git.jani.nikula@intel.com>
 <d57610c9f17bfcb23ca0561903cf6c270ad07c13.1796814624.git.jani.nikula@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 11:32:26 +0000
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
- [High] drm/intel-display: display tracepoints sleep in atomic context
  on PREEMPT_RT
--

commit 28b5fbb3e74b8ea383883dc4680a95322569cfef
Author: Jani Nikula <jani.nikula@intel.com>

drm/intel-display: use intel_display for TRACE_SYSTEM

This commit changes TRACE_SYSTEM in intel_display_trace.h from a conditional
i915/xe identifier to intel_display.

> diff --git a/drivers/gpu/drm/i915/display/intel_display_trace.h b/drivers=
/gpu/drm/i915/display/intel_display_trace.h
> index 0cd1eed0bccfc..8c9bbbd25ab37 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_trace.h
> +++ b/drivers/gpu/drm/i915/display/intel_display_trace.h
> @@ -4,11 +4,7 @@
>   */
> =20
>  #undef TRACE_SYSTEM
> -#ifdef I915
> -#define TRACE_SYSTEM i915
> -#else
> -#define TRACE_SYSTEM xe
> -#endif
> +#define TRACE_SYSTEM intel_display
> =20
>  #if !defined(__INTEL_DISPLAY_TRACE_H__) || defined(TRACE_HEADER_MULTI_RE=
AD)
>  #define __INTEL_DISPLAY_TRACE_H__

[Severity: High]
Can enabling these intel_display tracepoints on CONFIG_PREEMPT_RT now sleep
in atomic context?

With commit "drm/intel-display: introduce new kernel module for Intel
display", display/Makefile sets -DI915 and no longer inherits -DNOTRACE on
PREEMPT_RT from i915/Makefile, which was added in ed1fbee3debb ("drm/i915:
Disable tracepoints for PREEMPT_RT").

When a tracepoint such as intel_pipe_update_start fires, TP_fast_assign()
runs with preemption disabled and calls:

  intel_get_crtc_scanline() -> local_irq_save() ->
    intel_vblank_section_enter() -> spin_lock(&display->mmio.lock)

Because display->mmio.lock is a regular spinlock_t, acquiring it with
preemption and interrupts disabled sleeps in atomic context on PREEMPT_RT.
intel_crtc_get_vblank_counter() -> g4x_get_vblank_counter() -> intel_de_rea=
d()
similarly acquires display->mmio.lock and wl->lock while preemption is off.

Should drivers/gpu/drm/i915/display/Makefile also add
subdir-ccflags-$(CONFIG_PREEMPT_RT) +=3D -DNOTRACE?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796814624.gi=
t.jani.nikula@intel.com?part=3D8
