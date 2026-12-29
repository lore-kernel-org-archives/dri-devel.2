Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F2A606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:38:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHwrnkpm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BBAC710F542;
	Tue, 29 Dec 2026 10:38:45 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C67B10F52F;
 Tue, 29 Dec 2026 10:38:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D1C826116A;
 Tue, 29 Dec 2026 10:38:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 631351F000D9;
 Tue, 29 Dec 2026 10:38:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798540718;
 bh=AYB2BfYOJrcX6WhBeS7cHbMITy2lDxedYqn17Rcrbvk=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=aHwrnkpmW6jT3TtIozL7zVmstM14l3PQQUpcRbmlNLxNuqWaHdUDy657IX5yeA6kf
 hqEwaC+LqiXQ3taMNNpGTdDhKX6rJFpJ2n0NRmb2wm0ryPjXhqv/YyA0DCwu9CwQ6D
 tr5PSdwFlm72PWtxvl0p3B5/dDCtqpHNV69i05R6amzDYL/n6fXiRGwL/eOlOnTfs8
 /4HrC/FP/zO2tJGGTJlXAsfePvxrPqtEFPmRmC5OGDJoN9jrmuUQK71ycLN2NTl+qi
 F2JFcb2/yu6lka0zODC7UWH+xttM3r/tRlXvvSB4Kk8zQleVPQona0etVZ/nwjgHqV
 x/tR4eR9LB5uQ==
Message-ID: <sashiko-outbox-291369@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 14/19] drm/i915/display: Keep the symbol TG Data M/N
 across fastsets
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v9-14-b7226080d648@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v9-0-b7226080d648@intel.com>
 <20261229-vlk-64036-dp-symbol-tg-v9-14-b7226080d648@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 10:38:38 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915/display: race writing dp_symbol_tg in
  intel_encoders_update_prepare()
--

commit b85306d58ec57b79448f2b7566c796a925cbc65a
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/display: Keep the symbol TG Data M/N across fastsets

This commit copies the symbol TG Data M/N arrays from old_crtc_state to
new_crtc_state in intel_encoders_update_prepare() for non-modeset commits,
keeping them in sync with the copied DPLL state.

> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/d=
rm/i915/display/intel_display.c
> index 04a29ad6d75ee..355a0f1de643d 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.c
> +++ b/drivers/gpu/drm/i915/display/intel_display.c
> @@ -1358,6 +1358,20 @@ static void intel_encoders_update_prepare(struct i=
ntel_atomic_state *state)
> =20
>  			new_crtc_state->intel_dpll =3D old_crtc_state->intel_dpll;
>  			new_crtc_state->dpll_hw_state =3D old_crtc_state->dpll_hw_state;
> +
> +			/*
> +			 * The symbol TG Data M/N depends on the SSC state of the
> +			 * active DPLL, so it needs to be kept in sync with it.
> +			 */
> +			if (old_crtc_state->dp_symbol_tg.enable &&
> +			    new_crtc_state->dp_symbol_tg.enable) {
> +				memcpy(new_crtc_state->dp_symbol_tg.data_m,
> +				       old_crtc_state->dp_symbol_tg.data_m,
> +				       sizeof(new_crtc_state->dp_symbol_tg.data_m));
> +				memcpy(new_crtc_state->dp_symbol_tg.data_n,
> +				       old_crtc_state->dp_symbol_tg.data_n,
> +				       sizeof(new_crtc_state->dp_symbol_tg.data_n));
> +			}

[Severity: Medium]
Can these memcpy() calls race with a concurrent atomic check reading
crtc->state?

For a non-blocking commit, intel_atomic_swap_state() publishes
new_crtc_state into crtc->state and the ioctl drops crtc->base.mutex before
the commit worker runs intel_encoders_update_prepare() without holding any
lock protecting new_crtc_state.

CPU0 (nonblock commit)                CPU1 (next atomic ioctl)
intel_atomic_commit()
  intel_atomic_swap_state()
  queue_work(..., &commit_work)
  drm_modeset_drop_locks()

kworker:
intel_atomic_commit_tail()
  intel_encoders_update_prepare()
    new_crtc_state->intel_dpll =3D ...
                                      drm_atomic_get_crtc_state()
                                        drm_modeset_lock(&crtc->mutex)
                                        intel_crtc_duplicate_state()
                                          kmemdup(crtc->state, ...)
                                        intel_atomic_check()
                                          xe3plpd_compute_tc_phy_dplls()
    memcpy(dp_symbol_tg.data_m, ...)
    memcpy(dp_symbol_tg.data_n, ...)
                                          intel_pipe_config_compare()
                                            <-- torn/stale data_m/data_n

A subsequent atomic ioctl, including DRM_MODE_ATOMIC_TEST_ONLY, acquires
crtc->base.mutex and duplicates and checks crtc->state without waiting for
the previous commit's hw_done.

This introduces a data race with possible torn reads across the four u64
Data M/N fields.  After a Type-C active-DPLL SSC transition,
xe3plpd_compute_tc_phy_dplls() can also observe the updated intel_dpll while
intel_crtc_check_fastset() -> intel_pipe_config_compare() reads stale or
partially copied data_m/data_n, spuriously rejecting the fastset and forcing
a full modeset or failing with -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-vlk-64036-=
dp-symbol-tg-v9-0-b7226080d648@intel.com?part=3D14
