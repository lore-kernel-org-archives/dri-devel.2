Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D513C606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:20:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VvccqH6H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4234F10FE39;
	Thu, 24 Dec 2026 09:20:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 549D010FE39;
 Thu, 24 Dec 2026 09:20:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 61F8060E5B;
 Thu, 24 Dec 2026 09:20:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E31B21F000D9;
 Thu, 24 Dec 2026 09:20:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798104023;
 bh=LSdRBiOq+/kYtAElMeKAz6ILVzzvm6goFqEjLkFm2w4=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=VvccqH6HLCRYP7Tl1VQV1Ab2R0dKkCYfiC0WAGZfkJQnBuca6FjyDIqiY/02Ie5p4
 muwSyrU/QGr8NQbSJRAOyOJt7HvcDFTnh1sje/gcVFwBOaHdfslU5OMZpsiU4kYsTV
 ZflvZGRZiuSJya2DMkMUnSpk5Fs+VwLUEzWR773GnwpuqR7Zn1mxqAw/A7+h5Lhndx
 HH5mo4K42Nae9dWcfpde0rWKLD/IIkJLe6zHkzlM73PizU2sWtryxsMdkHYRhm9mB0
 LOm/2UTAIaLoyboRIYhh1vr857XQmEUoPjsjTWk3TrtU19X9JLy9kTkdMKfJY+MKMe
 DJXkTMaUddR4A==
Message-ID: <sashiko-outbox-287127@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 13/19] drm/i915/dp: Select the symbol TG Data M/N
 matching the active PLL
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261224-vlk-64036-dp-symbol-tg-v8-13-c193173c6215@intel.com>
References: <20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com>
 <20261224-vlk-64036-dp-symbol-tg-v8-13-c193173c6215@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 09:20:22 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915/dp: unlocked dp_symbol_tg M/N mutation in
  icl_set_active_port_dpll()
--

commit 25103b42bdf21d616a0fd89ccebd0914c41d3324
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/dp: Select the symbol TG Data M/N matching the active PLL

This commit adds intel_dp_symbol_tg_select_mn() and calls it from
icl_set_active_port_dpll() to copy the SSC-disabled or SSC-enabled
dp_symbol_tg Data M/N variant matching the active PLL into
crtc_state->dp_symbol_tg.

> diff --git a/drivers/gpu/drm/i915/display/intel_dpll_mgr.c b/drivers/gpu/=
drm/i915/display/intel_dpll_mgr.c
> index 91df89a321327..b99cf41c2646b 100644
> --- a/drivers/gpu/drm/i915/display/intel_dpll_mgr.c
> +++ b/drivers/gpu/drm/i915/display/intel_dpll_mgr.c

[ ... ]

> @@ -3314,6 +3315,9 @@ void icl_set_active_port_dpll(struct intel_crtc_sta=
te *crtc_state,
> =20
>  	crtc_state->intel_dpll =3D port_dpll->pll;
>  	crtc_state->dpll_hw_state =3D port_dpll->hw_state;
> +
> +	/* The DP symbol TG Data M/N depends on if the active PLL uses SSC */
> +	intel_dp_symbol_tg_select_mn(crtc_state);
>  }

[Severity: Medium]
Can intel_dp_symbol_tg_select_mn() race with concurrent atomic checks readi=
ng
crtc_state->dp_symbol_tg.data_m and data_n?

For a non-blocking Type-C modeset, intel_atomic_commit() publishes
new_crtc_state as crtc->base.state in intel_atomic_swap_state() and releases
crtc->base.mutex before intel_atomic_commit_tail() runs on display->wq.mode=
set.
When icl_set_active_port_dpll() then calls intel_dp_symbol_tg_select_mn(),
intel_dp_symbol_tg_set_mn() performs four plain 64-bit stores to
dp_symbol_tg.data_m[0..1] and data_n[0..1] on the published state with no
locks held:

kworker (commit A)                  CPU1 (commit B)
/* crtc->base.state already swapped;
 * crtc->base.mutex released */
intel_atomic_commit_tail()
  ...
  icl_set_active_port_dpll()        drm_atomic_get_crtc_state()
    intel_dp_symbol_tg_set_mn()       /* acquires crtc->base.mutex */
      tg->data_m[0..1] =3D ...          intel_crtc_duplicate_state()
      tg->data_n[0..1] =3D ...            kmemdup(old_crtc_state, ...)
                                          <-- torn 128-bit M/N read

A concurrent atomic ioctl such as DRM_MODE_ATOMIC_TEST_ONLY or a fastset ru=
ns
intel_crtc_duplicate_state() and intel_pipe_config_compare() without waiting
for commit A's hw_done, so it can observe a torn mixture of SSC-enabled and
SSC-disabled Data M/N halves and trigger spurious fastset comparison failur=
es
or failed DRM_MODE_ATOMIC_TEST_ONLY checks.

Commit "drm/i915/display: Keep the symbol TG Data M/N across fastsets" later
in this series copies data_m and data_n in intel_encoders_update_prepare()
after hw_done, but does not prevent the unlocked race during concurrent ato=
mic
checks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-vlk-64036-=
dp-symbol-tg-v8-0-c193173c6215@intel.com?part=3D13
