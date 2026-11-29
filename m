Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B6DE606A329
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 12:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dIXz72NU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E33C310E859;
	Sun, 29 Nov 2026 12:49:20 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 516AB10E859
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 12:49:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 60768605E3;
 Sun, 29 Nov 2026 12:49:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A60D61F000C1;
 Sun, 29 Nov 2026 12:49:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1795956553;
 bh=gcBLzCE2NRz4UbhzZEKFGhS1Yi/5yJH+9QF3bzFwT6U=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dIXz72NUNJKlIvNhjL+8ea9gIYC7WcbPJ5/Dg+XUHI8h4qaBM92moAIHa3GclPD8d
 UH91npKasmhyjOwD9UMBO3Myftfe9by1h9VLjMjJeIkcW0c+f2k0rxHqMDiVZnngFa
 a044KreZIkssqncyER1RnCRMiaOFDohImENO4EZNO7i9gW19PkfTnrkI8mAglZEJt4
 als/kLYC0720hnqxYUl2wCVIoWccHEdVF0WCknYC2TaWRXol+n7yzlIRrbfv9yIPBJ
 v03bTQRpuxRD8PRdYCy2D4xl+bdu+jmxK4kfl9nkAU8q/Y6kHAIO5jYZMsEo4mPBpM
 peiAlxbFCSbzQ==
Message-ID: <sashiko-outbox-239607@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 08/16] drm/spacemit: add Saturn DPU hardware backend
To: "Cody Kang" <codykang.hk@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
In-Reply-To: <20261129-k3-display-v4-8-ce6cf7988202@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-8-ce6cf7988202@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 12:49:11 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] drm/spacemit: unmasked IRQ dispatch and early flip event in
  spacemit_dpu_online_isr()
- [Medium] drm/spacemit: stale underrun IRQ and ur_mask_armed race in
  saturn_hee_cfg_ready()
- [Medium] drm/spacemit: race on cfg_rdy_timer and INT_CFG_RDY in
  spacemit_dpu_run()
--

commit 6da7eab6a7dc744a64994fe44a0926021ae9c800
Author: Cody Kang <codykang@vsit.ai>

drm/spacemit: add Saturn DPU hardware backend

This commit adds register-level programming for the SpacemiT Saturn DPU
hardware backend, covering clock setup, timing generator and composer
programming, RDMA line-buffer sizing, and interrupt handling.

