Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC4AC606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:40:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oIWjtmXj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2430310E4FD;
	Wed, 30 Dec 2026 06:40:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D3B0E10E671
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:40:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BD1B6422BE;
 Wed, 30 Dec 2026 06:40:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 431251F000D9;
 Wed, 30 Dec 2026 06:40:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798612840;
 bh=XxAtF+ILp3HabD0q79rxD3bfU0NjFQzDwKNJd2I16FE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=oIWjtmXjxaU/SIgpTqaxN6403WtbUkr3diSHxLZXFNDxXNxi9w++SjqEOja/fZS5P
 CgYv8ASxJTm3cbXoa9iK99Y4YMJjyG6uxxEmjAZ2L+t3QlaHp85FL7JZDEmWYs8QKZ
 GbFIq2Jgyxc7X7XwqMLEPh35/brd1bN72idjusF9B2CO7rRoiuwwD1O10iDP7/wWop
 iNrVCEVMKPTzw4Ne6oEaMkd0V6IMFVz0s3ScBTqHqG5XAE1AlvrN7SAAkoPDtWQBln
 iXYjEBTGgccuDLg/Rf5CihkwHCqYrRzDKORva5/Jyi+7S6U2VKn/NiF1+G4/r0Rnww
 uIQS6dU9utfNg==
Message-ID: <sashiko-outbox-292372@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 17/25] drm/msm/dcp: Integrate the DSI bridge with KMS
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-17-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
 <20261230-jshekhar-dcp-v4-v5-17-a036104d5bbf@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 06:40:39 +0000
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

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] drm/msm/dcp: CRTC disable sends HFI commands after bridge
  closes session
- [High] drm/msm/dcp: dcp_crtc_clear_session() races with async vblank
  disable work
- [Medium] drm/msm/dcp: split session locking races disable with DCS
  transfers
- [Medium] drm/msm/dcp: atomic_begin() opens session before plane
  disable hooks
- [Medium] drm/msm/dcp: atomic_disable() writes teardown error into new
  crtc->state
- [Medium] drm/msm/dcp: dcp_plane_atomic_check() takes dsi_lock under
  pipe_alloc_obj
- [Low] drm/msm/dcp: commit message claims bridge setup/teardown absent
  from diff
--

commit 1851c79be93bd7f5c6a675712874e42927a0b762
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

> drm/msm/dcp: Integrate the DSI bridge with KMS
>
> Connect the DCP DSI host and panel bridge to the DCP KMS
> pipeline. Without bridge integration, DRM cannot create display
> sessions, attach connectors, or run the bridge enable and disable
> sequence for atomic commits.
>
> Set up and tear down the bridge and CRTC relationship, pass panel
> configuration through KMS, and connect bridge-backed display operations
> to the DCP HFI commands.
>
> Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

[Severity: Low]
Does this commit message match what the patch changes?

