Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9CC4606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g5ecp5rb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1888210EE62;
	Fri, 11 Dec 2026 17:28:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 802C010EE62
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 17:28:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BB14162564
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 17:28:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EDEC1F01562;
 Fri, 11 Dec 2026 17:28:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797010111;
 bh=jM14nLPSNTNs7OJS028phQXKbqtSm1QRCrKbciDTud0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=g5ecp5rbZXLxiKY4Lky8BnJLiGsM07CE5smhZbTiewFAQRZp15hGSrO947DSV8Dnq
 G7sseGhUeR6uS/H3N6KeNY0rqzyp1CKu9zCdFUJVtouYTrCjAYTzmUmb/13jf9+zl9
 DlMaYh40E/Ij/CU+YgahF7xU/C5kc/dlG6JFFdfBqPSZ4aKMkhIAC46PfPwEn0XiqS
 q5fQn1SbEyp1PxmeWVkXJVzvdNtGc0GKzAAihsY0Ee8pfXKPEn4ZJeTa8+tPvD+qo8
 6bzkr4QNLxXL6fi6MCTcwgC9b5hwa1rP9kc5SsW1yjmMuAyc39N0I+ywtoFYF934dN
 8C9XxPdCEsIFg==
Message-ID: <sashiko-outbox-264124@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 08/30] drm/mode-config: Introduce hw_reset hook
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211-drm-state-readout-v11-8-7f0b26824fa4@kernel.org>
References: <20261211-drm-state-readout-v11-0-7f0b26824fa4@kernel.org>
 <20261211-drm-state-readout-v11-8-7f0b26824fa4@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 17:28:31 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/mode-config: undocumented locking contract for new
  hw_reset() hook
- [Low] drm/mode-config: hw_reset doc and commit message contradict
  drm_mode_config_reset()
--

commit b110fd1c1239b6d8bbda17dd4af5f906376f1f8d
Author: Maxime Ripard <mripard@kernel.org>

drm/mode-config: Introduce hw_reset hook

This commit adds an optional hw_reset() hook to struct
drm_mode_config_funcs and invokes it in
drm_mode_config_create_initial_state() before creating pristine software
state when hardware state readout is unsupported or fails.

> diff --git a/include/drm/drm_mode_config.h b/include/drm/drm_mode_config.h
> index e1124b314524a..42d37f4aba840 100644
> --- a/include/drm/drm_mode_config.h
> +++ b/include/drm/drm_mode_config.h
> @@ -109,6 +109,38 @@ struct drm_mode_config_funcs {
>  	enum drm_mode_status (*mode_valid)(struct drm_device *dev,
>  					   const struct drm_display_mode *mode);
> =20
> +	/**
> +	 * @hw_reset:
> +	 *
> +	 * Optional hook for device-specific hardware reset.
> +	 *
> +	 * Unlike drm_mode_config_reset(), which both resets hardware
> +	 * and creates new software state through per-object .reset
> +	 * callbacks, this hook only resets the hardware to a known good
> +	 * state without touching the software state at all.
> +	 *

[ ... ]

> +	 * Drivers that implement state readout and need a hardware
> +	 * reset on the fallback path should implement this hook.
> +	 * Drivers that don't implement state readout at all can keep
> +	 * using drm_mode_config_reset() instead.

[Severity: Low]
Does this description (and the commit message) still match how
drm_mode_config_reset() works?

Plane, CRTC, and connector .reset callbacks have already been removed,
leaving only drm_encoder_funcs.reset (which has no atomic state).
drm_mode_config_reset() already uses atomic_create_state and separates
CRTC hardware reset into drm_crtc_helper_funcs.hw_reset().

Advising drivers without state readout to keep using
drm_mode_config_reset() also contradicts drm_atomic.c and
drm_mode_config.c, where drm_mode_config_create_initial_state() is the
probe-time init helper and drm_mode_config_reset() skips drm_private_obj.

> +	 *
> +	 * This hook is optional. If not provided, the fallback path
> +	 * will create software state without resetting the hardware
> +	 * first.
> +	 */
> +	void (*hw_reset)(struct drm_device *dev);

[Severity: Low]
Should the hw_reset kernel-doc document its locking contract and calling
context?

drm_mode_config_create_initial_state() calls hw_reset() inside
DRM_MODESET_LOCK_ALL_BEGIN() with all modeset locks held and no
drm_modeset_acquire_ctx passed, unlike drm_mode_config_reset() and
drm_crtc_helper_funcs.hw_reset().

A driver reusing reset helpers that take modeset locks will self-deadlock,
and taking dev->mode_config.mutex on an atomic driver inverts the lock
order against crtc_ww_class.

It would also help to update the locking paragraph in
drm_mode_config_create_initial_state() to mention hw_reset(), and to note
that hw_reset() runs before drm_mode_config_create_state(), while object
state pointers are still NULL and drm_crtc_vblank_reset() has not run.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-drm-state-=
readout-v11-0-7f0b26824fa4@kernel.org?part=3D8