> diff --git a/drivers/gpu/drm/spacemit/dpu/dpu_saturn.c b/drivers/gpu/drm/=
spacemit/dpu/dpu_saturn.c
> new file mode 100644
> index 0000000000000..927082c49bfd1
> --- /dev/null
> +++ b/drivers/gpu/drm/spacemit/dpu/dpu_saturn.c
[ ... ]
> +void spacemit_cfg_rdy_timer_handler(struct timer_list *t)
> +{
> +	struct spacemit_crtc *a_crtc =3D timer_container_of(a_crtc, t,
> +							  cfg_rdy_timer);
> +
> +	drm_err_ratelimited(a_crtc->crtc.dev, "CFG_RDY handshake timeout\n");
> +	/* A CFG_RDY that still comes belongs to no commit any more. */
> +	saturn_hee_enable_irq(a_crtc, INT_CFG_RDY, false);
> +	spacemit_dpu_complete_event(a_crtc);
> +}
[ ... ]
> +/* Returns false when none of the pending status bits was this CRTC's. */
> +bool spacemit_dpu_online_isr(struct spacemit_crtc *a_crtc)
> +{
> +	u32 irq_raw, irq_bit, irq_ur_bit, handled;
> +	struct spacemit_drm_private *priv =3D spacemit_drm_priv(a_crtc->crtc.de=
v);
> +	struct spacemit_hw_device *hwdev =3D priv->hwdev;
> +
> +	irq_raw =3D saturn_hee_get_int_sts(hwdev);
> +	irq_bit =3D saturn_hee_get_irq_bit(INT_UNDERRUN);
> +	irq_ur_bit =3D irq_raw & irq_bit;
> +	handled =3D irq_ur_bit;
> +	if (irq_ur_bit && !a_crtc->ur_reported) {
> +		saturn_hee_clr_int_sts(a_crtc, irq_ur_bit);
> +		drm_err_ratelimited(a_crtc->crtc.dev, "underrun\n");
> +		a_crtc->ur_reported =3D true;
> +	}
> +	irq_bit =3D saturn_hee_get_irq_bit(INT_CFG_RDY);
> +	if (irq_raw & irq_bit) {
> +		saturn_hee_clr_int_sts(a_crtc, irq_bit);
> +		timer_delete(&a_crtc->cfg_rdy_timer);
> +		a_crtc->ur_reported =3D false;
> +		saturn_hee_enable_irq(a_crtc, INT_CFG_RDY, false);
> +		handled |=3D irq_bit;
> +
> +		/* The lists are taken: the next vblank completes the commit. */
> +		spin_lock(&a_crtc->crtc.dev->event_lock);
> +		if (a_crtc->event) {
> +			drm_crtc_arm_vblank_event(&a_crtc->crtc, a_crtc->event);
> +			a_crtc->event =3D NULL;
> +		}
> +		spin_unlock(&a_crtc->crtc.dev->event_lock);
> +	}
> +	irq_bit =3D saturn_hee_get_irq_bit(INT_VSYNC);
> +	if (irq_raw & irq_bit) {
> +		saturn_hee_clr_int_sts(a_crtc, irq_bit);
> +		drm_crtc_handle_vblank(&a_crtc->crtc);
> +		handled |=3D irq_bit;
> +	}

[Severity: High]
Can spacemit_dpu_online_isr() complete a_crtc->event one frame early and
dispatch masked interrupts?

saturn_hee_get_int_sts() reads raw DPU_ONLINE_IRQ_STS bits without masking
against DPU_ONLINE_IRQ_MSK, even though status bits latch while masked.
Because INT_CFG_RDY is handled before INT_VSYNC in the same ISR pass, when
both bits are set in irq_raw, the INT_CFG_RDY branch calls
drm_crtc_arm_vblank_event() for current_vblank + 1 and the INT_VSYNC
branch immediately calls drm_crtc_handle_vblank(), firing the flip event
on the same interrupt instead of the next vblank.  This unblocks
drm_atomic_helper_wait_for_flip_done() early, allowing the next commit to
overwrite the active command-list slot and unmap the old framebuffer while
it is still scanning out.

> +	irq_bit =3D saturn_hee_get_irq_bit(INT_REST) | irq_ur_bit;
> +	if (irq_raw & irq_bit) {
> +		saturn_hee_clr_int_sts(a_crtc, irq_bit);
> +		handled |=3D irq_raw & irq_bit;
> +	}
> +
> +	return handled;
> +}
> +
> +void spacemit_dpu_run(struct drm_crtc *crtc, struct drm_atomic_commit *s=
tate)
> +{
> +	struct drm_crtc_state *crtc_state =3D
> +			drm_atomic_get_new_crtc_state(state, crtc);
> +	struct spacemit_crtc *a_crtc =3D to_spacemit_crtc(crtc);
> +	struct spacemit_drm_private *priv =3D spacemit_drm_priv(a_crtc->crtc.de=
v);
> +	struct spacemit_hw_device *hwdev =3D priv->hwdev;
> +
> +	saturn_hee_conf_dpuctrl(crtc, state);
> +
> +	/* flush all config register writes before CFG_RDY is raised */
> +	mb();
> +
> +	/* Ack first: one left by a commit that timed out is not this one's. */
> +	saturn_hee_clr_int_sts(a_crtc, saturn_hee_get_irq_bit(INT_CFG_RDY));
> +	saturn_hee_enable_irq(a_crtc, INT_CFG_RDY, true);
> +
> +	mod_timer(&a_crtc->cfg_rdy_timer,
> +		  jiffies + msecs_to_jiffies(SATURN_CFG_RDY_TIMEOUT_MS));
> +	saturn_hee_cfg_ready(a_crtc, hwdev);

[Severity: Medium]
Can an in-flight spacemit_cfg_rdy_timer_handler() or a late INT_CFG_RDY
from a timed-out commit race with spacemit_dpu_run()?

CPU0 (<softirq>)                  CPU1
spacemit_cfg_rdy_timer_handler()
  drm_err_ratelimited(...)
                                  <hardirq>
                                  spacemit_dpu_online_isr()
                                    timer_delete(&a_crtc->cfg_rdy_timer)
                                    drm_crtc_arm_vblank_event(...)
                                    drm_crtc_handle_vblank(...)
                                  spacemit_crtc_atomic_flush()
                                    a_crtc->event =3D ...
                                    spacemit_dpu_run()
                                      saturn_hee_enable_irq(..., true)
  saturn_hee_enable_irq(..., false)
  spacemit_dpu_complete_event(a_crtc)  <-- completes new commit's event

timer_delete() in spacemit_dpu_online_isr() does not wait for a running
timer callback, so spacemit_cfg_rdy_timer_handler() can mask the next
commit's INT_CFG_RDY and complete its a_crtc->event before hardware
consumes its command lists.  In addition, spacemit_dpu_run() unmasks
INT_CFG_RDY before mod_timer() and saturn_hee_cfg_ready(), so a late
CFG_RDY from a prior timed-out commit firing in that window deletes the
timer before it is armed, masks INT_CFG_RDY, and leaves cfg_rdy_timer
running with INT_CFG_RDY disabled.

> diff --git a/drivers/gpu/drm/spacemit/dpu/dpu_saturn_hee.c b/drivers/gpu/=
drm/spacemit/dpu/dpu_saturn_hee.c
> new file mode 100644
> index 0000000000000..209845f635c93
> --- /dev/null
> +++ b/drivers/gpu/drm/spacemit/dpu/dpu_saturn_hee.c
[ ... ]
> +void saturn_hee_cfg_ready(struct spacemit_crtc *a_crtc,
> +			  struct spacemit_hw_device *hwdev)
> +{
> +	u32 base =3D DPU_SCENE_CTL_ADDR(COMPOSER1);
> +
> +	saturn_hee_enable_irq(a_crtc, INT_UNDERRUN, true);
> +	a_crtc->ur_mask_armed =3D true;
> +	dpu_write(hwdev, DPU_CTL_REG, base, both_cfg_rdy, 1);
> +}

[Severity: Medium]
Does saturn_hee_cfg_ready() immediately fire on a stale underrun bit and
race on a_crtc->ur_mask_armed?

After an underrun is logged and INT_UNDERRUN is masked by
saturn_hee_clr_int_sts(), further underrunning scanlines re-latch
DPU_INT_FRM_TIMING_UNFLOW in DPU_ONLINE_IRQ_STS.  On the next commit,
saturn_hee_cfg_ready() unmasks INT_UNDERRUN without clearing
DPU_ONLINE_IRQ_STS first and before setting a_crtc->ur_mask_armed =3D true
(as does saturn_hee_irq_enable()):

saturn_hee_cfg_ready()
  saturn_hee_enable_irq(a_crtc, INT_UNDERRUN, true)
  <hardirq>
    spacemit_dpu_online_isr()
      saturn_hee_clr_int_sts(..., irq_ur_bit)
        if (... && a_crtc->ur_mask_armed)  <-- still false; stays unmasked
  a_crtc->ur_mask_armed =3D true

Even if a_crtc->ur_mask_armed =3D true is written before the interrupt is
taken, a_crtc->ur_reported is still true until INT_CFG_RDY fires, so the
stale underrun triggers spacemit_dpu_online_isr(), skips logging, and is
cleared at the end of the ISR via saturn_hee_clr_int_sts(), which masks
INT_UNDERRUN and disarms ur_mask_armed before the new commit takes effect.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129-k3-display=
-v4-0-ce6cf7988202@gmail.com?part=3D8
