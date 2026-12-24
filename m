Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B351606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GSOczJH8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ACA3810FE29;
	Thu, 24 Dec 2026 09:18:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4735210FE20;
 Thu, 24 Dec 2026 09:17:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2E49560618;
 Thu, 24 Dec 2026 09:17:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B49801F000D9;
 Thu, 24 Dec 2026 09:17:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798103872;
 bh=+xq0km8IomWBMvjJQQrz23D1HsDt9Eo/ugtH9MGAYaM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=GSOczJH8wM5eD/+q0eMeD/yQJT+ky2x6Xso84n2G8BAC8AMlVEZgu+IZqmxM2c8oL
 nAx+hPStxo8ErGEtcAxOZlrFtU3MwiQo7vLvDyW9L7KFCaamypZwSmor/segZ+9Rj2
 9TnULESID4E0UBaeoFH/WdFm5Xddu9w4jMarA61jIFPDUEX7ENNMO2LRe1khdF8Ae4
 WOSJZcwCFwVgCvAPnG/0p+qB5lHOdT1FnV+Tb8JKIHwYrRnslF7BB1K6MfsO7cmAWf
 0lo49yaytH6KZKTe0IDMqw6j2Ywt+NR5VbPQ11vqPDEOV8zmA6XWKzby0ojDDHjgf3
 ersdQWt8fymnQ==
Message-ID: <sashiko-outbox-287120@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 14/19] drm/i915/display: Keep the symbol TG Data M/N
 across fastsets
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261224-vlk-64036-dp-symbol-tg-v8-14-c193173c6215@intel.com>
References: <20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com>
 <20261224-vlk-64036-dp-symbol-tg-v8-14-c193173c6215@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 09:17:52 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

commit 03351b954224e74eed89c941305a11553300ebac
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/display: Keep the symbol TG Data M/N across fastsets

This commit copies dp_symbol_tg.data_m and dp_symbol_tg.data_n from
old_crtc_state to new_crtc_state for non-modeset commits in
intel_encoders_update_prepare(), keeping them in sync with the active
DPLL state.

> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/d=
rm/i915/display/intel_display.c
> index 402b42ad35162..e71182f79cadd 100644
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
Can these memcpy() calls race with a concurrent atomic ioctl reading the
published crtc->base.state?

For a non-blocking commit, intel_atomic_swap_state() publishes
new_crtc_state into crtc->base.state and drm_mode_atomic_ioctl() drops
crtc->base.mutex before intel_atomic_commit_tail() runs
intel_encoders_update_prepare() on a worker without holding any lock.

A subsequent atomic ioctl (including DRM_MODE_ATOMIC_TEST_ONLY) can then
acquire crtc->base.mutex and read crtc->state before waiting for the
previous commit's hw_done:

kworker (commit 2)                  CPU1 (commit 3)
intel_atomic_commit_tail()
  intel_encoders_update_prepare()
    new_crtc_state->intel_dpll =3D ...
                                    lock(&crtc->base.mutex)
                                    intel_crtc_duplicate_state()
                                      kmemdup(crtc->state, ...)
                                    intel_atomic_check()
                                      xe3plpd_compute_tc_phy_dplls()
                                      intel_pipe_config_compare()
                                        <-- data race / stale data_m/n
    memcpy(...data_m, ...)
    memcpy(...data_n, ...)

Besides a data race and possible torn reads, if
xe3plpd_compute_tc_phy_dplls() sees the updated intel_dpll while
intel_pipe_config_compare() reads stale or partially copied data_m or
data_n, fastset checking fails and forces a full modeset or -EINVAL.

Since intel_atomic_swap_state() already waits on
old_crtc_state->commit->hw_done while holding crtc->base.mutex, copying
these fields there before releasing modeset locks would avoid mutating
published crtc->base.state unlocked.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-vlk-64036-=
dp-symbol-tg-v8-0-c193173c6215@intel.com?part=3D14