The description talks about attaching connectors and setting up and tearing
down the bridge/CRTC relationship, but this diff only adds the bridge lookup
helpers (dcp_dpu_kms_prepare_crtc_session() and dcp_dpu_kms_needs_dirtyfb())
along with their CRTC and plane call sites and dcp_crtc_clear_session().

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_crtc.c b/drivers/gpu/drm/msm/dcp=
/dcp_crtc.c
> index 527a73fb566ac..8b1d92f6c2ad7 100644
> --- a/drivers/gpu/drm/msm/dcp/dcp_crtc.c
> +++ b/drivers/gpu/drm/msm/dcp/dcp_crtc.c
> @@ -153,6 +153,14 @@ static void dcp_crtc_atomic_begin(struct drm_crtc *c=
rtc,
>  		return;
>  	}
> =20
> +	if (drm_atomic_crtc_needs_modeset(crtc->state)) {
> +		ret =3D dcp_dpu_kms_prepare_crtc_session(dcp_kms, crtc);
> +		if (ret) {
> +			cstate->hfi_error =3D ret;
> +			return;
> +		}
> +	}
> +
>  	if (!dcp_crtc_get_session(crtc, &session_id)) {
>  		cstate->hfi_error =3D -ENODEV;
>  		return;

[Severity: Medium]
Can opening the new HFI session here cause plane disable hooks to detach a
layer from the new session?

msm_atomic_commit_tail() calls drm_atomic_helper_commit_planes(dev, state, =
0)
without DRM_PLANE_COMMIT_NO_DISABLE_AFTER_MODESET, and atomic_begin() runs
before any plane atomic_disable() or atomic_update() hooks.  On an
active-to-active modeset where a previously visible plane is disabled or
reassigned to a different pipe, dcp_plane_submit_disable() checks
dcp_crtc_get_session(old_state->crtc, &session_id) to skip detaching after
session teardown.

Because dcp_crtc_atomic_begin() has already published the fresh session,
dcp_plane_submit_disable() sends a synchronous
HFI_PROPERTY_DISPLAY_DETACH_LAYER for the old pipe against the new session.
That can fail the modeset commit via cstate->hfi_error if firmware rejects
detaching an unattached pipe, or detach a pipe that another plane already
attached in the same commit.

[ ... ]

> @@ -753,6 +761,7 @@ static void dcp_crtc_atomic_disable(struct drm_crtc *=
crtc,
> =20
>  	drm_crtc_vblank_off(crtc);
>  	dcp_crtc_clear_vblank_timestamp(to_dcp_crtc(crtc));
> +	dcp_crtc_clear_session(crtc);
>  }

[Severity: High]
Does deferring dcp_crtc_clear_session() to the end of
dcp_crtc_atomic_disable() cause HFI commands to target a closed session?

drm_atomic_helper_commit_modeset_disables() runs disable_outputs(), which
executes bridge atomic_disable and atomic_post_disable before CRTC
atomic_disable.  By the time dcp_crtc_atomic_disable() runs,
dcp_dsi_bridge_atomic_post_disable() has already sent DISPLAY_POST_DISABLE
and cleared dsi_bridge->session_open, leaving dcp_crtc->session_valid set.

Because dcp_crtc_get_session() still returns the closed session_id,
dcp_crtc_atomic_disable() sends dcp_hfi_crtc_set_bw(..., 0),
dcp_hfi_crtc_set_power_mode(..., HFI_MODE_DPMS_OFF), and VSYNC
deregistration via drm_crtc_vblank_off() against an already-closed firmware
session.  Since those use async HFI sends, firmware rejections are not
caught synchronously, risking dropped bandwidth release or DPMS errors.

[Severity: High]
Can dcp_crtc_clear_session() race with the asynchronous vblank disable work
queued by drm_crtc_vblank_off()?

dcp_crtc_funcs uses msm_crtc_disable_vblank without a .sync_vblank hook, so
drm_crtc_vblank_off() queues vblank_ctrl_worker() onto priv->kms->wq and
returns immediately:

CPU0 (atomic commit)              kworker (priv->kms->wq)
dcp_crtc_atomic_disable()
  drm_crtc_vblank_off()
    msm_crtc_disable_vblank()
      queue_work(priv->kms->wq)
  dcp_crtc_clear_session()
                                  vblank_ctrl_worker()
                                    dcp_crtc_vblank(crtc, false)
                                      dcp_crtc_get_session() <-- -ENODEV

On a plain disable, dcp_crtc_vblank() sees session_valid =3D=3D false and d=
rops
HFI_EVENT_VSYNC deregistration.  On an active-to-active modeset, the delayed
worker can instead run after dcp_crtc_atomic_begin() publishes the new
session and deregister HFI_EVENT_VSYNC on the newly opened session.

[Severity: Medium]
Can a concurrent DCS transfer reopen the same session_id while
dcp_crtc_atomic_disable() is still issuing HFI commands without
dsi_bridge->session_lock?

dcp_dsi_bridge_atomic_post_disable() clears dsi_bridge->session_open and
drops session_lock before dcp_crtc_atomic_disable() runs, while
dcp_crtc->session_valid stays true with session_id =3D=3D fw_display_id.
dcp_hfi_display_enable() always returns display_id as the session_id:

CPU0 (atomic disable)             CPU1 (panel/backlight DCS)
dcp_dsi_bridge_atomic_post_disable()
  session_open =3D false
  unlock(session_lock)
                                  dcp_dsi_host_transfer()
                                    lock(session_lock)
                                    dcp_hfi_display_enable()
                                      /* reuses fw_display_id */
dcp_crtc_atomic_disable()
  dcp_crtc_get_session() =3D=3D true
  dcp_hfi_crtc_set_bw(..., 0)     <-- targets active DCS session
  dcp_hfi_crtc_set_power_mode(...)

Sending SET_BW(0), HFI_MODE_DPMS_OFF, and VSYNC deregistration onto an
active temporary DCS session can corrupt firmware session state.

[Severity: Medium]
On an active-to-active modeset, can teardown errors in
dcp_crtc_atomic_disable() pollute the new CRTC state and suppress the new
frame commit?

drm_atomic_helper_swap_state() has already swapped crtc->state to the new
state before modeset disables run, so to_dcp_crtc_state(crtc->state) in
dcp_crtc_atomic_disable() is the incoming state.  If dcp_hfi_crtc_set_bw(0)
or dcp_hfi_crtc_set_power_mode(HFI_MODE_DPMS_OFF) returns an error, it sets
cstate->hfi_error on the new state.

dcp_crtc_atomic_begin() does not reset cstate->hfi_error, so
dcp_crtc_atomic_flush() and dcp_crtc_commit_kickoff() will suppress the new
mode's commit even when all new-mode HFI commands succeed.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_plane.c b/drivers/gpu/drm/msm/dc=
p/dcp_plane.c
> index b9036209f66f9..bf3a6719f0196 100644
> --- a/drivers/gpu/drm/msm/dcp/dcp_plane.c
> +++ b/drivers/gpu/drm/msm/dcp/dcp_plane.c
> @@ -835,6 +835,9 @@ static int dcp_plane_atomic_check(struct drm_plane *p=
lane,
>  		}
>  	}
> =20
> +	pstate->needs_dirtyfb =3D crtc_state->active &&
> +		dcp_dpu_kms_needs_dirtyfb(dcp_kms, new_state->crtc);
> +
>  	return 0;
>  }

[Severity: Medium]
Can taking bridge->dsi_lock inside dcp_plane_atomic_check() stall atomic
checks across all CRTCs during a non-blocking modeset?

dcp_plane_atomic_check() acquires the global cross-CRTC lock
dcp_kms->pipe_alloc_obj.lock before calling dcp_dpu_kms_needs_dirtyfb(),
which takes bridge->dsi_lock on every active visible plane just to read a
static-after-attach mode flag.

Meanwhile, an asynchronous modeset commit runs dcp_crtc_atomic_begin() ->
dcp_dsi_bridge_prepare_session(), which holds bridge->dsi_lock across
synchronous dcp_hfi_dsi_configure() firmware IPC (up to three 1000 ms
completions).  Any concurrent DRM_MODE_ATOMIC_TEST_ONLY or flip check on
another display will then block behind pipe_alloc_obj.lock until the
firmware IPC completes.  Caching the command-mode flag at attach time would
avoid taking dsi_lock on the per-plane check path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-jshekhar-d=
cp-v4-v5-0-a036104d5bbf@oss.qualcomm.com?part=3D17
