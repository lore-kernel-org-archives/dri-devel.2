Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 496C2606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:31:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RCV2k2Ah
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC0C010F420;
	Thu, 24 Dec 2026 06:30:54 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A5AE910F420
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:30:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D214D6117E;
 Thu, 24 Dec 2026 06:30:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 208C41F000D9;
 Thu, 24 Dec 2026 06:30:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798093847;
 bh=T9Oz0T+dpymdcBhByem0Aq/yt0U4w/dwVRCCiMiIT38=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=RCV2k2AhcGwzTMrsdAB3x+NyNRl0WgapoVFMFyLYhRdQQROGX1+MYAoDnvX3QHKHX
 /h9/qHih5Ce8I4DwDWe4iHJlLmDSQizqA0qz9kUASwGILHTCgSeVT2ySFgAuUBAaJw
 4wfMR8DOPTqTck+kYsQBr4aqEtw22HH/DjyysOXoKJFmKYMsS8JLQrR/xBwgEosAb+
 tACKRzrGArdw1qg5Ll5s/kmWgvwd75ow3D/Mz1AbxKruvD89yoPkVinHh5Fz3Pfi/b
 /cP9KJqrgP64+bRSopCC1CmtfHSLJ9dfQCwUWR+bIcNunt3AyyN/8PDebvri8k3OF2
 vk0Ib5WPqVTyA==
Message-ID: <sashiko-outbox-286937@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 17/25] drm/msm/dcp: Integrate the DSI bridge with KMS
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-17-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-17-cc623f1deaa0@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 06:30:46 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [High] drm/msm/dcp: bridge post_disable clears session before CRTC
  disable
- [Medium] drm/msm/dcp: unlocked const-cast write to
  plane->state->needs_dirtyfb
- [Medium] drm/msm/dcp: dcp_crtc_atomic_begin() opens session on
  non-modeset commits
- [Medium] drm/msm/dcp: skipped drm_crtc_vblank_on() on session error
  corrupts refcount
- [Medium] drm/msm/dcp: per-frame session_lock in
  dcp_crtc_atomic_begin() stalls flips
- [Medium] drm/msm/dcp: data race on dsi_device->dsc in
  prepare_session() and check
- [Medium] drm/msm/dcp: unlocked session access in bridge
  pre_enable/enable()
- [Medium] drm/msm/dcp: unlocked dsi_device read in
  dcp_dpu_kms_needs_dirtyfb()
- [Low] drm/msm/dcp: stale needs_dirtyfb retained on inactive CRTC or
  hidden planes
- [Low] drm/msm/dcp: commit message claims bridge setup/teardown absent
  from diff
--

commit 6c0b66b5632008101ab648321e1ce28db29a1f67
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Integrate the DSI bridge with KMS

This commit adds dcp_dpu_kms_prepare_crtc_session() and
dcp_dpu_kms_needs_dirtyfb() to look up the DSI bridge for a CRTC and calls
them from dcp_crtc_atomic_begin() and dcp_crtc_atomic_check().

> Set up and tear down the bridge and CRTC relationship, pass panel
> configuration through KMS, and connect bridge-backed display operations
> to the DCP HFI commands.

[Severity: Low]
Does this commit message match what the patch actually changes?

This patch only adds dcp_dpu_kms_prepare_crtc_session() and
dcp_dpu_kms_needs_dirtyfb() along with their two call sites in dcp_crtc.c.
Bridge setup, teardown, and connector attachment are not implemented here.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_crtc.c b/drivers/gpu/drm/msm/dcp=
/dcp_crtc.c
> index 8a03dca280376..07536e0cc4282 100644
> --- a/drivers/gpu/drm/msm/dcp/dcp_crtc.c
> +++ b/drivers/gpu/drm/msm/dcp/dcp_crtc.c

[ ... ]

