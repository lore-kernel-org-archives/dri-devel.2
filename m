Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E97A606A33E
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 18:19:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YG3RoTjg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 077E510E2F0;
	Tue,  8 Dec 2026 18:19:05 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E1C9E10E2F0
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 18:18:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 0C4DD60E89;
 Tue,  8 Dec 2026 18:18:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6BAE1F0092B;
 Tue,  8 Dec 2026 18:18:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796753937;
 bh=8o21YPcEaeMCBIGRiEIrqCZo9y6jXDe9IppYnJ3TE0Q=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=YG3RoTjgg7JGbhmtFBz9d357Eewq5qClU9ud/rS3j6R23Yq3cxpItwgj/yey8j6pg
 Uh2e6elxF4lxPfSTX4SanszEBheuSegCe6BlIafkVueTi/2xS3R1oQ1NLaILPFe0bZ
 S2+pHXJq3Le5ldig1vYq8ca5hDmT5kE/Uc8+GpmAgwwDFAR0UmQMdle1otulTcHqz8
 XMluBpfR0MFocMvtqPicb2vgeIhnDrwg7V1/2c7IxCepzgLtbz/JZ9ftIHgEIvV28F
 6NXHH0E6tTOYL+0XjF8oWe1IkQGtOfL0f+JZHcEh+cw+BIoo0hBVPwvwmQLqITsxMb
 zlwpcywGzuIAw==
Message-ID: <sashiko-outbox-257246@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/msm/dp: read the sink again when its EDID was dropped
To: "Zhongyuan Zhang" <zhongyuan026@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208-upstream-dp-edid-reread-v1-1-6d5ffb426191@gmail.com>
References: <20261208-upstream-dp-edid-reread-v1-1-6d5ffb426191@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 18:18:57 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/msm/dp: unlocked edid_blob_ptr access in
  msm_dp_hpd_plug_handle()
- [High] drm/msm/dp: re-running msm_dp_display_process_hpd_high()
  disrupts active links
- [Medium] drm/msm/dp: forced-on connectors bypass
  msm_dp_hpd_plug_handle() and lose EDID
- [Low] drm/msm/dp: duplicated HPD-high setup in
  msm_dp_hpd_plug_handle()
--

commit 1d813f0fcc4c6ff551aaa4c54a9598cf8728ef08
Author: Zhongyuan Zhang <zhongyuan026@gmail.com>

drm/msm/dp: read the sink again when its EDID was dropped

When msm_dp_hpd_plug_handle() is called for an already plugged sink whose
connector has no EDID blob, this commit re-runs AUX/PHY setup and
msm_dp_display_process_hpd_high() without taking another runtime PM
reference.

> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp=
/dp_display.c
> index 3493cffb989a3..62ed46042ed42 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -418,8 +418,16 @@ static int msm_dp_hpd_plug_handle(struct msm_dp_disp=
lay_private *dp)
> =20
>  	guard(mutex)(&dp->plugged_lock);
> =20
> -	if (dp->plugged)
> -		return 0;
> +	if (dp->plugged) {
> +		/* EDID dropped by the probe helper, e.g. forced off: read it again */
> +		if (dp->msm_dp_display.connector->edid_blob_ptr)
> +			return 0;

[Severity: High]
Can reading connector->edid_blob_ptr here without dev->mode_config.mutex
race with concurrent EDID updates or sysfs readers?

struct drm_connector::edid_blob_ptr is DRM-internal and protected by
dev->mode_config.mutex.  On HPD IRQ or USB-C hotplug,
drm_bridge_connector_handle_hpd() unlocks mode_config.mutex before calling
drm_bridge_connector_hpd_notify() -> msm_dp_hpd_plug_handle().

When msm_dp_display_process_hpd_high() then calls
drm_edid_connector_update() -> drm_property_replace_global_blob() without
mode_config.mutex, it drops the old blob reference before replacing the
pointer, racing with sysfs drm_edid_connector_property_show():

CPU0 (HPD IRQ)                      CPU1 (probe / sysfs edid)
drm_bridge_connector_handle_hpd()
  unlock(&mode_config.mutex)
  msm_dp_hpd_plug_handle()
    edid_blob_ptr =3D=3D NULL
    msm_dp_display_process_hpd_high()
      ... (AUX / DDC reads) ...     probe sets edid_blob_ptr =3D blob1
                                    drm_edid_connector_property_show()
                                      lock(&mode_config.mutex)
                                      edid =3D edid_blob_ptr->data
      drm_edid_connector_update()
        drm_property_blob_put(blob1)
                                      memcpy(..., edid, ...)
                                        <-- use-after-free

Concurrent unlocked updates can also double free old_blob.  Taking
mode_config.mutex inside msm_dp_hpd_plug_handle() under dp->plugged_lock
would invert lock order with drm_helper_probe_single_connector_modes() ->
drm_bridge_connector_detect_ctx() -> msm_dp_hpd_plug_handle().

> +
> +		msm_dp_aux_enable_xfers(dp->aux, true);
> +		msm_dp_display_host_phy_init(dp);
> +
> +		return msm_dp_display_process_hpd_high(dp);
> +	}

[Severity: High]
Will re-running msm_dp_display_process_hpd_high() here disrupt an already
active or training DisplayPort link?

Any sink without a readable EDID, or a connector forced off and back to
detect before userspace disables the CRTC, leaves edid_blob_ptr NULL.
This path then runs without checking whether the link is active, training,
or forced off.

msm_dp_display_process_hpd_high() toggles LTTPR mode in
drm_dp_lttpr_init(), overwrites link and panel state, and zeroes trained
phy_params in msm_dp_link_reset_phy_params_vx_px() without locking
against active streaming or msm_dp_ctrl_link_train_1(), dropping the link.

On EDID-less sinks, every connector probe will also repeat failing AUX/DDC
retries while holding dev->mode_config.mutex.  While connector->force is
DRM_FORCE_OFF, drm_edid_read_ddc() returns NULL immediately, so HPD events
keep re-initializing the PHY while forced off.

[Severity: Medium]
Does handling EDID recovery only in msm_dp_hpd_plug_handle() miss
connectors re-enabled with "on" or "on-digital" through sysfs?

When connector->force is DRM_FORCE_ON or DRM_FORCE_ON_DIGITAL,
drm_helper_probe_single_connector_modes() skips drm_helper_probe_detect()
and calls drm_bridge_connector_force_ctx(), which returns 0 for DP bridges
without invoking hpd_notify.  As a result, the connector stays without an
EDID and falls back to 640x480 modes.

Providing the EDID via the bridge .edid_read callback (DRM_BRIDGE_OP_EDID)
or reading it in get_modes would cover forced-on transitions as well.

[Severity: Low]
Can the duplicated setup calls in this branch be avoided?

msm_dp_aux_enable_xfers(), msm_dp_display_host_phy_init(), and
msm_dp_display_process_hpd_high() duplicate the calls immediately below,
and the early return skips the trailing drm_dbg_dp() log.  Guarding only
pm_runtime_resume_and_get() with if (!dp->plugged) avoids the duplication.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-upstream-d=
p-edid-reread-v1-1-6d5ffb426191@gmail.com?part=3D1
