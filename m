Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C77E9606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 14:02:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8e0ZRVh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3520D10E304;
	Sun, 20 Dec 2026 14:02:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A356B10E304
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 14:02:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A7DAF60D6A;
 Sun, 20 Dec 2026 14:02:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B7951F000D9;
 Sun, 20 Dec 2026 14:02:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797775324;
 bh=Hkn8pIfmKh8g1QeZr8LgOrpooECkcOxN9jIZUl6Aukg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=c8e0ZRVhrStaxewfa2vVvttUzxOkWfXFPFAfNpxZ0t88vhvUhiEHwY5JR9Gz9eYiZ
 po7Lh4jckgRwfyzH+GfZlrGS5NHWNS9EdjHAMejANZFoeARczNmAuqiGXYLX1GcwL5
 I832b4JaNndgrfx7J4RBT+WJ4hyYEyVE9odoK8O7p0UKYSa09hP//ATONIfJ3ASOaT
 wMZfOlPNvaC68+6DPchwP3nLPOKvQV+RIeiK4gKxqJBL9wunVcVtQHu8WGZgw6gTun
 OlQEWtlS9U3et9upQJh6sfHsM1LAtq0gFSea7fGtjz51Wz152UCIF9KujJTASVse0j
 a+La/fmoPQD3w==
Message-ID: <sashiko-outbox-280409@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 12/15] drm/msm/dpu: flush DP DSC peripherals at each
 frame commit
To: "Balaji Kalkonda" <balaji.kalkonda@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261220-dp-dsc-v2-mst-v10-v2-12-2b43ad5759f6@oss.qualcomm.com>
References: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
 <20261220-dp-dsc-v2-mst-v10-v2-12-2b43ad5759f6@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 14:02:03 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] drm/msm/dpu: race and drift reading live display_info on DP
  commits
- [Medium] drm/msm/dpu: per-frame CEA VIC scan under IRQ-disabled
  enc_spinlock
- [Low] drm/msm/dpu: duplicate periph flush predicate and unused
  drm_edid.h
--

commit f6f43d1884725551c324cca5c34870dee8efa80b
Author: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>

drm/msm/dpu: flush DP DSC peripherals at each frame commit

This commit adds dpu_encoder_needs_commit_periph_flush() and calls
ctl->ops.update_pending_flush_periph() from _dpu_encoder_trigger_flush()
so DP DSC and YUV420 streams request a peripheral flush on every frame
commit.

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/dr=
m/msm/disp/dpu1/dpu_encoder.c
> index 0d1f9a982cba5..62b061f6379b4 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
> @@ -14,6 +14,7 @@
> =20
>  #include <drm/drm_atomic.h>
>  #include <drm/drm_crtc.h>
> +#include <drm/drm_edid.h>
>  #include <drm/drm_file.h>
>  #include <drm/drm_probe_helper.h>
>  #include <drm/drm_framebuffer.h>
> @@ -272,6 +273,19 @@ bool dpu_encoder_needs_periph_flush(struct dpu_encod=
er_phys *phys_enc)
>  	       msm_dp_needs_periph_flush(priv->kms->dp[disp_info->h_tile_instan=
ce[0]], mode);
>  }
> =20
> +static bool dpu_encoder_needs_commit_periph_flush(struct dpu_encoder_phy=
s *phys_enc)
> +{
> +	struct dpu_encoder_virt *dpu_enc =3D to_dpu_encoder_virt(phys_enc->pare=
nt);
> +
> +	if (!phys_enc->hw_intf || phys_enc->hw_intf->cap->type !=3D INTF_DP)
> +		return false;
> +
> +	return dpu_enc->dsc ||
> +		(dpu_enc->connector &&
> +		 drm_mode_is_420_only(&dpu_enc->connector->display_info,
> +				      &phys_enc->cached_mode));
> +}

[Severity: Medium]
Can reading dpu_enc->connector->display_info in
dpu_encoder_needs_commit_periph_flush() race with EDID updates?

_dpu_encoder_trigger_flush() runs on every frame commit under
kms->commit_lock and enc_spinlock, while EDID probing and HPD handlers
update connector->display_info under mode_config.mutex or
dp->plugged_lock.  drm_edid_connector_update() zeroes info->hdmi via
memset() in drm_reset_display_info() before repopulating y420_vdb_modes:

CPU0                                  CPU1
_dpu_encoder_trigger_flush()          msm_dp_mst_connector_get_modes()
  dpu_encoder_needs_commit_periph_flush()
                                        drm_edid_connector_update()
                                          drm_reset_display_info()
                                            memset(&info->hdmi, 0, ...)
    drm_mode_is_420_only()  <-- data race, reads zeroed y420_vdb_modes

If a commit hits that window on an active non-DSC YUV420 stream, it
skips update_pending_flush_periph() and drops the DP SDP peripheral
flush.  An HPD unplug that clears connector->display_info before
userspace disables the CRTC also drops peripheral flushes on subsequent
commits for the still-active stream.

Latching a needs_periph_flush flag once in
dpu_encoder_virt_atomic_enable() alongside dpu_enc->dsc and
dpu_enc->wide_bus_en (and clearing it on disable) would avoid both the
data race and mid-stream state drift.

[Severity: Low]
Does dpu_encoder_needs_commit_periph_flush() make
dpu_encoder_needs_periph_flush() redundant?

dpu_encoder_phys_vid_enable() is the sole caller of
dpu_encoder_needs_periph_flush() and only sets software pending bits
before _dpu_encoder_trigger_flush() runs on the enable commit.  Keeping
both leaves diverging helpers, as the older one ignores dpu_enc->dsc.

Unifying on a single latched flag at atomic enable would let
dpu_encoder_needs_periph_flush() and msm_dp_needs_periph_flush() be
removed.  Also, the new #include <drm/drm_edid.h> is unused since
drm_mode_is_420_only() comes from drm/drm_modes.h.

[ ... ]

> @@ -1688,6 +1702,10 @@ static void _dpu_encoder_trigger_flush(struct drm_=
encoder *drm_enc,
>  		return;
>  	}
> =20
> +	/* DP PPS and SDP updates need a peripheral flush on each commit. */
> +	if (ctl->ops.update_pending_flush_periph &&
> +	    dpu_encoder_needs_commit_periph_flush(phys))
> +		ctl->ops.update_pending_flush_periph(ctl, phys->hw_intf->idx);

[Severity: Medium]
Should drm_mode_is_420_only() be called on every frame commit while
holding enc_spinlock with IRQs disabled?

_dpu_encoder_kickoff_phys() holds enc_spinlock via spin_lock_irqsave()
across _dpu_encoder_trigger_flush().  For non-DSC DP or eDP displays,
drm_mode_is_420_only() calls drm_match_cea_mode(), which scans all 154
CEA VIC entries with mode copies and divisions for non-CEA modes.

That inflates IRQ-off spinlock hold time on every commit and contends
with dpu_encoder_phys_vid_vblank_irq(), which takes enc_spinlock from
hard IRQ context while holding the DPU-wide hw_intr->irq_lock.  Caching
the flag in dpu_encoder_virt_atomic_enable() avoids the per-frame scan.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-dp-dsc-v2-=
mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com?part=3D12
