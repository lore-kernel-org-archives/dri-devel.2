Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C3A1606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:33:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oFdcPe2m
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CF91F10E7C2;
	Wed,  9 Dec 2026 12:33:50 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B4AAD10E7C2
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 12:33:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 975DF61400;
 Wed,  9 Dec 2026 12:33:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CDDA1F00936;
 Wed,  9 Dec 2026 12:33:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796819623;
 bh=JMJz52XfxjnBLXgEKF1uj6mk9mkk2Yycz8Vsudr/JHk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=oFdcPe2mvF290CpPmBDGPxYpz0jztwu624iVuapssYcngNeSpo0kzGqEW3pPHBhAK
 Jvocgftv2oEyB1hygUQ7+9rdW79utRB/N0fo7n0fFRCrE668tZqNrWluzZlFA5hpTs
 /ETyObRfFjfzzNLbMUDJvFec5XHMlBbP1D6ROop7JbCOXbJlc1MNmaK+OYNCXRtSba
 9OKFFX/DNGg9wvq5b46USibAbGAPYmM+7cApqSHJIEcL+NSnWo95eE74LJi1J57Zo0
 anNI37yWPlIfcRuTO2Le1zoQx96QV9HTCMeKq5BohpLlGRlRMJsma+iYlXjcJrOKHi
 yG7E5+Xvvy93w==
Message-ID: <sashiko-outbox-258738@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/msm/dp: retry eDP link training when no fallback
 can carry the mode
To: "Jesse Casco" <jesse.casco@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261209122226.85817-1-jesse.casco@gmail.com>
References: <20261209122226.85817-1-jesse.casco@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 12:33:42 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/msm/dp: msm_dp_ctrl_on_link() trains unfit rate when lane
  fallback fits
- [Medium] drm/msm/dp: early break bypasses eDP retries at 1 lane or RBR
--

commit 3914d8cb41b7acf01afdb742121b0dd56392e3d8
Author: Jesse Casco <jesse.casco@gmail.com>

drm/msm/dp: retry eDP link training when no fallback can carry the mode

This commit adds a bandwidth check to msm_dp_ctrl_on_link() for eDP so
that after a failed link training attempt, the previous link parameters
are kept for retry when neither the downshifted link nor half its lanes
at the maximum rate can carry the active mode.

> diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp=
_ctrl.c
> index abd3dcdad03c2..f285e7a4e227b 100644
> --- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
> +++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c

[ ... ]

> @@ -2472,6 +2488,27 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp=
_ctrl,
>  			msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
>  		}
> =20
> +		/*
> +		 * A reduced link that can't carry the mode may still train, but
> +		 * it leaves an eDP panel dark. Lower rates at this lane count
> +		 * only lose bandwidth, and dropping lanes restores the maximum
> +		 * rate, so if neither can carry the mode, retry the previous
> +		 * link when it can.
> +		 */
> +		if (is_edp &&
> +		    msm_dp_ctrl_link_fits_mode(panel, pixel_rate, prev_params.rate,
> +					       prev_params.num_lanes) &&
> +		    !msm_dp_ctrl_link_fits_mode(panel, pixel_rate, params->rate,
> +						params->num_lanes) &&
> +		    !msm_dp_ctrl_link_fits_mode(panel, pixel_rate,
> +						panel->link_info.rate,
> +						params->num_lanes / 2)) {
> +			*params =3D prev_params;
> +			drm_dbg_dp(ctrl->drm_dev,
> +				   "no fallback can carry the mode, keeping rate=3D%u num_lanes=3D%u=
\n",
> +				   params->rate, params->num_lanes);
> +		}
> +
>  		rc =3D msm_dp_ctrl_reinitialize_mainlink(ctrl, panel);

[Severity: Medium]
Can this still train an under-bandwidth eDP link when halving the lanes
at panel->link_info.rate fits the mode?

When a rate downshift produces an unfit link while params->num_lanes / 2
at panel->link_info.rate still fits, this guard is skipped without
advancing to lane downshift.  The next iteration then trains the unfit
rate.

For example, on a 2-lane HBR2 panel running 1920x1080@60Hz at 24 bpp
(3.564 Gbps), downshifting from 2xHBR to 2xRBR (2.592 Gbps) leaves
1xHBR2 (4.32 Gbps) viable.  Training 2xRBR leaves the panel dark if it
succeeds, or overwrites prev_params with the unfit link if it fails.

When a reduced eDP link cannot carry the mode, calling
msm_dp_ctrl_link_lane_down_shift() directly if half the lanes at
panel->link_info.rate fit, and restoring prev_params otherwise, would
avoid training unfit rates.

[Severity: Medium]
Are eDP retries bypassed when the link is already at 1 lane or RBR?

In the DP_TRAINING_1 and DP_TRAINING_2 branches above, a negative return
from msm_dp_ctrl_link_lane_down_shift() or
msm_dp_ctrl_link_rate_down_shift() breaks out of the loop with
-ECONNRESET before reaching this check.

For example, a 1-lane eDP panel hitting a transient channel equalization
failure in DP_TRAINING_2 gets zero retries even though no lower fallback
exists.

Keeping prev_params for eDP instead of breaking early would handle
1-lane and RBR links, provided msm_dp_ctrl_clear_training_pattern()
still runs on the DP_TRAINING_2 path before reinitializing the mainlink.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209122226.8581=
7-1-jesse.casco@gmail.com?part=3D1
