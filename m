Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D04BD606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=inzkIPjV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 443A010E36F;
	Fri, 18 Dec 2026 09:13:12 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0A39E10FDE6
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:13:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B08684390D
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:13:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83C451F000DB;
 Fri, 18 Dec 2026 09:13:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797585185;
 bh=cztsKaLPcHI3uS5+vmhnt0FXbvfgEBJK2WP3W/WYTjo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=inzkIPjVwj8fqmGkZGz2McPugOSPHvbKU/LFvN6zG2A1eKb1/zktuSDWQBHHK+Kcf
 a5NxKDdfWCMqJzygF6Itmndzl4i8OH/j3+w0Yfr10ZxX1O1q6De8bZW5yRkFGPNgC4
 D2vn0BoItgGIdOVoEr/nZUvllswBYmso8BDmK/gZ7ZM9d3pg8CDkABbU8yYh1VnBYg
 F+T1ttK8CNUZAa+TX9u2IgGUO+M/Va1viaGiKt54Bsup7xg5lMLewygnS6PzNZqzCK
 AY9IePIbS7IW0BjR4XzaD/PkuSLgLOQ36GL5QIyvISgqxi3TXqiu2n9Hd9szIIhCBd
 AywaaYtcvzCjA==
Message-ID: <sashiko-outbox-277119@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 07/29] drm/atomic_sro: Provide helpers to implement
 hardware state readout
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-drm-state-readout-v12-7-fa96143f4e5b@kernel.org>
References: <20261218-drm-state-readout-v12-0-fa96143f4e5b@kernel.org>
 <20261218-drm-state-readout-v12-7-fa96143f4e5b@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:13:05 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] drm/atomic_sro: drm_atomic_helper_sro_readout_state() ignores
  NULL install hook
- [Medium] drm/atomic_sro: unbound connectors keep DRM_MODE_DPMS_ON on
  install
- [Medium] drm/atomic_sro: crtc->mode copied after
  atomic_sro_install_state()
- [Low] drm/atomic_sro: commit message and docs invert
  atomic_sro_install_state() order
- [Low] drm/atomic_sro: missing string_choices.h include for
  str_enabled_disabled()
- [Low] drm/atomic_sro: single-pass encoder link update clobbers
  encoder->crtc
--

commit f83197685915dcb3da03dccfb737b0f131074db3
Author: Maxime Ripard <mripard@kernel.org>

drm/atomic_sro: Provide helpers to implement hardware state readout

This patch adds default DRM atomic state readout (SRO) helpers to build,
check, and install hardware-readout KMS object states, along with a helper
to wrap firmware-allocated DMA framebuffers in a non-mappable GEM object.

> Provide drm_atomic_helper_sro_install_state(), a default
> &drm_mode_config_helper_funcs.atomic_sro_install_state implementation
> that resets the vblank state of the CRTCs, calls the
> atomic_sro_install_state hook of each object, and replaces the state of
> the object with the one that was read out.

[Severity: Low]
Does this invert the order in drm_atomic_helper_sro_install_state()?  The
implementation destroys the old state and assigns obj->state before
calling the per-object atomic_sro_install_state() hook, matching the
vtable documentation in drm_modeset_helper_vtables.h.  The overview
comment in drivers/gpu/drm/drm_atomic_state_readout.c has the same
inversion ("Before doing so").

> diff --git a/drivers/gpu/drm/drm_atomic_state_readout_helper.c b/drivers/=
gpu/drm/drm_atomic_state_readout_helper.c
> new file mode 100644
> index 0000000000000..1f88afa048a0e
> --- /dev/null
> +++ b/drivers/gpu/drm/drm_atomic_state_readout_helper.c

[ ... ]

> +		if (crtc_state->enable !=3D !!crtc_state->connector_mask) {
> +			drm_warn(dev, "[CRTC:%d:%s] Read out as %s with connector mask %x\n",
> +				 crtc->base.id, crtc->name,
> +				 str_enabled_disabled(crtc_state->enable),
> +				 crtc_state->connector_mask);
> +			return -EINVAL;
> +		}

