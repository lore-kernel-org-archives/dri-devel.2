Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D1E606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 23:48:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kgCLfyvG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4424610E8D9;
	Fri, 25 Dec 2026 23:48:15 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 414E410E8D9
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 23:48:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 68F3A6091C;
 Fri, 25 Dec 2026 23:48:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04D641F000DA;
 Fri, 25 Dec 2026 23:48:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798242488;
 bh=off7/Hk/O6CjOmDJFm4wURj5khMnwKpiN4Pfu1wrDrc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kgCLfyvGpmBuUuVzksU16wG2bVIEF5s8t7MboxMK2RgL+ofypuvpEK239AAEfxQ7s
 8qeBL2gyuZd4H0dtneLZ/o/tZKJZCBvruSUnvU5DOjvGAbcz5dtuzCMtRAYQLaDLm0
 UlyRGLLgquXv6F8t7Teh8PF3yChiUr0tpCn60lTtTAP44Qqw4jyjKlLK6tdIEwYick
 ILxhjHelo/pFP1Upp0aBoQtt/0SjTN5kfyy9mSXxhp+bHeCAbyfHsvOl6z1DhG3Vu7
 2df/FI/6TSi/A1sla1LzztqgsqiW6i+9i3p7F0X+Bjkdxkaa/JlqkrxYO0ZmtVfWaz
 2oA9ju7PHDtWg==
Message-ID: <sashiko-outbox-288535@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/6] drm/msm/dp: fix HPD plugged, AUX gate, and
 runtime PM tracking
To: "Gianfranco Mariotti" <gianfranco.mariotti94@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261225232936.23323-3-gianfranco.mariotti94@gmail.com>
References: <20261225232936.23323-1-gianfranco.mariotti94@gmail.com>
 <20261225232936.23323-3-gianfranco.mariotti94@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 23:48:07 +0000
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
- [Medium] drm/msm/dp: dongle unplug triggers 32-to-64 AUX retry stall
  under locks
- [Low] drm/msm/dp: premature sink_count reset strands stale dongle
  state on AUX error
--

commit 3a8b4a04303d07ef15b3affa54f55850be79d53a
Author: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

drm/msm/dp: fix HPD plugged, AUX gate, and runtime PM tracking

This patch updates HPD plug/unplug handling, connector detection, and
link/stream enablement to keep dp->plugged, AUX transfer enablement, and
runtime PM references in sync, and adds a dongle check in
msm_dp_bridge_hpd_notify() to keep dp->plugged set when only the
downstream monitor is unplugged.

> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp=
/dp_display.c
> index 9925eae78ebe7..ed271d52f20d6 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c

[ ... ]

> @@ -542,10 +570,13 @@ static int msm_dp_irq_hpd_handle(struct msm_dp_disp=
lay_private *dp)
>  	if (!rc) {
>  		sink_request =3D dp->link->sink_request;
>  		drm_dbg_dp(dp->drm_dev, "sink_request=3D%d\n", sink_request);
> -		if (sink_request & DS_PORT_STATUS_CHANGED)
> +		if (sink_request & DS_PORT_STATUS_CHANGED) {
>  			rc =3D msm_dp_display_process_hpd_high(dp);
> -		else
> +			if (rc =3D=3D -ENOTCONN)
> +				msm_dp_display_clear_downstream_sink(dp);
> +		} else {
>  			rc =3D msm_dp_display_handle_irq_hpd(dp);
> +		}
>  	}

[Severity: Low]
Can an AUX read failure in msm_dp_link_process_request() strand stale
downstream sink state across subsequent disconnect notifications?

In msm_dp_link_parse_sink_status_field(), link->msm_dp_link.sink_count is
overwritten with 0 before drm_dp_dpcd_read_link_status() or
msm_dp_link_parse_request() runs:

drivers/gpu/drm/msm/dp/dp_link.c:msm_dp_link_parse_sink_status_field() {
    ...
		link->msm_dp_link.sink_count =3D ret;
	} else {
		link->msm_dp_link.sink_count =3D 1;
	}

	ret =3D drm_dp_dpcd_read_link_status(link->aux,
					   link->link_status);
	if (ret < 0) {
		DRM_ERROR("DP link status read failed\n");
		return ret;
	}
    ...
}

