Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F58F606A696
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 08:46:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i1N/o75a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA0D510E5CE;
	Wed, 30 Dec 2026 08:46:13 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5F81510E5CE
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 08:46:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 59628618F8;
 Wed, 30 Dec 2026 08:46:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5F751F000D9;
 Wed, 30 Dec 2026 08:46:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798620366;
 bh=9goX8ttq6qISHE9ZtIzJTfdiEAtM4wrATeaw0XUQXpU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=i1N/o75awxsRs3TIWCzTw5LUdeYDZQahNA++9ayNicBOoNWxUMZ+6vTlLVdO7kzlx
 MCIydwf1oJzGx0wWik8m8Ps6lb8g7RfSHZGkkci5jfFQ1qdW3JNW3w2nC9yUv5CBc8
 vaf9InDUJOzh8+CftnejpHK6ottfGjXTugSM7+k3i8Fp/I8E9iQPaocZ4ZF9YYGCTH
 TajfO28Ii7gz3V8nyjrhn7l0Ty6BaazglJhKgoiEEHH59QDd4H2vrUIoQ5pU6vL7Sv
 hOc7dhcmD4xTHjaxhfhllsRvhfGaT3PnowScG9Slr8Dj5p0zBLlrBVd1Q7IKq2Om8C
 wTKCueR8ZS37w==
Message-ID: <sashiko-outbox-292511@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] drm/msm/dpu: delete timeout timer when encoder
 is not busy
To: "River Zhou" <riverzhou2000@163.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <179861973820.18696.1014062924003890661@163.com>
References: <179861973715.18696.8491065538009957949@163.com>
 <179861973820.18696.1014062924003890661@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 08:46:05 +0000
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/msm/dpu: non-busy IRQ timer cancel fails to fix kickoff
  race
- [Medium] drm/msm/dpu: lockless timer_delete() races with kickoff and
  timer arming
- [Low] drm/msm/dpu: missing Fixes trailer for commit 95bbde1d0d07
- [Low] drm/msm/dpu: comment and commit message misstate frame_busy_mask
  state
--

commit acfe68467f08626ddafa6c234b788b7a4a4dd3d8
Author: River Zhou <riverzhou2000@163.com>

> drm/msm/dpu: delete timeout timer when encoder is not busy
>
> If the frame done IRQ arrives between dpu_encoder_kickoff() setting the
> busy bits and dpu_crtc_commit_kickoff() arming the frame done timer, the
> busy bits are already clear when the callback runs.  The timer is then
> never cancelled and later logs a spurious enc35 timeout pending, with a
> possible visual defect.  Cancel the pending timer in that path too.
> Signed-off-by: River Zhou <riverzhou2000@163.com>

[Severity: Low]
This looks like a bug fix for the race introduced when timer arming was
moved after kickoff.  Should this include:

  Fixes: 95bbde1d0d07 ("drm/msm/dpu: Start frame done timer after encoder k=
ickoff")

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/dr=
m/msm/disp/dpu1/dpu_encoder.c
> index f8165d55ba215..5a6eefc9d0825 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
> @@ -1572,6 +1572,18 @@ void dpu_encoder_frame_done_callback(
>  			| DPU_ENCODER_FRAME_EVENT_PANEL_DEAD)) {
> =20
>  		if (!dpu_enc->frame_busy_mask[0]) {
> +			/*
> +			 * dpu_crtc_commit_kickoff() marks the busy bits and
> +			 * then arms the frame done timer.  If the frame done
> +			 * IRQ arrives between those two steps, the busy bits
> +			 * are already clear here and the timer is left running
> +			 * until it fires a spurious timeout.  Cancel it now.
> +			 */

[Severity: Low]
Do this comment and the commit message accurately describe the control
flow?

_dpu_encoder_kickoff_phys() sets frame_busy_mask before triggering
kickoff, so an early frame done IRQ sees frame_busy_mask[0] non-zero and
takes the busy path rather than this branch.

Also, when an orphaned timer expires while idle,
dpu_encoder_frame_done_timeout() returns early with only DRM_DEBUG_KMS;
the spurious "enc timeout pending" error is logged later in
dpu_encoder_virt_atomic_disable().

> +			if (atomic_read(&dpu_enc->frame_done_timeout_ms)) {
> +				atomic_set(&dpu_enc->frame_done_timeout_ms, 0);
> +				timer_delete(&dpu_enc->frame_done_timer);
> +			}

[Severity: Medium]
Does this actually fix the kickoff-to-timer race for single-shot encoders?

CPU0                                    <hardirq>
dpu_crtc_commit_kickoff()
  dpu_encoder_kickoff()
    set_bit(..., frame_busy_mask)
                                        dpu_encoder_frame_done_callback()
                                          clear_bit(..., frame_busy_mask)
                                          timer_delete(&frame_done_timer)
  dpu_encoder_start_frame_done_timer()
    mod_timer(&frame_done_timer, ...)   <-- armed for completed frame

Because frame_busy_mask[0] is still set when the raced IRQ arrives, the
callback skips this branch and deletes a timer that is not yet armed.
This path only runs if a follow-up idle IRQ arrives, which never happens
for writeback or non-autorefresh command mode.

The orphaned timer then still triggers a spurious timeout in
dpu_encoder_virt_atomic_disable(), or expires during the next commit and
raises a false DPU_ENCODER_FRAME_EVENT_ERROR.  Protecting frame_busy_mask
and timer arming/cancellation with enc_spinlock would close the race.

[Severity: Medium]
Can this lockless timer_delete() disarm the watchdog of a newly kicked-off
frame or leave frame_done_timer armed after frame_done_timeout_ms is
zeroed?

CPU0                                    CPU1 (<hardirq>)
                                        dpu_encoder_frame_done_callback()
                                          if (!frame_busy_mask[0]) /* true =
*/
dpu_encoder_kickoff()
  set_bit(..., frame_busy_mask)
dpu_encoder_start_frame_done_timer()
  atomic_set(..., timeout_ms)
  mod_timer(&frame_done_timer, ...)
                                          atomic_set(..., 0)
                                          timer_delete(&frame_done_timer)
                                          <-- disarms new frame's watchdog

dpu_encoder_phys_vid_vblank_irq() drops enc_spinlock before calling
dpu_encoder_frame_done_callback(), and dpu_encoder_start_frame_done_timer()
takes no lock.  A periodic vblank IRQ can thus cancel a concurrent
kickoff's watchdog, disabling timeout recovery if hardware hangs.

Similarly, if this path runs between atomic_set() and mod_timer() in
dpu_encoder_start_frame_done_timer(), frame_done_timer is left pending
while frame_done_timeout_ms is 0.  dpu_encoder_virt_atomic_disable() then
skips timer_delete_sync(), risking a use-after-free of dpu_enc on unbind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179861973715.18696.=
8491065538009957949@163.com?part=3D1
