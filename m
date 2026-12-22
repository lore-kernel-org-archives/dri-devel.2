Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 120F6606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 20:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fR0zKpM1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 42F0D10F07C;
	Tue, 22 Dec 2026 20:40:05 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE2D110F07C
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 20:39:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D7AAD60D3B;
 Tue, 22 Dec 2026 20:39:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 686721F000DA;
 Tue, 22 Dec 2026 20:39:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797971997;
 bh=hYIBocty6e3bNNjte4TXnCD/5IxFw9/E/RUehLtLvtU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fR0zKpM1yLtkgvOyw3EL3NfWv2lztgiwcAfvsTO/BjEdXyKy9ZNqs36W1rkkHwPK0
 /sIVTXm1hihT6FcbtCRLOmMuSAHGaejuJdFikquxVclh4Oshsp7EHyVQ+eGSxLzJTJ
 HgkPX0PwYSCYEcfoVNm+M9VRQ2x85U8bx3+aiVUWt+Mko515LVGbqhz4OH2eSNwH3A
 ITUDtA/TR6gnltpTM5XAaytywp+eHMM4X68ruDsOFgAbpZiTlkvQVzqLlHic+Lb1Zs
 vtemnBZDvfCkEPIWeVRpV5P4/hyc+1CCtHo12vP3iPxLWaaWP9Whsd8VGImupItrTA
 u0dOLnJSmcLvA==
Message-ID: <sashiko-outbox-284949@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/8] drm/meson: serialize commit programming with IRQ
 removal
To: "Guillaume La Roque" <glaroque@baylibre.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 neil.armstrong@linaro.org
In-Reply-To: <20261222-meson-flip-fixes-v1-7-888a015f0f3c@baylibre.com>
References: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
 <20261222-meson-flip-fixes-v1-7-888a015f0f3c@baylibre.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 20:39:57 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/meson: meson_crtc_free_irq() skips vblank stop when
  hw_active is false
- [Low] drm/meson: zero-CRTC commits bypass removal check in
  meson_atomic_commit()
--

commit 628d200811abe00e4b4970175b24c933bab8e4f6
Author: Guillaume La Roque <glaroque@baylibre.com>

drm/meson: serialize commit programming with IRQ removal

This commit serializes atomic commit tail programming with vsync IRQ
removal using a per-CRTC mutex, rejects new commits with -ENODEV once the
IRQ is removed, and frees the IRQ on both unbind and shutdown via a devm
action.

> diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/m=
eson_crtc.c
> index 6cd0b9eed6c86..6f2d933322735 100644
> --- a/drivers/gpu/drm/meson/meson_crtc.c
> +++ b/drivers/gpu/drm/meson/meson_crtc.c

[ ... ]

> +void meson_crtc_free_irq(void *data)
> +{
> +	struct meson_drm *priv =3D data;
> +	struct meson_crtc *meson_crtc =3D to_meson_crtc(priv->crtc);
> +	void __iomem *vd =3D priv->io_base + meson_crtc->viu_offset;
> +
> +	mutex_lock(&meson_crtc->hw_lock);
> +	WRITE_ONCE(meson_crtc->irq_removed, true);
> +	if (meson_crtc->hw_active)
> +		meson_crtc_stop_vsync(priv->crtc);
> +	free_irq(priv->vsync_irq, priv->drm);

[Severity: High]
Can gating meson_crtc_stop_vsync() on hw_active cause a use-after-free on
priv after unbind?

When the CRTC has never been enabled, hw_active is false and
drm_vblank_init() leaves vblank->inmodeset at 0, since the driver never
calls drm_crtc_vblank_reset().  Skipping meson_crtc_stop_vsync() leaves
vblank usable across free_irq() and devres teardown.

Because meson_drv_unbind() uses drm_dev_unregister() instead of
drm_dev_unplug(), an open DRM fd can still call DRM_IOCTL_WAIT_VBLANK after
priv is freed and priv->io_base is unmapped.  That reaches
meson_crtc_enable_vblank() -> meson_venc_enable_vsync(priv).

If a vblank ioctl ran before unbind or shutdown while hw_active was false,
this also leaves hardware VSYNC enabled across free_irq() and triggers a
warning in drm_vblank_init_release().

Calling meson_crtc_stop_vsync(priv->crtc) unconditionally in
meson_crtc_free_irq() (or calling drm_crtc_vblank_reset() during CRTC init)
would close both paths.

[ ... ]

> diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/me=
son_drv.c
> index dbf5c75b51687..620c47ed18bbf 100644
> --- a/drivers/gpu/drm/meson/meson_drv.c
> +++ b/drivers/gpu/drm/meson/meson_drv.c
> @@ -119,6 +119,9 @@ static int meson_atomic_commit(struct drm_device *dev,
> =20
>  	/* A running CRTC has one register cache and one pending event. */
>  	for_each_oldnew_crtc_in_state(state, crtc, old, new, i) {
> +		if (meson_crtc_is_removed(crtc))
> +			return -ENODEV;
> +
>  		if (!old->active || drm_atomic_crtc_needs_modeset(new) ||
>  		    !old->commit || completion_done(&old->commit->flip_done))
>  			continue;

[Severity: Low]
Do atomic commits with no CRTCs in state bypass the removal check here?

DRM atomic helpers allow commits that only touch unbound planes or
connectors, so for_each_oldnew_crtc_in_state() runs zero iterations.  After
meson_drv_stop(), such commits succeed instead of returning -ENODEV,
mutating unbound software state and queuing commit_work.

Checking meson_crtc_is_removed(crtc) with drm_for_each_crtc(crtc, dev)
before the state loop would catch these commits too.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-meson-flip=
-fixes-v1-0-888a015f0f3c@baylibre.com?part=3D7
