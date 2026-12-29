Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 517B8606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:44:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nCXwxLRu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B3D2110F55A;
	Tue, 29 Dec 2026 10:44:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 64F5C10F55A;
 Tue, 29 Dec 2026 10:44:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8EA1A600DC;
 Tue, 29 Dec 2026 10:44:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D84F1F000DA;
 Tue, 29 Dec 2026 10:44:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798541045;
 bh=e8svHKEkI9NKgzmK8kWWCGkvnmeOCoXCXXqY2zgtpnc=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=nCXwxLRu/deV6LrcUbVnJF8jQlq4uIps3iDBLDDBsYFsht9QTvFM3y+eowVY7APCz
 +DpY4RpcMnozrS5ByRiFzxWxAiFQa023CHiQhnbr2YXBJz0hkcy/y2MkGWUWX//LN2
 Ft9HTSSuk3Vyo/r53NIw5zj7OAxGocFHAGfRYG0zvSLwa0tAtxqtJxXbubXBIdAtbu
 XfewINZehNCvz7WD4tMJKQ8SwDnS7OCr4Czq0gY3YZfpsV0nWah3dx4PFIxKaHFSsE
 jYpbBQ0sr5j6vHrykMCGl+zCrOVberuxhVjlntFIX/YjofKFIpQuLu6hrlrV9emMoZ
 rxsgd/u+D1uZA==
Message-ID: <sashiko-outbox-291380@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 13/19] drm/i915/dp: Select the symbol TG Data M/N
 matching the active PLL
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v9-13-b7226080d648@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v9-0-b7226080d648@intel.com>
 <20261229-vlk-64036-dp-symbol-tg-v9-13-b7226080d648@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 10:44:04 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915/dp: unlocked dp_symbol_tg M/N mutation in
  icl_set_active_port_dpll()
--

commit 037796463e5f3933840db94249780f698826d288
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/dp: Select the symbol TG Data M/N matching the active PLL

This commit adds intel_dp_symbol_tg_select_mn() and calls it from
icl_set_active_port_dpll() so that the DP symbol timing generator's
Data M/N values match whether the active port DPLL has SSC enabled.

> diff --git a/drivers/gpu/drm/i915/display/intel_dpll_mgr.c b/drivers/gpu/=
drm/i915/display/intel_dpll_mgr.c
> index 2601c3b903984..eca0189843e14 100644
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
> =20
>  static void icl_update_active_dpll(struct intel_atomic_state *state,

[Severity: Medium]
Can intel_dp_symbol_tg_select_mn() race with concurrent readers of
crtc->base.state->dp_symbol_tg?

During a non-blocking Type-C modeset, intel_atomic_commit() swaps
crtc->base.state and drops crtc->base.mutex before queuing
intel_atomic_commit_tail().  When icl_set_active_port_dpll() runs
unlocked, intel_dp_symbol_tg_set_mn() writes four plain 64-bit words:

kworker                           CPU1
/* after swap_state & unlock */
intel_atomic_commit_tail()
  ...
  intel_ddi_pre_pll_enable()
    ...
    icl_set_active_port_dpll()
      intel_dp_symbol_tg_set_mn()
        tg->data_m[0..1] =3D ...
                                  drm_atomic_get_crtc_state()
                                    lock(crtc->base.mutex)
                                    intel_crtc_duplicate_state()
                                      kmemdup(old_crtc_state, ...)
                                        <-- data race / torn read
        tg->data_n[0..1] =3D ...
                                    intel_pipe_config_compare()
                                      reads dp_symbol_tg.data_m/n

A concurrent DRM_MODE_ATOMIC_TEST_ONLY or fastset ioctl runs
intel_crtc_duplicate_state() and intel_pipe_config_compare() before
hw_done, so it can read a torn mix of SSC-enabled and SSC-disabled
halves, causing spurious fastset mismatches or failed test-only checks.

The later commit "drm/i915/display: Keep the symbol TG Data M/N across
fastsets" copies these fields after hw_done for committed non-modeset
updates, but does not prevent this unlocked post-swap data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-vlk-64036-=
dp-symbol-tg-v9-0-b7226080d648@intel.com?part=3D13
