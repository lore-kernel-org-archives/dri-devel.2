Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0482606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:05:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fygKeIaV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2BD8D10F125;
	Fri, 18 Dec 2026 09:05:23 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D057110F125
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:05:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B099662333
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:05:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57C2B1F008B0;
 Fri, 18 Dec 2026 09:05:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797584715;
 bh=cCKzhBsCYopOwdo2sWGFCSDL68IB+55Ifem8/+yl/g0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fygKeIaVF8abJ6u8i4sI+FmJKgd9BAHsTGrctJXgABiIc5f/NeS9JR/NeZTBnexg6
 /HWBigCywHMjHeZqhz47/WdBxsCiaM/vX/CZqkLAGvb6ylhopCMwDYTvyReYyq87EW
 H27CXgE5Vi+fUaapOefS2h1A8GPFilwPLk20Im3auOHw54/Nv3ygUYBCKv0P2Hzwgf
 9mpl+JJztra3eyIuBpVRUqHXRbFNB78iJEhXHi2Y5kdTrVMS98mUtLo+b5Xr34RRTi
 W+VDzVUC16WX0o9otrDB6M4v/ZPe5l3yuGmT2XreIgJmZ59ZhSDFrTFVLtQW8xXz6r
 2hACRKyvGPLoQ==
Message-ID: <sashiko-outbox-277089@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 09/29] drm/modeset-helper: Add
 drm_mode_config_helper_hw_reset()
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-drm-state-readout-v12-9-fa96143f4e5b@kernel.org>
References: <20261218-drm-state-readout-v12-0-fa96143f4e5b@kernel.org>
 <20261218-drm-state-readout-v12-9-fa96143f4e5b@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:05:14 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/modeset-helper: hw_reset docs omit that encoders are skipped
- [Low] drm/modeset-helper: missing locking docs for
  drm_mode_config_helper_hw_reset()
--

commit f717cb5a5467b1c2e447992d0a1f59d502d7f8bb
Author: Maxime Ripard <mripard@kernel.org>

drm/modeset-helper: Add drm_mode_config_helper_hw_reset()

This commit adds drm_mode_config_helper_hw_reset() as a default
implementation of drm_mode_config_funcs.hw_reset and documents it in
drm_mode_config.h.

> diff --git a/drivers/gpu/drm/drm_modeset_helper.c b/drivers/gpu/drm/drm_m=
odeset_helper.c
> index cca623eb23e53..1a49ab8a0e415 100644
> --- a/drivers/gpu/drm/drm_modeset_helper.c
> +++ b/drivers/gpu/drm/drm_modeset_helper.c
> @@ -262,3 +262,34 @@ int drm_mode_config_helper_resume(struct drm_device =
*dev)
>  	return ret;
>  }
>  EXPORT_SYMBOL(drm_mode_config_helper_resume);
> +
> +/**
> + * drm_mode_config_helper_hw_reset - default &drm_mode_config_funcs.hw_r=
eset implementation
> + * @dev: DRM device
> + *
> + * Resets all KMS objects that provide a hardware reset hook to a
> + * known-good state, without touching the software state.
> + *
> + * Drivers can assign this function as their
> + * &drm_mode_config_funcs.hw_reset implementation.
> + */
> +void drm_mode_config_helper_hw_reset(struct drm_device *dev)
> +{
> +	struct drm_crtc *crtc;
> +
> +	drm_for_each_crtc(crtc, dev) {
> +		const struct drm_crtc_helper_funcs *helper_funcs =3D
> +			crtc->helper_private;
> +
> +		if (helper_funcs && helper_funcs->hw_reset)
> +			helper_funcs->hw_reset(crtc);
> +	}
> +
> +	/*
> +	 * TODO: Reset encoders once the semantics of
> +	 * encoder->funcs->reset have been clarified. Some drivers
> +	 * (e.g. i915) reset both hardware and software state, while
> +	 * others (e.g. loongson) only reset hardware registers.
> +	 */
> +}
> +EXPORT_SYMBOL(drm_mode_config_helper_hw_reset);

[Severity: Low]
Should drm_mode_config_helper_hw_reset() document its locking
requirements and assert them with drm_modeset_lock_assert_held()?

Unlike drm_atomic_helper_sro_readout_state(), this exported helper does
not document that callers must hold all modeset locks, and does not check
drm_modeset_lock_assert_held(&crtc->mutex) before calling
helper_funcs->hw_reset(crtc).

drm_crtc_helper_funcs.hw_reset in include/drm/drm_modeset_helper_vtables.h
also still states only that drm_mode_config_reset() calls it, without
noting that drm_mode_config_helper_hw_reset() invokes it with all modeset
locks held and before software state is created.

> diff --git a/include/drm/drm_mode_config.h b/include/drm/drm_mode_config.h
> index 9bf38632cff97..0ae8598631989 100644
> --- a/include/drm/drm_mode_config.h
> +++ b/include/drm/drm_mode_config.h
> @@ -136,6 +136,11 @@ struct drm_mode_config_funcs {
>  	 * state is created should implement this hook, whether they
>  	 * implement state readout or not.
>  	 *
> +	 * drm_mode_config_helper_hw_reset() resets all the objects
> +	 * that require it, and can be used as the implementation of
> +	 * this hook, or called from it once the device specific reset
> +	 * is done.
> +	 *
>  	 * This hook is optional. If not provided, the fallback path
>  	 * will create software state without resetting the hardware
>  	 * first.

[Severity: Low]
Is it accurate for this documentation (and the kernel-doc for
drm_mode_config_helper_hw_reset()) to say that all objects requiring a
reset are handled, when encoders are currently skipped?

The paragraph above names both drm_crtc_helper_funcs.hw_reset and
drm_encoder_funcs.reset, while drm_mode_config_helper_hw_reset() only
iterates over CRTCs and leaves encoders in an internal comment.

A driver migrating from drm_mode_config_reset() that relies on
encoder->funcs->reset for hardware register setup (such as loongson's
ls7a1000_pipe0_encoder_reset()) would silently skip encoder reset if it
adopts this helper based on the documented contract.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-drm-state-=
readout-v12-0-fa96143f4e5b@kernel.org?part=3D9
