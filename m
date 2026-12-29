Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49FD5606A335
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:15:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I3fCVrLc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 889C610F6EB;
	Tue, 29 Dec 2026 15:15:21 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2004310F6D6;
 Tue, 29 Dec 2026 15:15:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4244460EFD;
 Tue, 29 Dec 2026 15:15:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C611C1F000DA;
 Tue, 29 Dec 2026 15:15:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798557309;
 bh=ACLW7oZwLyK3tM/zHppd5T8YK7ZmSBiezfpdnnuhSRU=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=I3fCVrLcM/tRGy0aEf/Nn1xY1nkZfJobh0FXoAIy6u89jF35Gkm13mipwTKKFkugo
 EKM6rkBo0pLXaagw3uGZkljvc1OkO7MprIQKUnPt4yoxhgVlE7a086vmnZPxw6kDum
 aLPyQADhLzaoIsYgaI8eAGDzXJbAo3Aix1v9hEK5iVn1mKsn0MztuBYmq2l51FGyVo
 F7pTg+yo96qvTkZJHJ/szBkrtki4ijsFR6OZa7P/vlQuNpnRiqA5vMlZdo2DcA9kDf
 7R4MKdfFgyj232IUOUny6ifqGUmWQSggKFsa7wif7I70Es7NDnNdx7UquX0nukbOsF
 NHColqSO+N6JA==
Message-ID: <sashiko-outbox-291697@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 13/19] drm/i915/dp: Select the symbol TG Data M/N
 matching the active PLL
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-vlk-64036-dp-symbol-tg-v10-13-cdaa1f51f953@intel.com>
References: <20261229-vlk-64036-dp-symbol-tg-v10-0-cdaa1f51f953@intel.com>
 <20261229-vlk-64036-dp-symbol-tg-v10-13-cdaa1f51f953@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 15:15:08 +0000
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
- [Medium] drm/i915/dp: unlocked dp_symbol_tg M/N mutation in
  icl_set_active_port_dpll()
--

commit 00bd9f0e7fc7268c8307e6885e05aca744f7b921
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/dp: Select the symbol TG Data M/N matching the active PLL

This commit adds intel_dp_symbol_tg_select_mn() and calls it from
icl_set_active_port_dpll() to populate dp_symbol_tg.data_m and data_n
from the SSC-disabled or SSC-enabled variant matching the active PLL.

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
Can calling intel_dp_symbol_tg_select_mn() here race with concurrent
readers of crtc->base.state->dp_symbol_tg?

During a non-blocking Type-C modeset, intel_atomic_commit() publishes
new_crtc_state into crtc->base.state and drops crtc->base.mutex before
commit_work runs intel_atomic_commit_tail().  icl_set_active_port_dpll()
then writes all four 64-bit data_m and data_n fields without any lock:

CPU0 (commit A)                   CPU1 (commit B)
intel_atomic_commit()
  intel_atomic_swap_state()
  queue_work(modeset, ...)
  /* drops crtc->base.mutex */

/* modeset workqueue */
intel_atomic_commit_tail()
  ...
  intel_ddi_pre_pll_enable()
    icl_set_active_port_dpll()
      intel_dp_symbol_tg_set_mn()
        tg->data_m[0] =3D ...       intel_crtc_duplicate_state()
        tg->data_m[1] =3D ...         kmemdup(old_crtc_state, ...) <-- race
        tg->data_n[0] =3D ...       intel_pipe_config_compare()
        tg->data_n[1] =3D ...         reads dp_symbol_tg.data_m/n
  drm_atomic_helper_commit_hw_done()

A concurrent atomic ioctl such as DRM_MODE_ATOMIC_TEST_ONLY or a fastset
can duplicate or compare crtc->base.state before commit A signals hw_done
and see a torn mix of SSC-enabled and SSC-disabled Data M/N halves.  That
can cause spurious fastset mismatches or failed test-only checks.

The later commit "drm/i915/display: Keep the symbol TG Data M/N across
fastsets" copies these fields after hw_done for fastsets, but does not
prevent this unlocked race during concurrent state duplication or
comparison.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-vlk-64036-=
dp-symbol-tg-v10-0-cdaa1f51f953@intel.com?part=3D13
