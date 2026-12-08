Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C57606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:38:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i0YDScDs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3DB3610E008;
	Tue,  8 Dec 2026 11:37:58 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1FD6710E008
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:37:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 80F01609E6;
 Tue,  8 Dec 2026 11:37:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 267951F0092B;
 Tue,  8 Dec 2026 11:37:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796729871;
 bh=98eBFY7czsIjdq0ra1xSyeXJHQDguqIIBkkaQ7TXCgA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=i0YDScDsAnV8pwPyx4PVtjhoZscbk0hS7kSi6t8sUsLV5TpgT71YOoZe4qArmS3K+
 hiDrAvoVgViqcDh9Fb/goj5ISwhCZi0e1irsk/hm58PxxAVdDDhcwxmgaSQueZnt+F
 BMBrCIAf8AR5/fUgo2LuKUVKoowpTlF3A8Pj2XCkfsIg1nOJi+bjVj1zd8ypmfotQ6
 cOdKlBsd3uHn3GBQgqoftGs/YNrBWrd5XTvT5mSxVV4XOEC8P//5wkcZgXAGRrVVio
 0sNZDMP6aYHIjlvyVEF9jUoCpQINXzBhmi3ASqKyPKOQP9qAlR+rfwU3aCkdR0vNu+
 +6PiFnLy0fnDA==
Message-ID: <sashiko-outbox-256304@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 06/31] drm/msm/dp: add support for sending VCPF
 packets in DP controller
To: "Yongxing Mou" <yongxing.mou@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208-msm-dp-mst-v10-6-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
 <20261208-msm-dp-mst-v10-6-22c4606f51ac@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 11:37:50 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/msm/dp: msm_dp_ctrl_push_vcpf() never clears
  REG_DP_MSTLINK_STATE_CTRL
- [Low] drm/msm/dp: inaccurate mst_lock comment on
  msm_dp_ctrl_push_vcpf()
--

commit 320e3abef8ff049e36cf87c08823c01e81e18dc8
Author: Abhinav Kumar <quic_abhinavk@quicinc.com>

drm/msm/dp: add support for sending VCPF packets in DP controller

This commit adds msm_dp_ctrl_push_vcpf() and VCPF completion interrupt
handling to trigger VC Payload Fill sequences before disabling MST
streams, and switches msm_dp_display_atomic_disable() to use it.

> diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp=
_ctrl.c
> index 33645eceb5bcf..dc89df73abe38 100644
> --- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
> +++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c

[ ... ]

> @@ -478,6 +525,35 @@ void msm_dp_ctrl_push_idle(struct msm_dp_ctrl *msm_d=
p_ctrl)
>  	drm_dbg_dp(ctrl->drm_dev, "mainlink off\n");
>  }
> =20
> +/* Must be called with msm_dp_mst::mst_lock held */
> +void msm_dp_ctrl_push_vcpf(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_d=
p_panel *msm_dp_panel)
> +{
> +	struct msm_dp_ctrl_private *ctrl;
> +	u32 state =3D 0x0;
> +
> +	ctrl =3D container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_c=
trl);
> +
> +	if (!ctrl->mst_mode) {
> +		msm_dp_ctrl_push_idle(msm_dp_ctrl);
> +		return;
> +	}

[Severity: Low]
Is this locking comment accurate for non-MST callers?  This function
handles !ctrl->mst_mode, and msm_dp_display_atomic_disable() calls it
without holding msm_dp_mst::mst_lock (which does not exist for SST/eDP).

Clarifying that mst_lock is only required when ctrl->mst_mode is set
would prevent future callers or lockdep assertions from assuming it is
held unconditionally.

> +
> +	if (msm_dp_panel->stream_id =3D=3D DP_STREAM_0)
> +		state |=3D DP_STATE_CTRL_DP0_PUSH_VCPF;
> +	else if (msm_dp_panel->stream_id =3D=3D DP_STREAM_1)
> +		state |=3D DP_STATE_CTRL_DP1_PUSH_VCPF;
> +	else
> +		state |=3D DP_MSTLINK_PUSH_VCPF;
> +
> +	reinit_completion(&ctrl->idle_comp);
> +
> +	msm_dp_write_stream_link(ctrl, msm_dp_panel->stream_id, REG_DP_STATE_CT=
RL, state);
> +
> +	if (!wait_for_completion_timeout(&ctrl->idle_comp,
> +			IDLE_PATTERN_COMPLETION_TIMEOUT_JIFFIES))
> +		pr_warn("PUSH_VCPF pattern timedout\n");
> +}

[Severity: Medium]
Should REG_DP_MSTLINK_STATE_CTRL be cleared to 0 after waiting for
idle_comp?

For streams 0 and 1, msm_dp_ctrl_on_stream() overwrites link_base +
REG_DP_STATE_CTRL via msm_dp_write_link(), clearing the PUSH_VCPF bits.
Because it does not use msm_dp_write_stream_link(), streams 2 and 3 never
have REG_DP_MSTLINK_STATE_CTRL cleared on re-enable.

Other non-reset paths like msm_dp_ctrl_set_psr() clear REG_DP_STATE_CTRL
to 0 after msm_dp_ctrl_push_idle().  If DP_MSTLINK_PUSH_VCPF is not
self-clearing, disabling and re-enabling stream 2 or 3 while another MST
stream stays active could leave it stuck in VCPF mode until link reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-msm-dp-mst=
-v10-0-22c4606f51ac@oss.qualcomm.com?part=3D6
