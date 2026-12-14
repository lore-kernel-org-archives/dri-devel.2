Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A23B5606A337
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 22:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q/xQ2hNj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1CFB410E5CC;
	Mon, 14 Dec 2026 22:23:04 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2109510E5CC
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 22:22:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 25D1360A55;
 Mon, 14 Dec 2026 22:22:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE1E81F01564;
 Mon, 14 Dec 2026 22:22:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797286976;
 bh=jFfAc8FnLyJWXmvy4DMYH9gANtATVYc3rLrujO94mLY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Q/xQ2hNj0c07L4VRsKHu5vcr1LqMEjkPRs4XxtVgTJlELf/1IxsZezIyFPcWG3mCI
 0bgtZfvGFQVvp/zQkdpeBzb3qgvV/sBDBSgClgf3HWa1JYAqSMgj4VzgG3HtePw5Jm
 sx3PYw2d8zWcaum3ub4pCkpc0vMnV2CA1u9EZq9fgWVW5zBarMd+7lyaHjxy0hzZXo
 VHFKFSuJM2H7QL+Uoj5P3r9ICPpBPWEgMDfhZOQtFjZ7BqvmoYyaUjIO58NLJZ3X+0
 myZhj+YtLr2+XpwT+bfdROir5N7psvc11SEg+RJPFtdl2ZVQBkzWTwZLk6tnLVD3bu
 ThzrNOJFWgMiA==
Message-ID: <sashiko-outbox-269540@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/4] drm/msm/dp: reset AUX controller on hardware
 DP_AUX_ERR_TOUT
To: "Robert Ijtsma" <robertijtsma@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261214-drm-msm-dp-aux-resume-v5-4-335e447a02e4@gmail.com>
References: <20261214-drm-msm-dp-aux-resume-v5-0-335e447a02e4@gmail.com>
 <20261214-drm-msm-dp-aux-resume-v5-4-335e447a02e4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 22:22:56 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/msm/dp: msm_dp_aux_reset() on DP_AUX_ERR_TOUT races with
  HPD interrupts
--

commit 91bc027c26c33d90e7e043520ac01772dc274230
Author: Robert Ijtsma <robertijtsma@gmail.com>

drm/msm/dp: reset AUX controller on hardware DP_AUX_ERR_TOUT

This patch resets the DP AUX controller on hardware timeout interrupts
(DP_AUX_ERR_TOUT) in msm_dp_aux_transfer(), gated by
msm_dp_aux_should_reset().

> diff --git a/drivers/gpu/drm/msm/dp/dp_aux.c b/drivers/gpu/drm/msm/dp/dp_=
aux.c
> index 41586c634b82e..caa2a3dc7da0b 100644
> --- a/drivers/gpu/drm/msm/dp/dp_aux.c
> +++ b/drivers/gpu/drm/msm/dp/dp_aux.c
> @@ -454,6 +454,9 @@ static ssize_t msm_dp_aux_transfer(struct drm_dp_aux =
*msm_dp_aux,
>  			break;
>  		case DP_AUX_ERR_TOUT:
>  			ret =3D -ETIMEDOUT;
> +			/* A hardware timeout can leave the AUX controller stuck too */
> +			if (msm_dp_aux_should_reset(aux))
> +				msm_dp_aux_reset(aux);
>  			break;
>  		}
>  	}

[Severity: Medium]
Can this msm_dp_aux_reset() call race with HPD interrupts and clear a pendi=
ng
DP_DP_HPD_UNPLUG_INT?

Asserting DP_AUX_CTRL_RESET in msm_dp_aux_reset() holds reset for 1000-1100=
 us
and clears pending HPD interrupts in hardware.

On internal-HPD platforms, msm_dp_aux_should_reset() calls
msm_dp_aux_is_link_connected(), which returns true for both connected and
unplug-debounce states without checking pending HPD interrupt bits or
synchronizing with msm_dp_display_irq_handler():

msm_dp_aux_transfer()                 HPD hardware / <hardirq>
  ... (cable unplugged, HPD debouncing)
  DP_INTR_TIMEOUT completes aux->comp
  msm_dp_aux_should_reset(aux)
    msm_dp_aux_is_link_connected()
      -> non-zero (debounce state)
                                      unplug debounce finishes,
                                      latches DP_DP_HPD_UNPLUG_INT
  msm_dp_aux_reset(aux)
    asserts DP_AUX_CTRL_RESET
      for 1000-1100 us                <-- clears pending HPD interrupt
                                      msm_dp_display_irq_handler()
                                        misses DP_DP_HPD_UNPLUG_INT

drm_dp_dpcd_access() retries up to 32 times on -ETIMEDOUT without a delay,
repeating this window during a failing transfer.  Losing DP_DP_HPD_UNPLUG_I=
NT
leaves the DisplayPort connector stuck in the connected state with runtime =
PM
held, because DP bridges rely on DRM_BRIDGE_OP_HPD without polling.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-drm-msm-dp=
-aux-resume-v5-0-335e447a02e4@gmail.com?part=3D4
