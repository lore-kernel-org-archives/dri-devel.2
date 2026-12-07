Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B9F606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 11:34:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ndXEjQYL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7A3FA10E812;
	Mon,  7 Dec 2026 11:34:06 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 43DFC10E812
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 11:34:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5478360154;
 Mon,  7 Dec 2026 11:33:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEC6A1F00936;
 Mon,  7 Dec 2026 11:33:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796643239;
 bh=eemERN5bgNutj495kjIG4yn5uJCF9J1h9YsXCkTV/AE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ndXEjQYLZ2kfZT/+zo61GqnvmQ+niJT/WQmvzmLFrz5joNPOKS0RziEISTmnuY2Qq
 PmnN7lxjxjX5E7MdRnwydT9LD2XusFNMATzXYlurLMaJ4xWosDRvElvwlNHVEa/cJA
 01uD7uIAx4w7u7aRkKvBLjjifmpDreKo5PZXasIaKpkuo3rBR5KufK4JN4rgIfCBWn
 f6oAEX45pvEybvvSOMJbYy7X867lQOymoVNoX8hiGzgSm/tGykrAygxiAcKIJXttL7
 FWBYEuLuD/zTzKC9g06Y3sNFq2R7fjrTcB/z9MS2bZF/yNWCpR44WaZ3RSiXeP4BN3
 +j2NoHm1v0LHQ==
Message-ID: <sashiko-outbox-253912@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 05/21] drm/bridge: analogix_dp: Take a runtime PM
 reference in bridge detect
To: "Damon Ding" <damon.ding@rock-chips.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261207110112.2487420-6-damon.ding@rock-chips.com>
References: <20261207110112.2487420-1-damon.ding@rock-chips.com>
 <20261207110112.2487420-6-damon.ding@rock-chips.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:33:58 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/bridge: analogix_dp: runtime PM in detect breaks exynos_dp
  pipe clock
--

commit 8f7962bdc39a5d6eade2f26297e2d2cd516afa55
Author: Damon Ding <damon.ding@rock-chips.com>

drm/bridge: analogix_dp: Take a runtime PM reference in bridge detect

This commit wraps the HPD check in analogix_dp_bridge_detect() with
pm_runtime_resume_and_get() and pm_runtime_put_autosuspend(), returning
connector_status_unknown if resuming the device fails.

> diff --git a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c b/drivers=
/gpu/drm/bridge/analogix/analogix_dp_core.c
> index ba80d4b37f3b4..6826db8b4435c 100644
> --- a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
> +++ b/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
> @@ -908,9 +908,14 @@ analogix_dp_bridge_detect(struct drm_bridge *bridge,=
 struct drm_connector *conne
>  	if (dp->force_connected_mode)
>  		return connector_status_connected;
> =20
> +	if (pm_runtime_resume_and_get(dp->dev) < 0)
> +		return connector_status_unknown;
> +
>  	if (!analogix_dp_detect_hpd(dp))
>  		status =3D connector_status_connected;
> =20
> +	pm_runtime_put_autosuspend(dp->dev);
> +
>  	return status;
>  }

[Severity: High]
Can resuming dp->dev in analogix_dp_bridge_detect() break the Exynos5 FIMD
DP pipe clock and leak its runtime PM reference?

On Exynos5 boards where dp->force_connected_mode is false, exynos_dp's
runtime PM callbacks toggle the FIMD DP pipe clock through
exynos_dp_crtc_clock_enable(), which gates fimd_dp_clock_enable() on the
legacy encoder->crtc pointer:

drivers/gpu/drm/exynos/exynos_dp.c:exynos_dp_crtc_clock_enable() {
    ...
	if (!encoder->crtc)
		return -EPERM;

	exynos_drm_pipe_clk_enable(to_exynos_crtc(encoder->crtc), enable);
    ...
}

When the display is off (encoder->crtc is NULL), analogix_dp_bridge_detect()
resumes dp->dev, exynos_dp_poweron() returns -EPERM without enabling
DP_MIE_CLKCON, and analogix_dp_resume() ignores the error and leaves dp->dev
active for the 100 ms autosuspend window.

If a modeset follows within 100 ms, analogix_dp_set_bridge() sees dp->dev
already active and skips exynos_dp_resume(), so analogix_dp_config_video()
times out waiting for the video stream clock.

On disable, if detect refreshes last_busy within 100 ms before
analogix_dp_bridge_disable(), pm_runtime_put_sync() defers suspend until
after drm_atomic_helper_commit_modeset_disables() clears encoder->crtc,
leaving DP_MIE_CLKCON enabled and leaking FIMD's runtime PM reference.

Running exynos_dp_crtc_clock_enable() from detect or deferred autosuspend
also races with non-blocking atomic disable clearing encoder->crtc without
modeset locks, since encoder->crtc is tested and reloaded without locking:

CPU0 (detect / pm_wq)       CPU1 (atomic_commit_tail)
exynos_dp_crtc_clock_enable()
  if (!encoder->crtc)
                            drm_atomic_helper_update_legacy_modeset_state()
                              connector->encoder->crtc =3D NULL
  exynos_drm_pipe_clk_enable(to_exynos_crtc(encoder->crtc), ...)
    <-- NULL pointer dereference

Because struct drm_crtc is at offset 0 of struct exynos_drm_crtc, passing
NULL into exynos_drm_pipe_clk_enable() dereferences crtc->pipe_clk.
Managing the FIMD pipe clock in bridge enable/disable rather than in
exynos_dp's runtime PM callbacks would avoid relying on encoder->crtc here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207110112.2487=
420-1-damon.ding@rock-chips.com?part=3D5
