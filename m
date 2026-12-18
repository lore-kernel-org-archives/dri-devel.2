Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF442606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:57:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QB9dvRxd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 54A3010E47D;
	Fri, 18 Dec 2026 08:57:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F314910E713
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:57:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 18B7060CCB
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:57:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2AEC1F000DA;
 Fri, 18 Dec 2026 08:57:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797584248;
 bh=U9o/iTpS3eB7Vfid59Q16+nb9QxjhV9RdJa85nNvYzs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=QB9dvRxd+XxKTkx6VBuWnQU2K39Tri2oHFzmEXE23my6hmx99jozEJi97FW52QQ8U
 tczuFKcVLtueL9pR6M2MoEwtBYT0uNxLa/Bbc1Cmp38AyjF62MaNhFdx/Ln279ewO+
 wX/xKT70tyXizdAzgLlniBrnBdkZ++f555rlD6R/7inUfDddcOIlYdBLjcUjtcAoWL
 hAf2+hRPH8EWHnzUl60jsod8NLzt6CxLabguXtRTdaXDgzJItxfzQrCyjg0sSzXsPR
 E2Xc7UJSCl8cmkEB0eAlj2tQe1DPRkkopohniZ4Bwk2S8p+pndquIWwO47WJYl+ECF
 iGiN4Vh6A5WIw==
Message-ID: <sashiko-outbox-277078@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 03/29] drm/atomic_sro: Add atomic state readout
 infrastructure
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-drm-state-readout-v12-3-fa96143f4e5b@kernel.org>
References: <20261218-drm-state-readout-v12-0-fa96143f4e5b@kernel.org>
 <20261218-drm-state-readout-v12-3-fa96143f4e5b@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 08:57:28 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/atomic_sro: drm_atomic_sro_can_readout() misorders
  mode_config.funcs check
- [Medium] drm/atomic_sro: drm_atomic_sro_can_readout() omits
  atomic_sro_install_state
- [Low] drm/atomic_sro: commit message contradicts
  atomic_sro_install_state timing
- [Low] drm/atomic_sro: unused drm_vblank.h include in
  drm_atomic_state_readout.c
- [Low] drm/atomic_sro: missing locking and post-commit contracts in SRO
  hook docs
--

commit 36cf8e35d60f5c79cbeeb5e44ec7efabd7068eb5
Author: Maxime Ripard <mripard@kernel.org>

drm/atomic_sro: Add atomic state readout infrastructure

This commit introduces the atomic_sro_readout_state and
atomic_sro_install_state callbacks across the KMS object, mode_config, and
helper vtables, and adds drm_atomic_sro_can_readout() to verify that a devi=
ce
implements the required readout hooks.

> drm_private_state_funcs. The latter is called before the state of an
> object is replaced, so that drivers can acquire the resources needed to
> keep the hardware state active.

[Severity: Low]
Should this say "after" instead of "before"?  The kernel-doc for
drm_mode_config_helper_funcs.atomic_sro_install_state and the per-object
atomic_sro_install_state hooks all state that the hook is called right after
the object's state has been replaced.

> diff --git a/drivers/gpu/drm/drm_atomic_state_readout.c b/drivers/gpu/drm=
/drm_atomic_state_readout.c
> index 8ad04aaa99003..5a320f6452874 100644
> --- a/drivers/gpu/drm/drm_atomic_state_readout.c
> +++ b/drivers/gpu/drm/drm_atomic_state_readout.c
> @@ -6,8 +6,10 @@
>  #include <drm/drm_connector.h>
>  #include <drm/drm_crtc.h>
>  #include <drm/drm_drv.h>
> +#include <drm/drm_modeset_helper_vtables.h>
>  #include <drm/drm_plane.h>
>  #include <drm/drm_print.h>
> +#include <drm/drm_vblank.h>

[Severity: Low]
Is <drm/drm_vblank.h> needed here?  Nothing in drm_atomic_state_readout.c
uses any symbol from it.

[ ... ]

