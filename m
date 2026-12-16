Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25AC5606A68D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:54:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WAR0D9P7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7BE1E10E0EB;
	Wed, 16 Dec 2026 10:54:26 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0295610E0EB
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:54:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 56CF060E5C;
 Wed, 16 Dec 2026 10:54:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0F031F00936;
 Wed, 16 Dec 2026 10:54:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797418459;
 bh=W0rD6RqRvwNjkGRk0/dpOZwKD6s1Zs9g6utbC76I1z0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=WAR0D9P72zS1Ky+Vw/QH7dv27HidXFTe3wP4IibUeuG6zh3VvdgRI2OfwISHxAIvK
 FDa2VN2rKRqfrDDE/CAHgt+s7Ipyx95GYSsEgXNiJ7+PcDg9+PcKXedCnip6Y716hS
 1AfqCC+9Fzo5Xu+YZLdq7rTZQSrf93dTws1quMr3+u/tkcRgk5wZn1+VY/oJIMdRTn
 d/exR6jvaYYyPqJgdFbH95sv1wLlPMziXUwoGwmHsGjuRbdbN4BXqkxKe8DZZFf+8B
 3n4zAVESuOJzvZWg1r5N9SY3NJMMNPc1S6AVE8fdXPgBA8C44QtlaPz4SoFbDRawCe
 H0r3s9ez/LFOQ==
Message-ID: <sashiko-outbox-272806@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v4 1/3] drm/tilcdc: Use the CRTC state instead of
 the legacy modes
To: =?utf-8?b?TcOgeGltIFBlZHJhemEgUGFkaWxsYQ==?= <maximpedraza@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261216104053.3457080-2-maximpedraza@gmail.com>
References: <20261216104053.3457080-1-maximpedraza@gmail.com>
 <20261216104053.3457080-2-maximpedraza@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 10:54:18 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/tilcdc: unsynchronized crtc->state dereference in
  set_scanout() from IRQ
- [Low] drm/tilcdc: inaccurate commit message claims on crtc->mode and
  bridge clock
--

commit 4c903e3011384739e44a29a4dc5c48525fda9ca2
Author: M=C3=A0xim Pedraza Padilla <maximpedraza@gmail.com>

drm/tilcdc: Use the CRTC state instead of the legacy modes

This commit replaces accesses to the legacy crtc->mode and crtc->hwmode
fields in tilcdc_crtc.c with crtc->state->adjusted_mode.

> crtc->mode and crtc->hwmode are legacy fields that atomic drivers aren't
> supposed to rely on. The atomic helpers only update crtc->mode on a
> modeset, so a commit that doesn't need one, like the first one after a
> state readout, would see whatever it held before.
>
> Use the adjusted mode of the CRTC state instead. It only differs from the
> requested mode by the sync flags and the skew set in
> tilcdc_crtc_mode_fixup(), so the vertical resolution used for the DMA
> ceiling and the pixel clock are the same.

[Severity: Low]
Are the two claims in the commit message accurate?

drm_atomic_helper_commit_tail() calls
drm_atomic_helper_update_legacy_modeset_state(), which unconditionally
assigns crtc->mode =3D new_crtc_state->mode for every CRTC in the atomic
state, not only on a modeset.

Also, tilcdc_encoder_create() attaches external bridges via
devm_drm_of_get_bridge(), which can modify adjusted_mode.clock (e.g.,
tc_edp_atomic_check() in tc358767.c).  Switching tilcdc_crtc_set_clk() to
adjusted_mode.clock changes clock selection when a bridge adjusts it.

[ ... ]

> diff --git a/drivers/gpu/drm/tilcdc/tilcdc_crtc.c b/drivers/gpu/drm/tilcd=
c/tilcdc_crtc.c
> index f619b7a6e70d9..1ca4a9c04bdde 100644
> --- a/drivers/gpu/drm/tilcdc/tilcdc_crtc.c
> +++ b/drivers/gpu/drm/tilcdc/tilcdc_crtc.c
> @@ -71,7 +71,7 @@ static void set_scanout(struct drm_crtc *crtc, struct d=
rm_framebuffer *fb)
>  		crtc->y * fb->pitches[0] +
>  		crtc->x * fb->format->cpp[0];
> =20
> -	end =3D start + (crtc->mode.vdisplay * fb->pitches[0]);
> +	end =3D start + (crtc->state->adjusted_mode.vdisplay * fb->pitches[0]);
> =20
>  	/* Write LCDC_DMA_FB_BASE_ADDR_0_REG and LCDC_DMA_FB_CEILING_ADDR_0_REG
>  	 * with a single insruction, if available. This should make it more

[Severity: High]
Can set_scanout() dereference a swapped or freed crtc->state when called
from tilcdc_crtc_irq()?

When tilcdc_crtc_update_fb() runs close to vblank, it defers scanout to
tilcdc_crtc->next_fb and returns.  drm_atomic_helper_commit_tail() then
signals hw_done before next_fb is programmed, so a blocking commit B can
swap crtc->state under crtc->mutex while commit A's flip is still pending:

CPU0                               CPU1 (<hardirq>)
commit A: tilcdc_crtc_update_fb()
  tilcdc_crtc->next_fb =3D fb
  drm_atomic_helper_commit_hw_done()

commit B (CRTC disable):
  drm_atomic_helper_swap_state()
    wait commit A hw_done (done)
    crtc->state =3D new_crtc_state
  wait on commit A flip_done
                                   tilcdc_crtc_irq()
                                     set_scanout(crtc, next_fb)
                                       read crtc->state->adjusted_mode
                                       <-- reads commit B's state

tilcdc_crtc_irq() only holds irq_lock, not crtc->mutex, and reading
crtc->state after hw_done violates the drm_atomic_helper_commit_hw_done()
contract.  When commit B disables the CRTC, adjusted_mode.vdisplay is
zeroed, programming a DMA ceiling of start on rev 2 or start - 1 on rev 1.

On a taller modeset, end exceeds the GEM buffer.  If commit A's flip_done
completes early or times out, a disabling commit B can also free the old
drm_crtc_state while tilcdc_crtc_irq() dereferences it (use-after-free).
Caching vdisplay in tilcdc_crtc would avoid reading crtc->state in IRQ.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216104053.3457=
080-1-maximpedraza@gmail.com?part=3D1
