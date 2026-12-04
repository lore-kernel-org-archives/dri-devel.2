Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 044C3606A33B
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:42:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IvAI6W0M
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 59C0310E258;
	Fri,  4 Dec 2026 08:42:03 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1966A112D84
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 08:41:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C5A3940DEA;
 Fri,  4 Dec 2026 08:41:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8268F1F000C2;
 Fri,  4 Dec 2026 08:41:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796373716;
 bh=gzL5eNCDkMhYvWCVXdvDZNZ1+GxFg/uwTOwpMORcGfM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=IvAI6W0MkURd6pD0IH4rA7VV3nQxT13cBUbiPq8T04Xqc7MxmJRc2w92My7J4jcmJ
 lf+XE6CbL2Dq3gp6DO23mbxD/SIegFUySwB3RUGWoLLdbJx16R7Wi5MXzpsFC2zwSp
 6mC+7njxXbDULN0sGqgYiTT8Wcp6W7itxmLyZ3wdmpC8STwpn4EUWE1Tn0GoHvd8G4
 HBkTho6J2uz4LbronTWwyokTFwYyp9zt6B4gSL61y3WiUynuXkGfLPpAzf2MjLkL5r
 xqwOSoYb0Z84mvNALWa5gcbCjYilG6+8TvDDA1miKb9HrnV+cEocwteNiGuYX20Wpb
 gTJCc2vv93R6A==
Message-ID: <sashiko-outbox-249418@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 8/9] drm/meson: publish pending OSD updates with the
 flip event
To: "Guillaume La Roque" <glaroque@baylibre.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261204-meson-g12a-osd2-v4-8-ad356340dbd6@baylibre.com>
References: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
 <20261204-meson-g12a-osd2-v4-8-ad356340dbd6@baylibre.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 08:41:56 +0000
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/meson: meson_crtc_irq() drops event_lock and event before
  VD1 flush
- [Medium] drm/meson: TOCTOU check on vsync_disabled in meson_crtc_irq()
  drops event
--

commit 65ec299b4ffcf639c6c3baf341647b074e7a0c1f
Author: Guillaume La Roque <glaroque@baylibre.com>

drm/meson: publish pending OSD updates with the flip event

This commit moves flip event capture from atomic_begin into atomic_flush
so pending OSD1 updates and the flip event are published together under
event_lock, and snapshots the event in meson_crtc_irq() while consuming
the OSD1 register cache.

> diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/m=
eson_crtc.c
> index 70acb034b8125..6fefae5387668 100644
> --- a/drivers/gpu/drm/meson/meson_crtc.c
> +++ b/drivers/gpu/drm/meson/meson_crtc.c

[ ... ]

> @@ -400,8 +390,13 @@ void meson_crtc_irq(struct meson_drm *priv)
>  			priv->afbcd.ops->enable(priv);
>  			meson_crtc->vsync_forced =3D true;
>  		}
> +	}
> +	priv->viu.osd[0].commit =3D false;
> =20
> -		priv->viu.osd[0].commit =3D false;
> +	/* Complete only the event associated with the updates just applied. */
> +	if (!meson_crtc->vsync_disabled) {
> +		event =3D meson_crtc->event;
> +		meson_crtc->event =3D NULL;
>  	}
> =20
>  	spin_unlock_irqrestore(&priv->drm->event_lock, flags);

[Severity: Medium]
Can dropping event_lock here split an atomic commit across two vblanks
when VD1 is active?

CPU0 (meson_crtc_irq)              CPU1 (meson_crtc_atomic_flush)
lock(event_lock)
osd[0].commit =3D=3D false
event =3D NULL
unlock(event_lock)
                                   lock(event_lock)
                                   osd[0].commit =3D true
                                   vd1_commit =3D true
                                   meson_crtc->event =3D E1
                                   unlock(event_lock)
if (vd1_enabled && vd1_commit)
  program VD1 registers  <-- VD1 applied on vblank N without OSD1 or E1
  vd1_commit =3D false

Because meson_crtc_irq() now snapshots meson_crtc->event and drops
event_lock before checking priv->viu.vd1_commit, a concurrent atomic
commit can have its VD1 update programmed on vblank N while its OSD1
update and flip event wait for vblank N+1.  For a VD1-only commit, the
flip completion event and vblank timestamp are reported one frame late.

[ ... ]

> @@ -681,10 +676,9 @@ void meson_crtc_irq(struct meson_drm *priv)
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
Can the second meson_crtc->vsync_disabled check right above
drm_crtc_handle_vblank() drop a detached event and leak the vblank
refcount?

CPU0 (meson_crtc_irq)              CPU1 (meson_crtc_atomic_disable)
lock(event_lock)
if (!vsync_disabled)
  event =3D meson_crtc->event
  meson_crtc->event =3D NULL
unlock(event_lock)
                                   drm_crtc_vblank_off()
                                     meson_crtc_disable_vblank()
                                       vsync_disabled =3D true
if (vsync_disabled)
  return;  <-- event and vblank refcount leaked

After a drm_crtc_commit_wait() timeout,
drm_atomic_helper_wait_for_dependencies() proceeds into atomic_disable
without synchronizing against priv->vsync_irq, so drm_crtc_vblank_off()
can set vsync_disabled concurrently with meson_crtc_irq().  Returning
early after detaching event leaks the drm_pending_vblank_event, leaves
commit->flip_done unsignaled, and skips drm_crtc_vblank_put().

Separately, meson_crtc->vsync_disabled is read under event_lock and
unlocked in meson_crtc_irq(), while meson_crtc_enable_vblank() and
meson_crtc_disable_vblank() write it under vbl_lock and
vblank_time_lock without event_lock, creating a data race during idle
vblank disable.

Sampling vsync_disabled once with READ_ONCE()/WRITE_ONCE(), or
completing a non-NULL detached event before returning, would avoid both
issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-meson-g12a=
-osd2-v4-0-ad356340dbd6@baylibre.com?part=3D8
