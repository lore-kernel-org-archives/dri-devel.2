Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C57606A327
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:16:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=caiCl881
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0B52C10E667;
	Fri, 11 Dec 2026 17:16:38 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1712510E667
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 17:16:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C0579400AD
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 17:16:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 921E21F01563;
 Fri, 11 Dec 2026 17:16:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797009390;
 bh=bp6ybYNIQtqE6mowyxzpruKUq6wsRT7Bmkg/DtS68EI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=caiCl881dGjWw2s6vKL+Bns68MhGl/HMszklpTYSwGJxI9jtdjJow9MeWgI2ZXFfJ
 qrNCU6L//i+7Qgth5y8xyhmgWbWEwz9r6AifMCIGFBQtvdGc1o4oIBLPbZB5eMjvzx
 cXejpDiUIHCgOZ2metW4m/pn6r64S8xBALTLFc7177o7MgF2bCGIeKzn4gIoCWq/Tq
 kXCrV9EOi8dSIsWHKtZKaH9RYj3FvCupFujvaRFZ0QtLikaWXc9o2ANcv/bNGqyrEl
 ovIJXSLbxsIdjJbcxA8TlMXzaEu04hxI0p/e4EEbjRnuNJbKGO3sfQyxZded34AHTD
 sDXr+rSkjvaVA==
Message-ID: <sashiko-outbox-264090@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 07/30] drm/atomic_sro: Provide helpers to implement
 hardware state readout
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211-drm-state-readout-v11-7-7f0b26824fa4@kernel.org>
References: <20261211-drm-state-readout-v11-0-7f0b26824fa4@kernel.org>
 <20261211-drm-state-readout-v11-7-7f0b26824fa4@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 17:16:30 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/atomic_sro: missing drm_calc_timestamping_constants() on
  state install
- [Medium] drm/atomic_sro: legacy modeset fields not synced on state
  install
- [Medium] drm/atomic_sro: atomic_sro_install_state() runs before
  setting crtc->state
- [Low] drm/atomic_sro: unguarded state dump in
  drm_atomic_helper_sro_build_state()
--

commit 0fa3fd4765a0484c9d4f22e7b288ce89e990a4ec
Author: Maxime Ripard <mripard@kernel.org>

drm/atomic_sro: Provide helpers to implement hardware state readout

This commit adds helpers to build and install a hardware readout state
across KMS objects, along with a helper to create a DMA GEM object for
firmware-allocated framebuffers.

> diff --git a/drivers/gpu/drm/drm_atomic_state_readout_helper.c b/drivers/=
gpu/drm/drm_atomic_state_readout_helper.c
> new file mode 100644
> index 0000000000000..11d4ba46d40da
> --- /dev/null
> +++ b/drivers/gpu/drm/drm_atomic_state_readout_helper.c
> @@ -0,0 +1,1072 @@

[ ... ]

> +struct drm_atomic_sro_state *
> +drm_atomic_helper_sro_build_state(struct drm_device *dev,
> +				  struct drm_atomic_commit *commit)
> +{
> +	struct drm_atomic_sro_state *state;
> +	struct drm_printer p =3D drm_dbg_printer(dev, DRM_UT_ATOMIC, NULL);

[ ... ]

> +	drm_atomic_sro_state_print(state, &p);

[Severity: Low]
Should drm_atomic_sro_state_print() be gated on
drm_debug_enabled(DRM_UT_ATOMIC), like drm_atomic_commit() does?

Because atomic_sro_build_state() runs after every blocking commit as well
as at init, calling drm_atomic_sro_state_print() unconditionally walks
every KMS object and invokes driver atomic_print_state() callbacks only
to discard the output when DRM_UT_ATOMIC is disabled.

[ ... ]

> +void drm_atomic_helper_sro_install_state(struct drm_atomic_sro_state *st=
ate)

[Severity: Medium]
Does drm_atomic_helper_sro_install_state() leave legacy modeset fields
out of sync with the installed readout state?

Normal atomic modesets call drm_atomic_helper_update_legacy_modeset_state()
to update connector->encoder, connector->dpms, encoder->crtc, crtc->mode,
crtc->enabled, crtc->x, and crtc->y, which SRO skips when avoiding the
initial modeset.

Until a full modeset runs, sysfs enabled_show() reports active connectors
as disabled, drm_atomic_connector_commit_dpms() can short-circuit DPMS
transitions, and drm_crtc_vblank_start_timer() passes a zeroed crtc->mode
to drm_calc_timestamping_constants().

[ ... ]

> +		if (drm_dev_has_vblank(crtc->dev))
> +			drm_crtc_vblank_reset(crtc);

[Severity: Medium]
Should this call drm_calc_timestamping_constants() for enabled CRTCs
before invoking atomic_sro_install_state()?

Because SRO skips the initial modeset, vblank->hwmode, framedur_ns, and
linedur_ns stay zero.

When atomic_sro_install_state() calls drm_crtc_vblank_on(),
drm_crtc_vblank_helper_get_vblank_timestamp_internal() hits
drm_WARN_ON_ONCE() on mode->crtc_clock =3D=3D 0, and
drm_crtc_next_vblank_start() fails with -EINVAL until a full modeset runs.

> +
> +		if (crtc_funcs->atomic_sro_install_state)
> +			crtc_funcs->atomic_sro_install_state(crtc, crtc_state);
> +
> +		if (crtc->state)
> +			crtc_funcs->atomic_destroy_state(crtc, crtc->state);
> +
> +		crtc->state =3D crtc_state;

[Severity: Medium]
Can calling atomic_sro_install_state() before assigning crtc->state cause
a NULL pointer dereference in vblank callbacks?

During initial state readout, crtc->state is still NULL when
atomic_sro_install_state() calls drm_crtc_vblank_on(crtc).  That
synchronously invokes driver vblank callbacks such as
get_scanout_position() and, when offdelay_ms is 0, enable_vblank().

Drivers like vc4 (vc4_crtc_get_scanout_position()) and stm/ltdc
(ltdc_crtc_enable_vblank()) unconditionally dereference crtc->state in
those callbacks.  Destroying the old state and setting crtc->state before
calling atomic_sro_install_state() would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-drm-state-=
readout-v11-0-7f0b26824fa4@kernel.org?part=3D7
