Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A77A606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VXY2NLA/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CC92A10F9B0;
	Tue,  8 Dec 2026 11:35:36 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5F64010F9C8
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:35:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 893FF609E6;
 Tue,  8 Dec 2026 11:35:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DB751F00A04;
 Tue,  8 Dec 2026 11:35:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796729729;
 bh=54OmJ3bY+3odFzHv0qbiPCDPcRe9UDEniPnuFdea6Sk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=VXY2NLA/n/ZS0/B9GmeY5X3Bo4dDzDgzM33IjWOteumnBYnPzItxxyn/y4qp7mkgU
 HpIP8xJijV1WLd+WCreMDEpMvONwqEIggIYe6uZqDlHhxkKiKno5ragl5JCAHwiLsx
 g17chVI2qjx/hahj/y6HiGIaNwiYEzJVuq2dXRkWtoYmYHQGNWJHcxDGQfAMGeZyh8
 JLE30O+2Fpf8G7LmFsTk3r9u1BGD51yc9EY2hZGiwKp8ni7VEl+ignPdy2O8onuuJ5
 czz8Taa/0r+WqhumfdoUsQ8YeyTw4zIRpGoCCJmrtJQATNU7zg3EUGJHi1ty5uWByi
 6QDkjmYJJcIJA==
Message-ID: <sashiko-outbox-256293@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 02/31] drm/msm/dp: add support to send ACT packets
 for MST
To: "Yongxing Mou" <yongxing.mou@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208-msm-dp-mst-v10-2-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
 <20261208-msm-dp-mst-v10-2-22c4606f51ac@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 11:35:28 +0000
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
- [High] drm/msm/dp: unbounded msleep() in msm_dp_ctrl_mst_send_act()
- [Medium] drm/msm/dp: race on ctrl->mst_mode and REG_DP_MST_ACT with
  HPD handling
--

commit 4e6564e0eacc513d669950a99303fb25df783e05
Author: Abhinav Kumar <quic_abhinavk@quicinc.com>

drm/msm/dp: add support to send ACT packets for MST

This commit adds msm_dp_ctrl_mst_send_act() and REG_DP_MST_ACT to trigger
and verify DP MST ACT packets during stream enable and disable, along with
mst_mode/mst_active state tracking in dp_ctrl and dp_display.

> diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp=
_ctrl.c
> index 185d2dd55feb6..86b6e79913e3c 100644
> --- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
> +++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c

[ ... ]

> @@ -244,6 +245,37 @@ static int msm_dp_aux_link_configure(struct drm_dp_a=
ux *aux,
>  	return err;
>  }
> =20
> +int msm_dp_ctrl_mst_send_act(struct msm_dp_ctrl *msm_dp_ctrl,
> +			     struct msm_dp_panel *panel)
> +{
> +	struct msm_dp_ctrl_private *ctrl;
> +	const struct drm_display_mode *mode;
> +	u32 frame_time_ms;
> +
> +	ctrl =3D container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_c=
trl);
> +
> +	if (!ctrl->mst_mode)
> +		return 0;
> +
> +	mode =3D &panel->msm_dp_mode.drm_mode;
> +	frame_time_ms =3D DIV_ROUND_UP_ULL((u64)mode->htotal * mode->vtotal,
> +					 mode->clock) + 1;
> +
> +	msm_dp_write_link(ctrl, REG_DP_MST_ACT, 0x1);
> +	/* make sure ACT signal is performed */
> +	wmb();
> +
> +	msleep(frame_time_ms);

[Severity: High]
Can frame_time_ms cause an unbounded uninterruptible sleep in msleep()?

Userspace with DRM_MASTER can submit a mode via DRM_IOCTL_MODE_ATOMIC with
htotal and vtotal up to 65535 and mode->clock as low as 1 kHz (2 kHz on
wide-bus SoCs), since drm_mode_validate_basic(), dpu_crtc_mode_valid(), and
clk_rcg2_dp_determine_rate() do not reject these values.

With mode->clock =3D 1 kHz, frame_time_ms evaluates to 0xfffe0002, which
__msecs_to_jiffies() treats as a negative int and converts to
MAX_JIFFY_OFFSET (and 2 kHz on wide-bus SoCs still sleeps for ~25 days).
This blocks the atomic commit thread in TASK_UNINTERRUPTIBLE while holding
DRM modeset locks, wedging the display subsystem and triggering hung-task
warnings.

Since REG_DP_MST_ACT self-clears once hardware sends 4 ACT headers, polling
it with readl_poll_timeout() and a bounded timeout would avoid arbitrary
sleeps.

> +
> +	/* Hardware clears this bit after sending 4 ACT headers */
> +	if (msm_dp_read_link(ctrl, REG_DP_MST_ACT)) {
> +		drm_dbg_dp(ctrl->drm_dev, "MST ACT trigger complete failed\n");
> +		return -EINVAL;
> +	}

[Severity: Medium]
As reported by Dmitry Baryshkov on v7 [1], are ctrl->mst_mode and this
REG_DP_MST_ACT read serialized against HPD teardown?

DRM atomic commits do not hold dp->plugged_lock, while HPD handling does
not hold DRM modeset locks.  While msm_dp_ctrl_mst_send_act() sleeps in
msleep(frame_time_ms), a hot-swap and sink IRQ_HPD can reach
msm_dp_ctrl_off_link() and gate the mainlink clocks before the read:

CPU0                              CPU1
msm_dp_ctrl_on_stream()           msm_dp_bridge_hpd_notify()
  msm_dp_ctrl_mst_send_act()        lock(&dp->plugged_lock)
    msm_dp_write_link(...)          ...
    msleep(frame_time_ms)           msm_dp_ctrl_process_phy_test_request()
                                      msm_dp_ctrl_off_link()
                                        msm_dp_ctrl_reset()
                                        ctrl->mst_mode =3D false
                                        msm_dp_ctrl_link_clk_disable()
    msm_dp_read_link(...,
      REG_DP_MST_ACT)  <-- unclocked register read

Reading REG_DP_MST_ACT from link_base while link clocks are disabled can
hang the SoC bus.

Separately, msm_dp_display_enable() reads msm_dp_display->mst_active
without dp->plugged_lock and passes it to msm_dp_ctrl_on_stream(), which
writes ctrl->mst_mode.  Racing with HPD unplug or plug updating mst_active
can corrupt ctrl->mst_mode across active streams and mismatch SST vs MST
configuration and ACT signaling.

[1] https://lore.kernel.org/r/y446bfbdgsqqwuu3masamj33cvcksp2xdeltvaeojpolg=
ga3fg@awtfd4bgpy7h

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-msm-dp-mst=
-v10-0-22c4606f51ac@oss.qualcomm.com?part=3D2
