Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6491606A32F
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ec/i71ws
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 493E110E15B;
	Thu, 10 Dec 2026 08:45:15 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D4A7910E115;
 Thu, 10 Dec 2026 08:45:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3EF536231E;
 Thu, 10 Dec 2026 08:45:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E029B1F00A18;
 Thu, 10 Dec 2026 08:45:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796892308;
 bh=qArThGChGJ36+OjouqM9MG9n+yOkklNkUnQIICMnGE0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ec/i71wsCSLR5YLgjuef29Ar20tiejgvGtNIUUo57ouYFSoxYmGjBAG8dN4V1mk2u
 H46L3g4UlLyPQffkXobUbwvug677zzcv828oKT4cCN4ZaXuQLKFTYNobKHDOcrGned
 nolLW283A0yyJhtpLR8NcP4B3c8IKsG6SVfKXJBWdE9vzWrC0ong2UF22xPwD4qUdE
 3SepYW0ff8RFSmHHrNlHkif1VopDjfkHV9qGI/ldgn+syn+RGFPDJM5+TB2upcffIS
 BcYOcbmqInGImXlur3oHqLPqLrIR165fTLev/bHInBB2BrlnpvwduElK9YKkUOO+0U
 LDoZ+SqpreK0Q==
Message-ID: <sashiko-outbox-260562@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 09/13] drm/i915/dp: Select the symbol TG Data M/N
 matching the active PLL
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-vlk-64036-dp-symbol-tg-v7-9-3565f5ad9bf3@intel.com>
References: <20261210-vlk-64036-dp-symbol-tg-v7-0-3565f5ad9bf3@intel.com>
 <20261210-vlk-64036-dp-symbol-tg-v7-9-3565f5ad9bf3@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 08:45:07 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/i915/dp: stale dp_symbol_tg Data M/N in
  intel_encoders_update_prepare()
- [Medium] drm/i915/dp: unlocked dp_symbol_tg M/N mutation in
  icl_set_active_port_dpll()
--

commit 809d0bd564ea7444262361e0c130ad9013b3bd39
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/dp: Select the symbol TG Data M/N matching the active PLL

This commit adds an .is_ssc_enabled DPLL manager hook (implemented for
xe3plpd) and calls intel_dp_symbol_tg_select_mn() from
icl_set_active_port_dpll() to select the DP symbol timing generator Data M/N
values matching the active PLL's SSC state.

> diff --git a/drivers/gpu/drm/i915/display/intel_dpll_mgr.c b/drivers/gpu/=
drm/i915/display/intel_dpll_mgr.c
> index b28fa4785c60a..b99cf41c2646b 100644
> --- a/drivers/gpu/drm/i915/display/intel_dpll_mgr.c
> +++ b/drivers/gpu/drm/i915/display/intel_dpll_mgr.c

[ ... ]

> @@ -3313,6 +3315,9 @@ void icl_set_active_port_dpll(struct intel_crtc_sta=
te *crtc_state,
> =20
>  	crtc_state->intel_dpll =3D port_dpll->pll;
>  	crtc_state->dpll_hw_state =3D port_dpll->hw_state;
> +
> +	/* The DP symbol TG Data M/N depends on if the active PLL uses SSC */
> +	intel_dp_symbol_tg_select_mn(crtc_state);
>  }

[Severity: Medium]
Does intel_encoders_update_prepare() also need to copy dp_symbol_tg.data_m
and dp_symbol_tg.data_n from old_crtc_state?

icl_set_active_port_dpll() now updates Data M/N at commit time alongside
intel_dpll and dpll_hw_state, which intel_encoders_update_prepare() copies
from old_crtc_state for non-modeset commits as fixed in a59308a5fb23
("drm/i915: Fix fastsets on TypeC ports following a non-blocking modeset").

When a non-blocking Type-C modeset switches between an SSC-enabled LT PHY P=
LL
and a TBT PLL after a later commit duplicates the preliminary state, a
fastset triggers a pipe state mismatch warning in verify_crtc_state(), and a
plane flip leaves stale Data M/N in crtc->base.state.

Copying data_m and data_n from old_crtc_state->dp_symbol_tg in
intel_encoders_update_prepare() avoids this without breaking BIOS-inherited
readout states whose dp_symbol_tg.mn[] array is zeroed.

[Severity: Medium]
Can intel_dp_symbol_tg_select_mn() race with a concurrent atomic check
duplicating crtc->base.state?

During a non-blocking modeset, intel_atomic_commit() swaps new_crtc_state
into crtc->base.state, queues the commit work, and drops crtc->base.mutex.
The worker later calls icl_set_active_port_dpll() without crtc->base.mutex
and writes all four 64-bit dp_symbol_tg.data_m/data_n fields in-place:

kworker (Commit A)                   CPU1 (Commit B)
intel_atomic_commit_tail()
  ...
  icl_set_active_port_dpll()
    intel_dp_symbol_tg_select_mn()
      tg->data_m[0] =3D ...;
                                     drm_atomic_get_crtc_state()
                                       intel_crtc_duplicate_state()
                                         kmemdup(crtc->state, ...)  <-- race
      tg->data_n[1] =3D ...;

Because drm_atomic_get_crtc_state() and intel_atomic_check() do not wait for
Commit A's hw_done, a concurrent ioctl such as DRM_MODE_ATOMIC_TEST_ONLY or
a fastset can read a torn mix of SSC-enabled and SSC-disabled Data M/N
values, causing a KCSAN data race or spurious fastset failures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-vlk-64036-=
dp-symbol-tg-v7-0-3565f5ad9bf3@intel.com?part=3D9