> @@ -34,6 +36,63 @@ module_param_cb_unsafe(atomic_readout, &drm_atomic_sro=
_status_ops,
>  MODULE_PARM_DESC(atomic_readout,
>  		 "Enable Hardware State Readout (0 =3D disabled, 1 =3D enabled, 2 =3D =
ignore missing compares, 3 =3D ignore missing readouts and compares, defaul=
t =3D 1)");
> =20
> +static bool drm_atomic_sro_can_readout(struct drm_device *dev)
> +{
> +	struct drm_crtc *crtc;
> +	struct drm_plane *plane;
> +	struct drm_connector *connector;
> +	struct drm_private_obj *privobj;
> +	struct drm_connector_list_iter conn_iter;
> +
> +	if (!dev->mode_config.helper_private ||
> +	    !dev->mode_config.helper_private->atomic_sro_build_state)
> +		return false;

[Severity: Medium]
Should this also check
dev->mode_config.helper_private->atomic_sro_install_state?

include/drm/drm_modeset_helper_vtables.h documents atomic_sro_install_state
as mandatory for drivers implementing SRO because read-out states are dropp=
ed
without it.  If a driver leaves it unset, drm_atomic_sro_device_can_readout=
()
still returns true, so state readout can silently discard the read-out stat=
es
instead of falling back to regular state initialization.

> +
> +	if (drm_atomic_sro_status =3D=3D DRM_ATOMIC_SRO_SKIP_MISSING_READOUT)
> +		return true;
> +
> +	if (!dev->mode_config.funcs->atomic_sro_readout_state)
> +		return false;

[Severity: Medium]
Can returning early on DRM_ATOMIC_SRO_SKIP_MISSING_READOUT report SRO suppo=
rt
when dev->mode_config.funcs->atomic_sro_readout_state is NULL?  That
parameter is meant to skip individual KMS objects missing a readout hook, n=
ot
bypass the top-level device readout entry point.

Also, dev->mode_config.funcs is dereferenced here without a NULL check, even
though drm_drv_uses_atomic_modeset() can return true via DRIVER_ATOMIC when
dev->mode_config.funcs is NULL.  Checking !dev->mode_config.funcs ||
!dev->mode_config.funcs->atomic_sro_readout_state before the
DRM_ATOMIC_SRO_SKIP_MISSING_READOUT check handles both.

[ ... ]

> diff --git a/include/drm/drm_atomic.h b/include/drm/drm_atomic.h
> index 6babffaa77337..65c7b488ae585 100644
> --- a/include/drm/drm_atomic.h
> +++ b/include/drm/drm_atomic.h
> @@ -314,6 +314,55 @@ struct drm_private_state_funcs {
>  	void (*atomic_destroy_state)(struct drm_private_obj *obj,
>  				     struct drm_private_state *state);
> =20
> +	/**
> +	 * @atomic_sro_readout_state:
> +	 *
> +	 * Initializes @obj_state to reflect the current hardware state
> +	 * of the private object.
> +	 *
> +	 * It is meant to be used by drivers that want to implement
> +	 * flicker-free boot (also called fastboot by i915) and allows
> +	 * to initialize the atomic state from the hardware state left
> +	 * by the firmware.
> +	 *
> +	 * It is used at initialization time, so drivers must make sure
> +	 * that the power state is sensible when accessing the hardware.

[ ... ]

> +	int (*atomic_sro_readout_state)(struct drm_private_obj *obj,
> +					struct drm_atomic_sro_state *state,
> +					struct drm_private_state *obj_state);
> +
> +	/**
> +	 * @atomic_sro_install_state:
> +	 *
> +	 * This optional hook is called right after a state read out
> +	 * from hardware has been installed as the private object's
> +	 * current state.
> +	 *
> +	 * It allows drivers to acquire the resources needed to keep
> +	 * the current hardware state active, such as power domains,
> +	 * clocks, or interrupts.
> +	 *
> +	 * This hook cannot fail. It is called by the
> +	 * &drm_mode_config_helper_funcs.atomic_sro_install_state
> +	 * implementation, which is part of the hardware state readout
> +	 * initialization sequence.
> +	 */
> +	void (*atomic_sro_install_state)(struct drm_private_obj *obj,
> +					 struct drm_private_state *obj_state);

[Severity: Low]
Should the kernel-doc for atomic_sro_readout_state here (and in
drm_bridge_funcs, drm_connector_funcs, drm_crtc_funcs, and drm_plane_funcs)
also document post-commit invocation and its locking restrictions?
drm_mode_config_helper_funcs.atomic_sro_build_state states that readout hoo=
ks
are called both at initialization time with all modeset locks held and after
blocking commits with only the locks of objects in commit held, so hooks mu=
st
not access the state of objects outside the commit.

Similarly, the kernel-doc for atomic_sro_install_state here (as well as in
drm_connector_funcs, drm_crtc_funcs, and drm_plane_funcs) and
drm_mode_config_funcs.atomic_sro_readout_state does not mention that the
caller holds all modeset locks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-drm-state-=
readout-v12-0-fa96143f4e5b@kernel.org?part=3D3
