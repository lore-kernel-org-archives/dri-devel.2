Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF24A606A32A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:13:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bbeDds89
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2A58A10FE10;
	Thu, 24 Dec 2026 09:13:20 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5773210FDF7;
 Thu, 24 Dec 2026 09:13:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1DEA96124D;
 Thu, 24 Dec 2026 09:13:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F8131F000D9;
 Thu, 24 Dec 2026 09:13:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798103590;
 bh=qV/sHPFJxOq2xFCMqQlI8ovueEganEmJGYDgm5hqvuM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=bbeDds896RVbyB9k+jWf9Lkm8f8JOptpVt8/wRSYE7NSaixgP9VMSccHUnXcuqEYs
 t4Zx/5rGc2NHkpToBifKxS1WSFhPpy7wrmJ6j+KRbiMxeE9VjgBj+VxQzProrSkoph
 0YeVJ8vwYEe/PfYnBnIOZjIRKNIIMqEyD4ILBm/m7iMQ8uRKGHrd219pC4t0Ic9o0d
 UJaQ38ckTwE0RzMxHyyFHdiDcjDkt6APwdpfWbQeg+lcO3l9awQ67YhHnSsvYczuf9
 mdkAQ9mMGVl6Sb+bzoC726cd7/WXd1Y7jUIX1sVDfOzMBr4NmzAt1SU+aees3g5sq1
 u8GFPAHivoYXQ==
Message-ID: <sashiko-outbox-287110@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 12/19] drm/i915/dpll: Add a hook to query if a DPLL
 state has SSC enabled
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261224-vlk-64036-dp-symbol-tg-v8-12-c193173c6215@intel.com>
References: <20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com>
 <20261224-vlk-64036-dp-symbol-tg-v8-12-c193173c6215@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 09:13:10 +0000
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
- [Low] drm/i915/dpll: intel_dpll_hw_state_ssc_enabled() doc contradicts
  WARN_ON_ONCE
--

commit ebf1c317e2d38306d1de3b0d2b2d6964aaf7dd21
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/dpll: Add a hook to query if a DPLL state has SSC enabled

This commit adds an is_ssc_enabled() DPLL manager hook for xe3plpd DPLLs and
exposes intel_dpll_hw_state_ssc_enabled() to query whether a DPLL state has
spread spectrum clocking enabled.

> diff --git a/drivers/gpu/drm/i915/display/intel_dpll_mgr.c b/drivers/gpu/=
drm/i915/display/intel_dpll_mgr.c
> index b28fa4785c60a..91df89a321327 100644
> --- a/drivers/gpu/drm/i915/display/intel_dpll_mgr.c
> +++ b/drivers/gpu/drm/i915/display/intel_dpll_mgr.c

[ ... ]

> @@ -5107,6 +5114,26 @@ void intel_dpll_release(struct intel_atomic_state =
*state,
>  	dpll_mgr->put_dplls(state, crtc);
>  }
> =20
> +/**
> + * intel_dpll_hw_state_ssc_enabled - check if a DPLL state has SSC enabl=
ed
> + * @display: intel_display device
> + * @dpll_hw_state: the DPLL state to check
> + *
> + * Returns:
> + * True if the DPLL state is for a DPLL with spread spectrum clocking en=
abled,
> + * false otherwise, or if this isn't tracked for the platform's DPLLs.
> + */
> +bool intel_dpll_hw_state_ssc_enabled(struct intel_display *display,
> +				     const struct intel_dpll_hw_state *dpll_hw_state)
> +{
> +	const struct intel_dpll_mgr *dpll_mgr =3D display->dpll.mgr;
> +
> +	if (drm_WARN_ON_ONCE(display->drm, !dpll_mgr || !dpll_mgr->is_ssc_enabl=
ed))
> +		return false;

[Severity: Low]
Does the drm_WARN_ON_ONCE() here contradict the kernel-doc return contract?

The comment documents returning false when SSC is not tracked for the
platform's DPLLs, but only xe3plpd_pll_mgr sets is_ssc_enabled().  Any call=
er
relying on the documented behavior on other platforms will trigger a warning
splat.

Either drop drm_WARN_ON_ONCE() so untracked platforms quietly return false
(matching intel_dpll_update_ref_clks()), or update the kernel-doc to state
that calling this without is_ssc_enabled() is invalid.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-vlk-64036-=
dp-symbol-tg-v8-0-c193173c6215@intel.com?part=3D12
