Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4D3F606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 23:42:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bR/Ru1bS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4EA0B10E8C9;
	Fri, 25 Dec 2026 23:42:23 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9DC5310E8C9
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 23:42:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 52FF7406B6;
 Fri, 25 Dec 2026 23:42:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 151F81F000D9;
 Fri, 25 Dec 2026 23:42:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798242137;
 bh=BlGKNop3c7cLaYPSFVBmdbn+aNiiT8Zt/PV7BBFodPk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=bR/Ru1bSSjYs/D0uQLEQ9JbHuISDm3fh8f4/4YDJue6dwrFZ8kMHlyyovBpB1KGnj
 aViLDWugLISxh8YwvB0fcJrFy29hLMad5HcfST5gbHh+BZXyWW/wjS18vVce0q0a7c
 durdQi1B9tQ72VWDHkrHLiV2HZ/308X+TzH9QmQytdBcFwbdrRL2vd76GPPRWdzK7l
 Xum292lkQbOpmzqcNyXq+geGWDKAQ/odzxxtdgLcYjRRftwBMDt5TpcoyGZswOh3yR
 nYq4OS/XWEwiFnu3sMD2ArgoOS94OiED9rn1r1h/smJNzYN8uZx/XQOeMPkCb6m+VZ
 hyOKdI81fydFw==
Message-ID: <sashiko-outbox-288528@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/6] drm/msm/dp: re-read EDID on demand in get_modes
 when blob is missing
To: "Gianfranco Mariotti" <gianfranco.mariotti94@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261225232936.23323-5-gianfranco.mariotti94@gmail.com>
References: <20261225232936.23323-1-gianfranco.mariotti94@gmail.com>
 <20261225232936.23323-5-gianfranco.mariotti94@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 23:42:16 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] drm/msm/dp: msm_dp_display_get_modes() can clear
  audio_supported while active
- [Medium] drm/msm/dp: data race on audio_supported between get_modes
  and audio disable
- [Low] drm/msm/dp: msm_dp_display_get_modes() reads private
  connector->edid_blob_ptr
- [Low] drm/msm/dp: unlocked read and TOCTOU on connector->force in HPD
  handler
--

commit ec6276b20b9381c8f6034c5ec1de30084e19b0dc
Author: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

drm/msm/dp: re-read EDID on demand in get_modes when blob is missing

This commit re-reads the EDID in msm_dp_display_get_modes() when a sink
is plugged in and connector->edid_blob_ptr is NULL, and suppresses the
EDID read failure log in msm_dp_display_process_hpd_high() when
connector->force is DRM_FORCE_OFF.

> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp=
/dp_display.c
> index fdaf91bcfbc94..3f8fca1bb2742 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -290,7 +290,8 @@ static int msm_dp_display_process_hpd_high(struct msm=
_dp_display_private *dp)
>  	drm_edid_connector_update(connector, drm_edid);
> =20
>  	if (!drm_edid) {
> -		DRM_ERROR("panel edid read failed\n");
> +		if (connector->force !=3D DRM_FORCE_OFF)
> +			DRM_ERROR("panel edid read failed\n");

[Severity: Low]
Is this read of connector->force safe without dev->mode_config.mutex?

msm_dp_display_process_hpd_high() runs from the HPD path after
drm_bridge_connector_handle_hpd() has unlocked dev->mode_config.mutex,
while sysfs status_store() updates connector->force under that mutex:

CPU0 (HPD IRQ)                     CPU1 (sysfs status_store)
msm_dp_display_process_hpd_high()
  drm_edid_read_ddc()
    /* sees DRM_FORCE_OFF,
     * returns NULL */
                                   lock(&dev->mode_config.mutex)
                                   connector->force =3D 0;
                                   unlock(&dev->mode_config.mutex)
  if (connector->force !=3D
      DRM_FORCE_OFF)               <-- data race / TOCTOU
    DRM_ERROR(...)

This is a data race on connector->force and leaves a TOCTOU window after
drm_edid_read_ddc(), which can still emit a spurious error or suppress a
real EDID read failure.

[ ... ]

> @@ -936,8 +938,21 @@ int msm_dp_display_get_modes(struct msm_dp *dp)
>  	}
> =20
>  	msm_dp_display =3D container_of(dp, struct msm_dp_display_private, msm_=
dp_display);
> +	connector =3D msm_dp_display->panel->connector;
> =20
> -	return drm_edid_connector_add_modes(msm_dp_display->panel->connector);
> +	guard(mutex)(&msm_dp_display->plugged_lock);
> +
> +	if (msm_dp_display->plugged && msm_dp_display->link->sink_count &&
> +	    !connector->edid_blob_ptr) {

[Severity: Low]
Should this avoid reading connector->edid_blob_ptr directly?

struct drm_connector documents edid_blob_ptr as internal to DRM core
("This must not be used by drivers directly.").  Gating the re-read on
!connector->edid_blob_ptr also prevents debugfs edid_override updates
from taking effect while a sink is already plugged, because
drm_edid_override_set() does not clear connector->edid_blob_ptr.

Calling drm_edid_connector_add_modes() first and only re-reading when it
returns zero modes, or reading the EDID via standard DRM helpers in the
probe path, would avoid accessing this internal field.

> +		const struct drm_edid *drm_edid;
> +
> +		drm_edid =3D drm_edid_read_ddc(connector, &msm_dp_display->aux->ddc);
> +		drm_edid_connector_update(connector, drm_edid);
> +		msm_dp_display->audio_supported =3D connector->display_info.has_audio;
> +		drm_edid_free(drm_edid);

[Severity: Medium]
Can overwriting audio_supported here break audio teardown while a stream
is active?

Forcing the connector off via sysfs clears connector->edid_blob_ptr
without stopping an active DP audio stream.  When modes are probed after
re-enabling detection, a transient NULL from drm_edid_read_ddc() clears
display_info.has_audio and sets audio_supported to false.

On later disable, msm_dp_display_audio_notify_disable() calls
msm_dp_display_handle_plugged_change(..., false), which skips
drm_connector_hdmi_audio_plugged_notify() when audio_supported is false.
msm_dp_audio_shutdown() is then never called to complete dp->audio_comp,
stalling teardown for 5 seconds with an "audio comp timeout" error.

[Severity: Medium]
Does this write to audio_supported race with unlocked teardown reads?

In non-blocking atomic commits on commit_work,
msm_dp_display_atomic_post_disable_helper() calls
msm_dp_display_audio_notify_disable() before msm_dp_display_disable()
takes dp->plugged_lock, and without holding mode_config.mutex:

CPU0 (get_modes)                   CPU1 (commit_work)
lock(&dp->plugged_lock)            msm_dp_display_atomic_post_disable()
  drm_edid_read_ddc()                msm_dp_display_audio_notify_disable()
  drm_edid_connector_update()          msm_dp_display_handle_plugged_change=
()
  dp->audio_supported =3D ...              if (dp->audio_supported)  <-- ra=
ce
unlock(&dp->plugged_lock)

Because the two paths share no lock, this is a data race on
audio_supported; if teardown observes false, it skips the audio
disconnect notification and stalls for 5 seconds on dp->audio_comp.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225232936.2332=
3-1-gianfranco.mariotti94@gmail.com?part=3D4
