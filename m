Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3920606A335
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h0vYh8Kj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 462EB10F6BA;
	Tue, 29 Dec 2026 15:08:42 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F3DB810F6B4;
 Tue, 29 Dec 2026 15:08:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 255726149D;
 Tue, 29 Dec 2026 15:08:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACE381F000DD;
 Tue, 29 Dec 2026 15:08:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798556914;
 bh=xI+Zo9RLjlAIC7wlPsmIwzx7JNiyrkfFbUJr2JTRduY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=h0vYh8KjD6jVyXerj96asukNWTDwnmfumZ4n9t+tPqC4gtN/nGXGQWSc7EWRljQiz
 mLtc6nfIWkPfAZapgGZJ6lShu1aSO726xrweEK7/SUxJVqQAzw4K8wDBbQdIKdmpKW
 h6XTgKF7mX8Fx2vIzBNC1MGlwiALsJC17NeEIce3PO7pivG6Yk8p2+cdnvvfaN3r+6
 fknUCEjQOk0E+wDCOVJbF27V7HXVacroxwuMkGAWXeKQraaZEQDGBqB5JJcNZ4D38C
 gMjh4zsKMxIoiHw1kEDFtGwvHd1/anf2OyO0nnlMJWthpgXrxiD++ZROa2NX+bwYfK
 jO8u5T6HNJT2Q==
Message-ID: <sashiko-outbox-291686@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 14/19] drm/i915/display: Keep the symbol TG Data M/N
 across fastsets
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v10-14-cdaa1f51f953@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v10-0-cdaa1f51f953@intel.com>
 <20261229-vlk-64036-dp-symbol-tg-v10-14-cdaa1f51f953@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 15:08:34 +0000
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

commit e9b701447d8b7e9be2fd796ab32d1e7457792ca7
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/display: Keep the symbol TG Data M/N across fastsets

This commit copies dp_symbol_tg.data_m and dp_symbol_tg.data_n from
old_crtc_state to new_crtc_state in intel_encoders_update_prepare() for
non-modeset commits, keeping them in sync with the active DPLL state.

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
>  		}
>  	}
>  }

[Severity: Medium]
Can these memcpy() calls race with a concurrent atomic ioctl reading
crtc->state?

For a non-blocking commit, intel_atomic_commit() publishes new_crtc_state
into crtc->state and drops crtc->base.mutex before the worker runs
intel_encoders_update_prepare().  A concurrent atomic ioctl acquires only
crtc->base.mutex and reads crtc->state without waiting for hw_done:

CPU0                                  CPU1
intel_atomic_commit_tail()
  intel_encoders_update_prepare()
    new_crtc_state->intel_dpll =3D ...
                                      drm_atomic_get_crtc_state()
                                        intel_crtc_duplicate_state()
    memcpy(...data_m, ...)                kmemdup(...)  <-- data race
    memcpy(...data_n, ...)
                                      intel_atomic_check()
                                        xe3plpd_compute_tc_phy_dplls()
                                        intel_pipe_config_compare()

Besides torn reads across data_m and data_n, updating intel_dpll before
copying dp_symbol_tg leaves a window where xe3plpd_compute_tc_phy_dplls()
sees the new DPLL SSC state while intel_pipe_config_compare() reads stale
or torn data_m/data_n, spuriously rejecting fastsets.

Copying these fields in intel_atomic_swap_state() after
drm_atomic_helper_swap_state() waits on the prior commit's hw_done, while
crtc->base.mutex is still held, would avoid mutating published crtc->state
unlocked.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-vlk-64036-=
dp-symbol-tg-v10-0-cdaa1f51f953@intel.com?part=3D14
