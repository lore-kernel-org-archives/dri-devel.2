Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D674E606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:34:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FcHV2s0l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 40F5810E6AE;
	Tue,  8 Dec 2026 11:34:21 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9961A10E6AE
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:34:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D9D846062A;
 Tue,  8 Dec 2026 11:34:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E41D1F0092B;
 Tue,  8 Dec 2026 11:34:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796729653;
 bh=+B2ng0AvDR21oqiRl9KhSunZYZaCW9VY6AyuVBztfAI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=FcHV2s0lD3PbEKjht3NmRIGKitTjWHSPqq6J0y1xSFntZEf93TQYhgIf3Fc3xyrtu
 lsci7EtaQKXn2gk1y27qQgmvZ8FLNHZxCQbTWAk0gn4YE0yWyEsfcI7IS+b81E/XqV
 9rGWfd9VgEAMtS2pK7bNnEWUsDvqG7yBnXWCxMPoSYmpF4ifpK/ur57BmVhKfkQLyz
 9yxrA6ptkHnL4KtCZDiNxo3eZbp29VeGYP4QvbPpSRiTnZZGMq2YIovHthLQ0zkUpW
 8QXbdRNFSOFAL6P5aR/L0nK0dwTBCXzpRpUHci4g/Ode5VtHVFaClYAE1cpaNXlsNG
 LtncPnyMkuLBA==
Message-ID: <sashiko-outbox-256291@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 19/31] drm/bridge_connector: suppress hotplug for
 IRQ_HPD without status changes
To: "Yongxing Mou" <yongxing.mou@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208-msm-dp-mst-v10-19-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
 <20261208-msm-dp-mst-v10-19-22c4606f51ac@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 11:34:13 +0000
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
- [High] drm/bridge_connector: unconditional detect() in handle_hpd()
  breaks bridges
- [Medium] drm/bridge_connector: IRQ_HPD suppression drops valid hotplug
  uevents
--

commit f304eadf9da7957e3eea84b30cee48f1236a9097
Author: Yongxing Mou <yongxing.mou@oss.qualcomm.com>

drm/bridge_connector: suppress hotplug for IRQ_HPD without status changes

This commit changes drm_bridge_connector_handle_hpd() to notify the bridge
chain first, re-run the bridge .detect() callback to update
connector->status, and suppress hotplug uevents for IRQ_HPD when the
status does not change.

> diff --git a/drivers/gpu/drm/display/drm_bridge_connector.c b/drivers/gpu=
/drm/display/drm_bridge_connector.c
> index c3db2fcc829a1..ae76cc17f407c 100644
> --- a/drivers/gpu/drm/display/drm_bridge_connector.c
> +++ b/drivers/gpu/drm/display/drm_bridge_connector.c
> @@ -160,15 +160,25 @@ static void drm_bridge_connector_handle_hpd(struct =
drm_bridge_connector *drm_bri
>  					    enum drm_connector_dp_event event)
>  {
>  	struct drm_connector *connector =3D &drm_bridge_connector->base;
> +	struct drm_bridge *detect =3D drm_bridge_connector->bridge_detect;
>  	struct drm_device *dev =3D connector->dev;
> +	enum drm_connector_status old_status, new_status;
> +	bool level_hpd;
> +	bool changed;
> =20
> -	mutex_lock(&dev->mode_config.mutex);
> -	connector->status =3D status;
> -	mutex_unlock(&dev->mode_config.mutex);
> +	level_hpd =3D event =3D=3D DRM_CONNECTOR_NO_EXTRA_STATUS;
> =20
>  	drm_bridge_connector_hpd_notify(connector, status, event);
> =20
> -	drm_kms_helper_connector_hotplug_event(connector);
> +	mutex_lock(&dev->mode_config.mutex);
> +	old_status =3D connector->status;
> +	new_status =3D detect ? detect->funcs->detect(detect, connector) : stat=
us;
> +	connector->status =3D new_status;
> +	changed =3D new_status !=3D old_status;
> +	mutex_unlock(&dev->mode_config.mutex);

[Severity: High]
Can calling detect->funcs->detect() unconditionally after
drm_bridge_connector_hpd_notify() leak runtime PM references in msm_dp and
break other bridge drivers?

On plug and SST IRQ_HPD, msm_dp_hpd_plug_handle() acquires a runtime PM
reference and sets dp->plugged =3D true.  msm_dp_bridge_detect() then calls
pm_runtime_resume_and_get() again and skips pm_runtime_put_sync() when
priv->plugged is true, leaking a PM reference and blocking runtime suspend.

On unplug, msm_dp_bridge_detect() wakes the controller right after
msm_dp_hpd_unplug_handle() and leaves AUX transfers enabled when phy_deinit
is false; if a DPCD read fails while priv->plugged is true, it also clears
priv->plugged so the next unplug returns early and skips teardown.

Bridges that already detect before drm_bridge_hpd_notify() now run
.detect() a second time under the device-wide dev->mode_config.mutex,
stalling KMS operations for up to 1,000 ms in __zynqmp_dp_bridge_detect()
and up to 200 ms of mdelay(10) busy-waiting in msm_hdmi_bridge_detect().

lt9611uxc_bridge_detect() unconditionally returns
connector_status_connected when hpd_supported is false, overwriting a
reported disconnect, and adv7511_detect() can rewrite HPD registers and
flip status back to disconnected right after adv7511_hpd_work().

Assigning connector->status =3D new_status directly also ignores
connector->force, overwriting user-forced connector states.

> +
> +	if (changed || level_hpd)
> +		drm_kms_helper_connector_hotplug_event(connector);

[Severity: Medium]
Does gating drm_kms_helper_connector_hotplug_event() on changed alone for
DRM_CONNECTOR_DP_IRQ_HPD drop valid connected-to-connected hotplug uevents?

When a downstream display on a DP SST branch device is swapped and signals
DS_PORT_STATUS_CHANGED over IRQ_HPD, msm_dp_irq_hpd_handle() updates the
EDID and increments connector->epoch_counter, while connector->status stays
connected.

Because this handler ignores connector->epoch_counter (unlike
check_connector_changed()), the uevent is suppressed and userspace is left
with stale modes.

Other connected-to-connected IRQ_HPD events that require a reprobe, such as
DP_TEST_LINK_VIDEO_PATTERN compliance requests and link-status transitions
to DRM_MODE_LINK_STATUS_BAD, are also dropped.

In dp_altmode_configured(), an initial USB-C DP AltMode plug with
pending_irq_hpd sends DRM_CONNECTOR_DP_IRQ_HPD (making level_hpd false), so
if an earlier detect already marked the connector connected, the initial
reprobe uevent is suppressed.

Updating connector->status directly without advancing
connector->epoch_counter on transitions also prevents later
drm_helper_probe_detect() calls from detecting the change.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-msm-dp-mst=
-v10-0-22c4606f51ac@oss.qualcomm.com?part=3D19
