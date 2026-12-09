Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0699606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 13:38:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MK9F9GVU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A3EB10E7FD;
	Wed,  9 Dec 2026 13:38:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6E19B10E7FD
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 13:38:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0AD6F4360A;
 Wed,  9 Dec 2026 13:38:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D10731F00A13;
 Wed,  9 Dec 2026 13:38:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796823505;
 bh=2+NFG5OX5U5Buo9vh5eSstFJNGXk00/sz9clwDpqvr0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=MK9F9GVUF42TcLsLvr34jwDTtIVyBTr/eN6po6S1/+BkUzY4I9yrsuYJKuaFFpzQz
 6VADcgWJuycmNzunfyUkeEpYmJ8osaveUZ7KRXdwSBgfnJvov9rDwGt0DCWHXiuBFp
 pEYl0uWzKscP7WOt097u071c43CFqD4srCnTNegW3MsZ/6VB5r6fFQJ2d04AmovPSE
 IKDkRckrpCp19Reo8dbTagQ0+SK806pVujFoXkP+i8NZzA1PahFIOxyoLXojO5kjcN
 I1//k6yPgdW9WLmfWBq73HeE0dc8bGdPX1RDlyg1Q9/sMSvjIrAiafVQhcwwrAa4Cd
 mgT8RBBprLLKA==
Message-ID: <sashiko-outbox-258816@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/msm/dp: don't skip the EDID read after detect()
To: "Shawn Guo" <shengchao.guo@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261209131935.604069-1-shengchao.guo@oss.qualcomm.com>
References: <20261209131935.604069-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 13:38:25 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/msm/dp: repeated msm_dp_hpd_plug_handle() disrupts active
  LTTPR links
- [High] drm/msm/dp: unlocked race between msm_dp_hpd_plug_handle() and
  link training
- [Medium] drm/msm/dp: redundant DPCD and EDID AUX I/O under KMS locks
  on every probe
- [Low] drm/msm/dp: commit cites non-existent
  drm_bridge_connector_detect_ctx()
--

commit 735002eea22f6f0c90030c2f7cf489d70dbf06ff
Author: Shawn Guo <shengchao.guo@oss.qualcomm.com>

drm/msm/dp: don't skip the EDID read after detect()

This commit removes the early return in msm_dp_hpd_plug_handle() when
dp->plugged is already set, skipping only pm_runtime_resume_and_get() so
that msm_dp_display_process_hpd_high() still runs.

> drm_bridge_connector_detect_ctx() calls the bridge's .detect() and then
> .hpd_notify().

[Severity: Low]
drm_bridge_connector_detect_ctx() does not exist; the function in
drivers/gpu/drm/display/drm_bridge_connector.c is
drm_bridge_connector_detect().

> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp=
/dp_display.c
> index 503808940aba0..f102b64e5d666 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -417,13 +417,17 @@ static int msm_dp_hpd_plug_handle(struct msm_dp_dis=
play_private *dp)
> =20
>  	guard(mutex)(&dp->plugged_lock);
> =20
> -	if (dp->plugged)
> -		return 0;
> -
> -	ret =3D pm_runtime_resume_and_get(&pdev->dev);
> -	if (ret) {
> -		DRM_ERROR("failed to pm_runtime_resume\n");
> -		return ret;
> +	/*
> +	 * .detect() runs right before .hpd_notify() and already sets
> +	 * dp->plugged, holding the runtime PM reference, when it finds a DPRX.
> +	 * Don't take another one, but still read the sink caps and EDID.
> +	 */
> +	if (!dp->plugged) {
> +		ret =3D pm_runtime_resume_and_get(&pdev->dev);
> +		if (ret) {
> +			DRM_ERROR("failed to pm_runtime_resume\n");
> +			return ret;
> +		}
>  	}
> =20
>  	msm_dp_aux_enable_xfers(dp->aux, true);

[Severity: High]
Can running msm_dp_display_process_hpd_high() on every connector probe
disrupt an active DisplayPort link?

Every connector probe runs drm_bridge_connector_detect() ->
msm_dp_bridge_detect() -> drm_bridge_connector_hpd_notify() ->
msm_dp_hpd_plug_handle().  Inside msm_dp_display_process_hpd_high(),
msm_dp_display_lttpr_init() calls drm_dp_lttpr_init().

Whenever lttpr_count > 0, drm_dp_lttpr_init() switches LTTPRs to
transparent mode and back to non-transparent mode.  Per DP 2.0 section
3.6.7, switching from non-transparent to transparent mode on an active
link resets LTTPR state and breaks link sync without retraining.

Re-running msm_dp_display_process_hpd_high() on an active link also
zeroes the trained dp->link->phy_params voltage swing and pre-emphasis
levels via msm_dp_link_reset_phy_params_vx_px(), and clears
dp->link->sink_request in msm_dp_link_process_request().

[Severity: High]
Could repeated msm_dp_hpd_plug_handle() calls race with link training and
PHY teardown in nonblocking atomic commits?

Nonblocking atomic commits run msm_atomic_commit_tail() from commit_work()
without holding dp->plugged_lock, dev->mode_config.mutex, or
connection_mutex:

CPU0                                  kworker (commit_work)
drm_bridge_connector_detect()         msm_dp_display_prepare_link()
  msm_dp_hpd_plug_handle()              msm_dp_ctrl_on_link()
    lock(&dp->plugged_lock)               msm_dp_ctrl_link_train_1()
    msm_dp_display_process_hpd_high()       old_v_level =3D v_level
      msm_dp_link_reset_phy_params_vx_px()
        phy_params.v_level =3D 0;     <-- clobbers active training
                                            if (old_v_level !=3D v_level)
                                              tries =3D 0;

Because msm_dp_hpd_plug_handle() now runs on already-plugged connectors,
it races on dp->link->phy_params, dp->link->lttpr_count, and
dp->panel->link_info during link training, and on dp->phy_initialized
with msm_dp_display_host_phy_init() and msm_dp_display_host_phy_exit().

[Severity: Medium]
Does re-running msm_dp_display_process_hpd_high() on every probe of an
already-connected display add redundant AUX I/O under global KMS locks?

drm_mode_getconnector() holds dev->mode_config.mutex and
drm_helper_probe_single_connector_modes() holds
dev->mode_config.connection_mutex across drm_bridge_connector_detect() ->
msm_dp_hpd_plug_handle().

Repeating DPCD cap reads, LTTPR AUX accesses, and a full I2C-over-AUX
EDID read via drm_edid_read_ddc() on every probe stalls concurrent KMS
operations for tens of milliseconds.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209131935.6040=
69-1-shengchao.guo@oss.qualcomm.com?part=3D1
