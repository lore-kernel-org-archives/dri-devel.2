Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2115F606A31C
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CgQgTIyo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 86F7010EA99;
	Mon,  7 Dec 2026 19:40:05 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D54F010EA99
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 19:39:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D894D62295;
 Mon,  7 Dec 2026 19:39:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69B311F00936;
 Mon,  7 Dec 2026 19:39:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796672398;
 bh=tR1y7i1EGOm+89zUx1WAPHqKhKhYwJIEr8sRgcE/hTw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=CgQgTIyohnjEMLWHO3TA2BfT4rpf7p4Jm31eKteZTBZTsDCGbXTzoXjV9MCqQTqfE
 LLxY/FPzL7xhu3S61MX1o1HC/9LT7+O9ZWuPwcpmE7JeeOuWBg7Top8E+qhERdPQxS
 gVXlvKwCi04JUcAdxyW3UclLk2OezSeCjlFlirwVpEcC15kjTH3ma7GXAm2gylOev8
 MmtG2Me7GKej0Gx7gRr2jsR7U7nKhtcrRsOsPJVG/SytBqSJKyWlzHfN5FyizZjHuC
 NjAnvhVjt/feZzyOvh9TQEMoQZ41BMg3k8+azWrgwIbF9EzPwmpWciKHJ8+/z7am1u
 OgF45M0g7B0bA==
Message-ID: <sashiko-outbox-254912@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 08/11] drm/meson: publish pending plane updates with
 the flip event
To: "Guillaume La Roque" <glaroque@baylibre.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261207-meson-g12a-osd2-v5-8-b51b88720aa7@baylibre.com>
References: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
 <20261207-meson-g12a-osd2-v5-8-b51b88720aa7@baylibre.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 19:39:58 +0000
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
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/meson: meson_atomic_commit() wedges flips after flip_done
  timeout
- [Medium] drm/meson: missing synchronize_irq() in CRTC disable races
  with vblank IRQ
--

commit ab08e43a57b16669e1d78ae3e195127df508dd0b
Author: Guillaume La Roque <glaroque@baylibre.com>

drm/meson: publish pending plane updates with the flip event

This patch moves flip event queuing from atomic_begin into atomic_flush
under event_lock, delivers it after programming OSD and VD1 in the
vblank IRQ, and waits for flip completion before reusing the register
cache or cleaning up old framebuffers.

> diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/m=
eson_crtc.c
> index 70acb034b8125..b92fed015c396 100644
> --- a/drivers/gpu/drm/meson/meson_crtc.c
> +++ b/drivers/gpu/drm/meson/meson_crtc.c

[ ... ]

