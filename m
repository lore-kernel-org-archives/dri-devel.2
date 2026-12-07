Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B7B606A690
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSzDbJyB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B53EB10E1D8;
	Mon,  7 Dec 2026 18:00:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 075D610E1D8
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:00:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2392B61FF0
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:00:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDD7B1F00936;
 Mon,  7 Dec 2026 18:00:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796666429;
 bh=MEG8mRwPqHmPUQkoBW50IRWwWNo5rOekgBirOhwiBow=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=RSzDbJyB25JRXx/+cEJbdFqudhqbbhCYxGuFgKzvuhJDzyFX5oasIxt/bspWx1NmJ
 QaknyHUGucCFwMOAtFiwnVibyMKszyCJ7Ec1nPtW0AaHB0BCi59ns9/Jk5oy8yZ52t
 3yzwtZG1z7yeG52DV//KE6iUCq2Te2VnntA626+H6SJPZTqPQA9ASIA4SzWm1sstJ6
 4hqld4iz0cG5BIVYBTQQWwkISi4DVbCTScZxQ+Kv7J4Q2Ld7tXGDKMbpKHDj4iNtl3
 ku1y+IHCx0NG5B05hiz7VJOjeNputuMi2QzbTtZ0lal8H4Tma3vjLhvlrVfmYZ+E7g
 2EaaPdiXHzSeg==
Message-ID: <sashiko-outbox-254679@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH HACK 2/2] drm/msm/dp: use UPDATE_SDP flush mode when PSR
 is enabled
To: "Konrad Dybcio" <konradybcio@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261207-topic-psr-v1-2-e6381af51d34@oss.qualcomm.com>
References: <20261207-topic-psr-v1-0-e6381af51d34@oss.qualcomm.com>
 <20261207-topic-psr-v1-2-e6381af51d34@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:00:29 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm/dp: missing Fixes trailer for regressing commit
  21497a463347
It also noticed 1 related pre-existing issue this patch does not
introduce:
- [High] drm/msm/dp: missing IRQ_HANDLED return for PSR interrupts in
  msm_dp_ctrl_isr() [1]
--

commit 2362dd4fafff2320c7b4d206a99e213c25c2afc1
Author: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

> drm/msm/dp: use UPDATE_SDP flush mode when PSR is enabled
>
> Commit 21497a463347 ("drm/msm/dp: enable SDP and SDE periph flush update")
> switched DP >=3D v1.2 controllers to SDE peripheral flush mode. However, =
PSR
> SDPs are still triggered via MMSS_DP_SDP_CFG3 (UPDATE_SDP), and no DPU
> frame kickoff or peripheral flush runs during self-refresh entry. As a
> result, the sink never sees the PSR enter SDP and stays in
> DP_PSR_SINK_INACTIVE (0x0), leaving the panel black when the DPU stops.
>
> Switch REG_DP_MAINLINK_CTRL back to DP_MAINLINK_FLUSH_MODE_UPDATE_SDP in
> msm_dp_ctrl_config_psr() so PSR SDPs flush as expected.
>
> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

[Severity: Low]
This fixes a PSR regression on DP >=3D v1.2 controllers.  Should this
include:

  Fixes: 21497a463347 ("drm/msm/dp: enable SDP and SDE periph flush update")

> diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp=
_ctrl.c
> index 8f2cfc5b8b66f..df336d745de0f 100644
> --- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
> +++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
> @@ -1945,6 +1945,15 @@ void msm_dp_ctrl_config_psr(struct msm_dp_ctrl *ms=
m_dp_ctrl,
>  	cfg |=3D PSR1_SUPPORTED;
>  	msm_dp_write_link(ctrl, REG_PSR_CONFIG, cfg);
> =20
> +	/*
> +	 * PSR SDPs are triggered via MMSS_DP_SDP_CFG3 (UPDATE_SDP) without a
> +	 * DPU frame kickoff during self-refresh entry, so SDE peripheral flush
> +	 * mode would leave them unflushed on DP >=3D v1.2.
> +	 */
> +	cfg =3D msm_dp_read_link(ctrl, REG_DP_MAINLINK_CTRL);
> +	FIELD_MODIFY(DP_MAINLINK_CTRL_FLUSH_MODE_MASK, &cfg, DP_MAINLINK_FLUSH_=
MODE_UPDATE_SDP);
> +	msm_dp_write_link(ctrl, REG_DP_MAINLINK_CTRL, cfg);
> +
>  	msm_dp_ctrl_config_psr_interrupt(ctrl);
>  	msm_dp_ctrl_enable_sdp(ctrl);

[Severity: High]
This problem wasn't introduced by this patch, but now that PSR
transitions will fire again, does msm_dp_ctrl_isr() return IRQ_NONE
when servicing a PSR interrupt [1]?

When msm_dp_ctrl_get_psr_interrupt() returns a non-zero status,
msm_dp_ctrl_isr() calls complete(&ctrl->psr_op_comp) without setting
ret to IRQ_HANDLED.

If no other DP controller interrupt is pending at the same time,
msm_dp_ctrl_isr() returns IRQ_NONE.  With frequent PSR events, the
spurious-interrupt detector can disable the DP controller's IRQ line
and break display output.

[1] https://sashiko.dev/#/bug/linux-50bb7c4e-409d-4205-b4e0-17d041b187cd

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-topic-psr-=
v1-0-e6381af51d34@oss.qualcomm.com?part=3D2
