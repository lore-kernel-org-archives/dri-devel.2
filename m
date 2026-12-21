Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B0DA606A337
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:21:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BYvKLiX2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B690110ED5B;
	Mon, 21 Dec 2026 08:21:16 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A37ED10ED5B
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 08:21:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BF80A60600;
 Mon, 21 Dec 2026 08:21:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 633AD1F000D9;
 Mon, 21 Dec 2026 08:21:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797841269;
 bh=SYwB45ml5bHTQkHIVHAEcLbZklJeaAAe6Dag4ifvxX4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=BYvKLiX2aP94ZaL94dp3G27wK22u7F21ZcGuxjUPyI86p+54wlUacH642HQ1F6/wZ
 bGLZWDjVp2TzhyGSO1YGlt1xQgTBBlZ7VpYcBqPGjesm2D3qStzmkFXt/W6JGUszs2
 VUJbqOSXNWuZKvoVljXFa4EKQCFdDyY34cJj1pze4aFsZ3h/jZN9TtoImdYy9kmWNI
 Hwz0fFtsVRAZ0qRNJrFavCnnuTckWFpZQMk1YvUmH9J5zMjDefzhst5eCkij7cQt5p
 NgQPwNH3Ip5dXx5V/j3NfQkdin6FB0fGLMkABq37BljqP59Hl3OrF8uPXfQN6TNsIO
 CB0YECE7ALKHg==
Message-ID: <sashiko-outbox-281200@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/msm/dpu: avoid division by zero for a
 zero-vrefresh mode
To: zzz4android@gmail.com
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261221080914.4731-2-zzz4android@gmail.com>
References: <20261221080914.4731-1-zzz4android@gmail.com>
 <20261221080914.4731-2-zzz4android@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 08:21:09 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/msm/dpu: 60 Hz fallback causes premature 83 ms frame-done
  timeouts
- [Medium] drm/msm/dpu: unratelimited per-frame DPU_ERROR() in
  start_frame_done_timer()
--

commit ab4bd00410e76e4e3c456ed50a9e241e46fb5bcc
Author: Peter Zmanovsky <zzz4android@gmail.com>

drm/msm/dpu: avoid division by zero for a zero-vrefresh mode

This commit guards the division in dpu_encoder_start_frame_done_timer()
against a zero return value from drm_mode_vrefresh() by logging an error
and falling back to 60 Hz.

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/dr=
m/msm/disp/dpu1/dpu_encoder.c
> index 0a6be69a3e83b..49850f8d1bb9a 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
> @@ -2133,10 +2133,24 @@ void dpu_encoder_start_frame_done_timer(struct dr=
m_encoder *drm_enc)
>  {
>  	struct dpu_encoder_virt *dpu_enc;
>  	unsigned long timeout_ms;
> +	unsigned int vrefresh;
> =20
>  	dpu_enc =3D to_dpu_encoder_virt(drm_enc);
> -	timeout_ms =3D DPU_ENCODER_FRAME_DONE_TIMEOUT_FRAMES * 1000 /
> -			drm_mode_vrefresh(&drm_enc->crtc->state->adjusted_mode);
> +	/*
> +	 * The mode is not required to be one of the modes advertised by the
> +	 * connector, and drm_mode_vrefresh() returns 0 for a degenerate mode
> +	 * (e.g. a clock too low for the given totals). The timeout is only a
> +	 * watchdog, so fall back to a sane value instead of dividing by zero.
> +	 */
> +	vrefresh =3D drm_mode_vrefresh(&drm_enc->crtc->state->adjusted_mode);
> +	if (!vrefresh) {
> +		DPU_ERROR("enc%d invalid vrefresh for mode %s\n",
> +			  drm_enc->base.id,
> +			  drm_enc->crtc->state->adjusted_mode.name);

[Severity: Medium]
Should this use DPU_ERROR_ENC_RATELIMITED() instead of DPU_ERROR()?

dpu_encoder_start_frame_done_timer() runs on every frame commit from
dpu_crtc_commit_kickoff() under kms->commit_lock.  A zero-vrefresh mode
persists across commits, so unratelimited pr_err() lets a local DRM
master flood the kernel log and delay timer arming on every frame.

> +		vrefresh =3D 60;
> +	}
> +
> +	timeout_ms =3D DPU_ENCODER_FRAME_DONE_TIMEOUT_FRAMES * 1000 / vrefresh;

[Severity: Medium]
Won't falling back to 60 Hz cause the frame-done timer to expire
mid-frame on every commit?

For a valid slow-clock mode where drm_mode_vrefresh() rounds down to 0,
the actual frame duration is over 2000 ms, while vrefresh =3D 60 gives an
83 ms timeout (5 * 1000 / 60).

When the timer fires, dpu_encoder_frame_done_timeout() captures a state
snapshot via msm_disp_snapshot_state() and dispatches
DPU_ENCODER_FRAME_EVENT_ERROR to dpu_crtc_frame_event_work(), which
drops bus bandwidth via dpu_core_perf_crtc_release_bw() during scanout.

Rejecting zero-vrefresh modes in dpu_crtc_mode_valid(), or using a lower
fallback such as 1 Hz, would avoid premature timeouts.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221080914.4731=
-1-zzz4android@gmail.com?part=3D1
