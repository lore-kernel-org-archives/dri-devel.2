Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE9CD606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 23:39:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mlNhv+X4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2F51610E8C4;
	Fri, 25 Dec 2026 23:39:46 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5420010E8C4
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 23:39:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 89E0C60243;
 Fri, 25 Dec 2026 23:39:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 229B01F000D9;
 Fri, 25 Dec 2026 23:39:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798241978;
 bh=PDQPJP466R3ptFH1y1wANlMe6F1rDVX2ZrZanCTFz34=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mlNhv+X4VC5lDasn0ZeLbHQpdBVf+r9ybRF3bo2ra/uj6TchOg40/AEkg6Ci2BDxO
 gpVPLaWdWE7S+jRww+19kAhFOL09MwO9/o//4C9qQKOMoXe2TwaT7X8ehaFiL248F3
 QKcVw9I4TW8q5q3Y1FWDNrNb94paEC/vXyY9rcc7K9cMGUN971m+YSxHeZ5KIi354o
 ClZ0Kfnd1zdBI9mT5b4rts3kQ3lcvDLKj9ksUUpKmjKCoeNmBV53K4LxY1SaaGk55z
 6i1edpqxA8KXgEAge29zA7V8xWsOikbAe0R3qr4DJF3pdxI1jH1TnfBALw0xc+XYvg
 wRmmN1YMMZKyg==
Message-ID: <sashiko-outbox-288525@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/5] drm/msm/dp: reinit video_comp and guard stream
 state on link maintenance
To: "Gianfranco Mariotti" <gianfranco.mariotti94@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261225232445.23102-5-gianfranco.mariotti94@gmail.com>
References: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
 <20261225232445.23102-5-gianfranco.mariotti94@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 23:39:37 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/msm/dp: missing stream, clock, and timeout guards in PSR
  path
--

commit be9ee963a06f90ee5e61e90849328bf015655e9c
Author: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

drm/msm/dp: reinit video_comp and guard stream state on link maintenance

This commit tracks SST stream state in ctrl->stream_state, guards link
maintenance against inactive streams and MST mode, reinitializes
ctrl->video_comp before link maintenance and PSR exit, and serializes
stream and PSR transitions under dp->plugged_lock.

> diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp=
_ctrl.c
> index dd28a26300b9a..03e256a99e88b 100644
> --- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
> +++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c

[ ... ]

> @@ -2162,8 +2183,10 @@ void msm_dp_ctrl_set_psr(struct msm_dp_ctrl *msm_d=
p_ctrl,
>  		msm_dp_ctrl_psr_mainlink_enable(ctrl);
> =20
>  		msm_dp_ctrl_psr_exit(ctrl);
> +		reinit_completion(&ctrl->video_comp);
>  		msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, DP_STATE_CTRL_SEND_VIDEO);
> -		msm_dp_ctrl_wait4video_ready(ctrl);
> +		if (!msm_dp_ctrl_wait4video_ready(ctrl))
> +			ctrl->stream_state[panel->stream_id] =3D DP_STREAM_ON;
>  		msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, 0);
>  	}
>  }

[Severity: Medium]
Can the new reinit_completion(&ctrl->video_comp) and stream_state update he=
re
stall or corrupt ctrl->stream_state[] when PSR runs without an idle stream?

If PSR entry times out on ctrl->psr_op_comp, msm_dp_ctrl_set_psr() sends
PSR_EXIT and returns early without pushing idle or disabling the mainlink.
DRM still enters self-refresh, so the next PSR exit reinitializes video_comp
and stalls for 500 ms on a mainlink that never left video mode.

Neither msm_dp_display_set_psr() nor msm_dp_ctrl_set_psr() checks
active_stream_mask or ctrl->link_clks_on.  If msm_dp_display_enable() faile=
d,
PSR exit can still set DP_STREAM_ON on an inactive stream, and it persists
across teardown because msm_dp_ctrl_off_link() never clears stream_state[].

If msm_dp_display_prepare_link() failed, ctrl->link_clks_on is false and the
link_base accesses run unclocked.

Checking active_stream_mask in msm_dp_display_set_psr(), checking
link_clks_on and stream_state[] in msm_dp_ctrl_set_psr(), and clearing
stream_state[] in msm_dp_ctrl_off_link() would close these paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225232445.2310=
2-1-gianfranco.mariotti94@gmail.com?part=3D4