If DP_SINK_COUNT reads 0 and the following AUX read fails,
msm_dp_link_process_request() returns an error and msm_dp_irq_hpd_handle()
skips msm_dp_display_clear_downstream_sink().  Later disconnect
notifications then hit msm_dp_display_is_dongle_plugged(), which returns
true without clearing downstream state once dp->link->sink_count is
already 0.

This leaves the previous monitor's link_params, EDID, subconnector
property, and audio state in place until the dongle itself is unplugged,
so msm_dp_display_mode_valid() filters a newly attached monitor's modes
against stale link parameters.  Commit "drm/msm/dp: dispatch native
IRQ_HPD directly to msm_dp_irq_hpd_handle()" fixes the -ENOTCONN path in
msm_dp_irq_hpd_handle(), while this premature sink_count update remains.

[ ... ]

> @@ -1764,6 +1797,35 @@ void msm_dp_bridge_hpd_disable(struct drm_bridge *=
bridge)
>  	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
>  }
> =20
> +static bool msm_dp_display_is_dongle_plugged(struct msm_dp_display_priva=
te *dp)
> +{
> +	u32 hpd_link_status;
> +	bool phy_deinit;
> +	int sink_count;
> +
> +	if (!dp->plugged || !dp->link->has_sink_count)
> +		return false;
> +
> +	hpd_link_status =3D msm_dp_aux_is_link_connected(dp->aux);
> +	if (!dp->link->sink_count && hpd_link_status !=3D ISR_DISCONNECTED)
> +		return true;
> +
> +	phy_deinit =3D msm_dp_display_host_phy_init(dp);
> +	sink_count =3D drm_dp_read_sink_count(dp->aux);
> +	if (sink_count < 0 || (sink_count > 0 && dp->link->sink_count)) {
> +		if (phy_deinit)
> +			msm_dp_display_host_phy_exit(dp);
> +		return false;
> +	}
> +
> +	if (!sink_count && dp->link->sink_count) {
> +		msm_dp_link_set_sink_count(dp->link, 0);
> +		msm_dp_display_clear_downstream_sink(dp);
> +	}
> +
> +	return true;
> +}

[ ... ]

> @@ -1793,7 +1855,10 @@ void msm_dp_bridge_hpd_notify(struct drm_bridge *b=
ridge,
>  			msm_dp_hpd_plug_handle(dp);
>  		}
>  	} else {
> -		msm_dp_hpd_unplug_handle(dp);
> +		guard(mutex)(&dp->plugged_lock);
> +
> +		if (!msm_dp_display_is_dongle_plugged(dp))
> +			msm_dp_hpd_unplug_handle_locked(dp);
>  	}

[Severity: Medium]
Can physically unplugging a branch dongle stall under dp->plugged_lock and
global DRM modeset locks across 32 to 64 failed AUX retries?

Previously, disconnect notifications disabled AUX transfers immediately
without issuing any AUX transactions.  Now
msm_dp_display_is_dongle_plugged() calls drm_dp_read_sink_count() while
aux->enable_xfers is still true and dp->plugged_lock is held, which loops
for 32 retries in drm_dp_dpcd_access() against the unplugged dongle, with
each attempt waiting up to 250 ms in msm_dp_aux_cmd_fifo_tx() if the AUX
completion IRQ does not fire.

When triggered via drm_helper_probe_single_connector_modes() ->
drm_bridge_connector_detect(), msm_dp_bridge_detect() first fails 32 AUX
retries in drm_dp_read_dpcd_caps() and msm_dp_bridge_hpd_notify() then
repeats 32 more in drm_dp_read_sink_count(), blocking KMS connector probes
and modesets while holding dev->mode_config.mutex and connection_mutex.
Commit "drm/msm/dp: guard internal HPD state checks when external HPD is
used" short-circuits this on internal-HPD platforms, but external-HPD
(Type-C) platforms still hit the full retry stall on physical dongle
unplug.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225232936.2332=
3-1-gianfranco.mariotti94@gmail.com?part=3D2