[Severity: Low]
Should this file include <linux/string_choices.h> for
str_enabled_disabled()?  Currently it relies on a transitive include.

[ ... ]

> +	if (funcs->atomic_sro_install_state)
> +		funcs->atomic_sro_install_state(state);
> +
> +	drm_atomic_sro_state_free(state);
> +
> +	return 0;
> +}

[Severity: Medium]
If a driver omits helper_private->atomic_sro_install_state, can this free
every read-out state and still return 0?  drm_atomic_sro_can_readout()
only checks atomic_sro_build_state, and a 0 return causes
drm_mode_config_create_initial_state() to skip the fallback
drm_mode_config_create_state(), leaving crtc->state and the other object
states NULL for a later NULL pointer dereference.  Checking
atomic_sro_install_state in drm_atomic_sro_can_readout() or returning a
negative error here would let the fallback path run.

[ ... ]

> +		if (drm_dev_has_vblank(dev)) {
> +			drm_crtc_vblank_reset(crtc);
> +
> +			if (crtc_state->enable)
> +				drm_calc_timestamping_constants(crtc,
> +								&crtc_state->adjusted_mode);
> +		}
> +
> +		if (crtc_funcs->atomic_sro_install_state)
> +			crtc_funcs->atomic_sro_install_state(crtc, crtc_state);
> +
> +		drm_mode_copy(&crtc->mode, &crtc_state->mode);
> +		crtc->enabled =3D crtc_state->enable;

[Severity: Medium]
Should crtc->mode and crtc->enabled be updated before calling
crtc_funcs->atomic_sro_install_state()?  When a driver using
DRM_CRTC_VBLANK_TIMER_FUNCS calls drm_crtc_vblank_on() from that hook
with drm.vblankoffdelay=3D0, drm_crtc_vblank_start_timer() recomputes the
timestamping constants from the still-zeroed crtc->mode.  That resets
vblank->framedur_ns to 0 and starts a 0-ns hrtimer that stops
immediately while vblank->enabled remains true, stalling later vblank
waits.

[ ... ]

> +		if (conn->encoder) {
> +			conn->encoder->crtc =3D NULL;
> +			conn->encoder =3D NULL;
> +		}
> +
> +		if (conn_state->crtc && conn_state->best_encoder) {
> +			conn->encoder =3D conn_state->best_encoder;
> +			conn->encoder->crtc =3D conn_state->crtc;
> +		}

[Severity: Low]
Can updating conn->encoder and encoder->crtc in a single pass clobber a
newly assigned encoder->crtc?  If an existing state is replaced and an
encoder moves from a higher-indexed connector to a lower-indexed one,
the later iteration clears encoder->crtc back to NULL, triggering
WARN_ON(!connector->encoder->crtc) in
drm_atomic_helper_update_legacy_modeset_state() on the next modeset.
Clearing existing links in a first pass before assigning new ones avoids
this.

> +
> +		/*
> +		 * The CRTCs are installed first, so the CRTC state
> +		 * already reflects whether its atomic_sro_install_state
> +		 * hook took it over.
> +		 */
> +		if (conn_state->crtc && conn_state->crtc->state)
> +			conn->dpms =3D conn_state->crtc->state->active ?
> +				DRM_MODE_DPMS_ON : DRM_MODE_DPMS_OFF;

[Severity: Medium]
Does this leave conn->dpms set to DRM_MODE_DPMS_ON (0) for unbound
connectors?  Zero-allocated connectors start with conn->dpms =3D=3D 0
because drm_connector_init_only() does not initialize it, so without an
else branch setting DRM_MODE_DPMS_OFF, unused connectors report On in
sysfs dpms_show() and through the DPMS connector property until a later
modeset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-drm-state-=
readout-v12-0-fa96143f4e5b@kernel.org?part=3D7