> @@ -149,6 +150,12 @@ static void dcp_crtc_atomic_begin(struct drm_crtc *c=
rtc,
>  		return;
>  	}
> =20
> +	ret =3D dcp_dpu_kms_prepare_crtc_session(dcp_kms, crtc);
> +	if (ret) {
> +		cstate->hfi_error =3D ret;
> +		return;
> +	}
> +
>  	if (!dcp_crtc_get_session(crtc, &session_id)) {

[Severity: High]
Does tearing down the bridge session in dcp_dsi_bridge_atomic_post_disable()
turn the cleanup in dcp_crtc_atomic_disable() into dead code?

In the DRM atomic helper disable sequence (disable_outputs()), bridge
post_disable always runs before CRTC atomic_disable.  When
dcp_dsi_bridge_atomic_post_disable() runs, it sends DISPLAY_POST_DISABLE
and calls dcp_dsi_bridge_clear_session(), which clears
dcp_crtc->session_valid.

When dcp_crtc_atomic_disable() executes next, dcp_crtc_get_session() always
returns false.  As a result, every CRTC disable skips zeroing bandwidth and
core clock votes, skips sending HFI_MODE_DPMS_OFF, and causes
drm_crtc_vblank_off() -> dcp_crtc_vblank() to fail with -ENODEV without
deregistering HFI_EVENT_VSYNC.

[Severity: Medium]
Can calling dcp_dpu_kms_prepare_crtc_session() unconditionally in
dcp_crtc_atomic_begin() open a half-initialized session on a non-modeset
commit?

If an earlier modeset enable failed (for example,
dcp_dsi_bridge_atomic_enable() rolled back session_open to false),
crtc->state->active stays true while session_open is false.  On the next
plane-only update, dcp_crtc_atomic_begin() reopens the HFI session and
publishes session_id, but drm_atomic_helper_commit_modeset_enables() skips
CRTC and bridge enable callbacks because drm_atomic_crtc_needs_modeset() is
false.

Without dcp_dsi_bridge_atomic_enable() running DISPLAY_POST_ENABLE and
registering HFI_EVENT_FRAME_SCAN_START, every subsequent frame commit stalls
for 500 ms in dcp_crtc_wait_for_commit_done().  Should session preparation
be gated on drm_atomic_crtc_needs_modeset()?

[Severity: Medium]
Can a dcp_dpu_kms_prepare_crtc_session() failure during modeset re-enable
corrupt the DRM vblank refcount?

After a CRTC disable, drm_crtc_vblank_off() leaves vblank->inmodeset set and
vblank->refcount at 1.  If dcp_dpu_kms_prepare_crtc_session() fails on the
next modeset enable, dcp_crtc->session_valid stays false and
dcp_crtc_atomic_enable() returns early before calling drm_crtc_vblank_on().

Later in msm_atomic_commit_tail(), vblank_get() ignores -EINVAL from
drm_crtc_vblank_get(), while vblank_put() still calls drm_crtc_vblank_put()
and decrements the inmodeset sentinel refcount to 0.  On the next successful
modeset enable, drm_crtc_vblank_on_config() decrements vblank->refcount
again, underflowing it to -1.

[Severity: Medium]
Does calling dcp_dpu_kms_prepare_crtc_session() before
dcp_crtc_get_session() introduce per-frame lock contention on
dsi_bridge->session_lock?

Every active page flip and async cursor commit runs dcp_crtc_atomic_begin()
while holding kms->commit_lock, and dcp_dsi_bridge_prepare_session()
unconditionally acquires dsi_bridge->session_lock just to check
session_open.  Meanwhile, dcp_dsi_host_transfer() holds session_lock across
synchronous HFI DCS transfers with a 10-second timeout, so runtime panel
backlight updates or ESD checks can stall frame flips.

Checking dcp_crtc_get_session() first and only calling
dcp_dpu_kms_prepare_crtc_session() when no session is open would avoid
taking session_lock on steady-state commits.

[ ... ]

> @@ -573,6 +583,8 @@ static int dcp_crtc_atomic_check(struct drm_crtc *crt=
c,
>  	if (!crtc_state->enable || !crtc_state->active)
>  		return 0;
> =20
> +	needs_dirtyfb =3D dcp_dpu_kms_needs_dirtyfb(dcp_kms, crtc);
> +

[ ... ]

> @@ -595,6 +607,15 @@ static int dcp_crtc_atomic_check(struct drm_crtc *cr=
tc,
>  	}
> =20
>  	dcp_crtc_aggregate_bw(crtc_state, true);
> +	drm_atomic_crtc_state_for_each_plane_state(plane, pstate, crtc_state) {
> +		struct dcp_plane_state *dcp_pstate;
> +
> +		if (!pstate->visible)
> +			continue;
> +
> +		dcp_pstate =3D to_dcp_plane_state((struct drm_plane_state *)pstate);
> +		dcp_pstate->needs_dirtyfb =3D needs_dirtyfb;
> +	}

[Severity: Medium]
Can casting away const on pstate here race with a concurrent atomic ioctl on
a sibling plane and corrupt live committed plane state?

When a plane attached to the CRTC is not part of the current atomic state
(for example, during a single-plane update or CRTC property change),
drm_atomic_crtc_state_for_each_plane_state() falls back to the live
committed plane->state without holding plane->mutex:

CPU0                                  CPU1
dcp_crtc_atomic_check()
  /* holds crtc->mutex only */
                                      drm_atomic_get_plane_state()
                                        drm_modeset_lock(&plane->mutex)
  pstate =3D plane->state /* fallback */
  dcp_pstate->needs_dirtyfb =3D ...
                                        dcp_plane_atomic_duplicate_state()
                                          ... =3D old_pstate->needs_dirtyfb
                                          <-- data race

Writing into a live committed plane->state (including during
DRM_MODE_ATOMIC_TEST_ONLY or failed commits) also breaks the pairing between
dcp_plane_prepare_fb() and dcp_plane_cleanup_fb(), which both pass
pstate->needs_dirtyfb to adjust the msm_fb->dirtyfb refcount.  Computing
needs_dirtyfb on mutable new plane states in dcp_plane_atomic_check() would
avoid both issues.

[Severity: Low]
Can planes retain a stale needs_dirtyfb flag when the CRTC is inactive or
the plane is clipped offscreen?

dcp_plane_atomic_duplicate_state() copies needs_dirtyfb from the old plane
state, and dcp_plane_atomic_check() never resets it.  Because
dcp_crtc_atomic_check() returns early when !crtc_state->active and skips
!pstate->visible planes, a plane moved from a command-mode CRTC while
invisible or attached to an inactive CRTC keeps needs_dirtyfb =3D true.

Since dcp_plane_prepare_fb() unconditionally passes pstate->needs_dirtyfb to
msm_framebuffer_prepare(), msm_fb->dirtyfb is spuriously incremented and
DIRTYFB ioctls trigger unnecessary synchronous commits.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c b/drivers/gpu/drm/msm/=
dcp/dcp_dpu_kms.c
> index 44b1c2200aee8..61a4d85653594 100644
> --- a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c
> +++ b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c
> @@ -7,6 +7,27 @@
>  #include <drm/drm_crtc.h>
> =20
>  #include "dcp_dpu_kms.h"
> +#include "dcp_dsi_bridge.h"
> +
> +int dcp_dpu_kms_prepare_crtc_session(struct dcp_dpu_kms *dcp_kms,
> +				     struct drm_crtc *crtc)
> +{
> +	u32 i;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(dcp_kms->dsi_bridge); i++) {
> +		struct dcp_dsi_bridge *bridge =3D dcp_kms->dsi_bridge[i];
> +
> +		if (!bridge)
> +			continue;
> +		if (dcp_dpu_kms_get_crtc(dcp_kms, bridge->fw_display_id) !=3D crtc)
> +			continue;
> +
> +		return dcp_dsi_bridge_prepare_session(bridge,
> +						      &crtc->state->adjusted_mode);
> +	}
> +
> +	return -ENODEV;
> +}

[Severity: Medium]
Can calling dcp_dsi_bridge_prepare_session() from commit_work cause a data
race on *dsi_bridge->dsi_device->dsc with dcp_dsi_bridge_atomic_check()?

On a nonblocking modeset commit, DRM modeset locks are dropped before
commit_work calls dcp_dsi_bridge_prepare_session(), which overwrites
*dsi_bridge->dsi_device->dsc under session_lock.  A concurrent
DRM_MODE_ATOMIC_TEST_ONLY or modeset check only holds DRM modeset locks:

CPU0 (commit_work)                    CPU1 (atomic check)
/* modeset locks already dropped */
dcp_crtc_atomic_begin()
  dcp_dpu_kms_prepare_crtc_session()
    dcp_dsi_bridge_prepare_session()
      lock(&dsi_bridge->session_lock)
                                      drm_atomic_helper_check_modeset()
                                        /* holds DRM modeset locks */
                                        dcp_dsi_bridge_atomic_check()
      *dsi_device->dsc =3D state->dsc
                                          state->dsc =3D *dsi_device->dsc
                                          <-- data race

This allows a torn read of struct drm_dsc_config on DSC-capable panels,
corrupting DSC validation or computed PPS and link-clock parameters.

[Severity: Medium]
Now that dcp_dsi_bridge_prepare_session() can set session_open =3D true, do
dcp_dsi_bridge_atomic_pre_enable() and dcp_dsi_bridge_atomic_enable() race
with dcp_dsi_host_transfer() by accessing session state without
session_lock?

dcp_dsi_bridge_atomic_pre_enable() reads dsi_bridge->session_open without
session_lock, and dcp_dsi_bridge_atomic_enable() runs post-enable, event
registration, and error-rollback teardown before acquiring session_lock:

CPU0                                  CPU1
dcp_dsi_bridge_atomic_enable()
  /* no session_lock held */
  dcp_hfi_display_post_enable()
  /* on error rollback: */
  dcp_hfi_display_disable()
                                      dcp_dsi_host_transfer()
                                        lock(&dsi_bridge->session_lock)
                                        if (dsi_bridge->session_open)
                                          dcp_hfi_dcs_transfer()
                                          <-- races with teardown
  dcp_hfi_display_post_disable()
  lock(&dsi_bridge->session_lock)
  dsi_bridge->session_open =3D false

An asynchronous DCS transfer (such as a backlight update or ESD check) can
therefore submit HFI commands on a session being concurrently post-enabled
or torn down in firmware.

[ ... ]

> +bool dcp_dpu_kms_needs_dirtyfb(struct dcp_dpu_kms *dcp_kms,
> +			       struct drm_crtc *crtc)
> +{
> +	u32 i;
> +
> +	for (i =3D 0; i < ARRAY_SIZE(dcp_kms->dsi_bridge); i++) {
> +		struct dcp_dsi_bridge *bridge =3D dcp_kms->dsi_bridge[i];
> +
> +		if (!bridge ||
> +		    dcp_dpu_kms_get_crtc(dcp_kms, bridge->fw_display_id) !=3D crtc)
> +			continue;
> +
> +		return bridge->dsi_device &&
> +			!(bridge->dsi_device->mode_flags & MIPI_DSI_MODE_VIDEO);
> +	}
> +
> +	return false;
> +}

[Severity: Medium]
Can the unlocked double read of bridge->dsi_device race with
dcp_dsi_host_detach() and trigger a NULL pointer dereference?

dcp_dsi_host_detach() calls component_del() and then clears
dsi_bridge->dsi_device =3D NULL without holding any lock.  Because
msm_drm_uninit() calls drm_dev_unregister() rather than drm_dev_unplug(),
in-flight DRM_IOCTL_MODE_ATOMIC ioctls on already-open file descriptors are
not drained:

CPU0                                  CPU1
dcp_crtc_atomic_check()
  dcp_dpu_kms_needs_dirtyfb()
    if (bridge->dsi_device)
                                      dcp_dsi_host_detach()
                                        component_del(...)
                                          drm_dev_unregister(...)
                                        dsi_bridge->dsi_device =3D NULL
    bridge->dsi_device->mode_flags
    <-- NULL pointer dereference

If panel teardown also frees the mipi_dsi_device concurrently, this becomes
a use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-jshekhar-d=
cp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com?part=3D17