> @@ -177,10 +189,11 @@ static void meson_g12a_crtc_atomic_disable(struct d=
rm_crtc *crtc,
>  	spin_lock_irqsave(&priv->drm->event_lock, flags);
>  	priv->viu.osd[0].enabled =3D false;
>  	priv->viu.osd[0].commit =3D false;
> -	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
> =20
>  	priv->viu.vd1_enabled =3D false;
>  	priv->viu.vd1_commit =3D false;
> +	meson_crtc_send_pending_event(crtc);
> +	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
> =20
>  	if (crtc->state->event && !crtc->state->active) {
>  		spin_lock_irq(&crtc->dev->event_lock);
> @@ -213,6 +226,7 @@ static void meson_crtc_atomic_disable(struct drm_crtc=
 *crtc,
>  	writel_bits_relaxed(VPP_OSD1_POSTBLEND | VPP_VD1_POSTBLEND |
>  			    VPP_VD1_PREBLEND | VPP_POSTBLEND_ENABLE, 0,
>  			    priv->io_base + _REG(VPP_MISC));
> +	meson_crtc_send_pending_event(crtc);
>  	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
> =20
>  	if (crtc->state->event && !crtc->state->active) {

[ ... ]

> @@ -672,19 +674,27 @@ void meson_crtc_irq(struct meson_drm *priv)
>  		if (meson_crtc->enable_vd1)
>  			meson_crtc->enable_vd1(priv);
> =20
> -		priv->viu.vd1_commit =3D false;
>  	}
> +	priv->viu.vd1_commit =3D false;
> =20
> -	if (meson_crtc->vsync_disabled)
> +	vsync_disabled =3D READ_ONCE(meson_crtc->vsync_disabled);
> +	/* Complete only the event associated with the updates just applied. */
> +	if (!vsync_disabled) {
> +		event =3D meson_crtc->event;
> +		meson_crtc->event =3D NULL;
> +	}
> +
> +	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
> +
> +	if (vsync_disabled)
>  		return;
> =20
>  	drm_crtc_handle_vblank(priv->crtc);
> =20
>  	spin_lock_irqsave(&priv->drm->event_lock, flags);
> -	if (meson_crtc->event) {
> -		drm_crtc_send_vblank_event(priv->crtc, meson_crtc->event);
> +	if (event) {
> +		drm_crtc_send_vblank_event(priv->crtc, event);
>  		drm_crtc_vblank_put(priv->crtc);
> -		meson_crtc->event =3D NULL;
>  	}
>  	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
>  }

[Severity: Medium]
Can an in-flight vblank IRQ race with CRTC disable and deliver the old
flip event out of order after the disable event?

When a previous flip times out in drm_atomic_helper_wait_for_dependencies(),
meson_crtc->event is still pending when CRTC disable runs.  Neither
meson_g12a_crtc_atomic_disable() nor meson_crtc_atomic_disable() calls
synchronize_irq(priv->vsync_irq) after drm_crtc_vblank_off():

CPU0 (CRTC disable)               CPU1 (<hardirq>)
                                  meson_crtc_irq()
                                    spin_lock(&event_lock)
                                    event =3D meson_crtc->event
                                    meson_crtc->event =3D NULL
                                    spin_unlock(&event_lock)
drm_crtc_vblank_off()
spin_lock(&event_lock)
meson_crtc_send_pending_event()
  /* meson_crtc->event is NULL */
spin_unlock(&event_lock)
drm_crtc_send_vblank_event(
    crtc->state->event)
                                    drm_crtc_handle_vblank()
                                    spin_lock(&event_lock)
                                    drm_crtc_send_vblank_event(event)
                                      <-- old flip event sent late
                                    drm_crtc_vblank_put()
                                    spin_unlock(&event_lock)

When AFBC is active (vsync_forced is true), meson_crtc_disable_vblank()
also leaves vsync_disabled false and the IRQ enabled, so an IRQ can still
detach meson_crtc->event even after drm_crtc_vblank_off().

In addition, meson_crtc_irq() checks vsync_disabled only after programming
OSD1/AFBCD and VD1, so an in-flight IRQ can re-enable them after
drm_crtc_vblank_off() with nothing disabling them on G12A DPMS-off.

Calling synchronize_irq(priv->vsync_irq) after stopping vblank interrupts
on disable (including when vsync_forced is set) would close these races.

> diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/me=
son_drv.c
> index 9a766993c2014..0f1552cd1875a 100644
> --- a/drivers/gpu/drm/meson/meson_drv.c
> +++ b/drivers/gpu/drm/meson/meson_drv.c

[ ... ]

> @@ -109,14 +110,56 @@ meson_fb_create(struct drm_device *dev, struct drm_=
file *file,
>  	return ERR_PTR(ret);
>  }
> =20
> +static int meson_atomic_commit(struct drm_device *dev,
> +			       struct drm_atomic_commit *state, bool nonblock)
> +{
> +	struct drm_crtc_state *old, *new;
> +	struct drm_crtc *crtc;
> +	int i, ret;
> +
> +	/* A running CRTC has one register cache and one pending event. */
> +	for_each_oldnew_crtc_in_state(state, crtc, old, new, i) {
> +		if (!old->active || drm_atomic_crtc_needs_modeset(new) ||
> +		    !old->commit || completion_done(&old->commit->flip_done))
> +			continue;
> +
> +		if (nonblock)
> +			return -EBUSY;
> +
> +		/* Input fences can delay programming the previous flip. */
> +		ret =3D wait_for_completion_interruptible(&old->commit->hw_done);
> +		if (ret)
> +			return ret;
> +
> +		ret =3D drm_crtc_commit_wait(old->commit);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return drm_atomic_helper_commit(dev, state, nonblock);
> +}

[Severity: Medium]
Can meson_atomic_commit() permanently wedge non-modeset commits after a
single flip_done timeout?

After a timeout in drm_atomic_helper_wait_for_flip_done(),
drm_atomic_helper_commit_cleanup_done() removes the timed-out commit from
crtc->commit_list, but crtc->state->commit still points to it with
flip_done unsignaled.

Because meson_atomic_commit() checks old->commit before state swap and
aborts on failure, every later nonblocking flip returns -EBUSY forever,
and every blocking flip sleeps uninterruptibly for 10*HZ in
drm_crtc_commit_wait() and fails with -ETIMEDOUT until a full modeset.

In normal operation, this also duplicates drm_atomic_helper_commit():
stall_checks() already returns -EBUSY for overlapping nonblocking commits,
and drm_atomic_helper_wait_for_dependencies() waits for old->commit before
meson_atomic_commit_tail() runs (logging and continuing on timeout).

Even without a timeout, calling drm_crtc_commit_wait() here holds modeset
locks across an uninterruptible wait and stalls input-fence pipelining.
Using drm_atomic_helper_commit directly (and draining any stale
meson_crtc->event in meson_crtc_atomic_flush()) avoids both problems.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-meson-g12a=
-osd2-v5-0-b51b88720aa7@baylibre.com?part=3D8
