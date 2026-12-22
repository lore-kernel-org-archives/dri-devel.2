Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97F22606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 18:43:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P7dd15qr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C6E8C10EA1C;
	Tue, 22 Dec 2026 18:43:52 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 60CE210E272;
 Tue, 22 Dec 2026 18:43:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5D7B76057A;
 Tue, 22 Dec 2026 18:43:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE76A1F000D9;
 Tue, 22 Dec 2026 18:43:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797965025;
 bh=bu04/cxmJjgsLIyEzG/S5i/XyOqUitfhxjQ8VfDhrmY=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=P7dd15qrXt+rN+2xUWMGdanHr3M8jiFe8GKLUHP9rfq1rjRH99N+M+x1oi+6fuALG
 oiiLve4VDF6ShFh7E9AGC/5FQerWnYeddkPslJM6w7Npr8ypoCewcFpXZwtpTYfxe+
 5ePfLYYsIY5iksOLcy7Snbxz/6v3FaDVoOXHzZ8peIMUrNmIkmZ1UbJ41APDcrQzxO
 QBbKvwA6G+5w64HtNCM0eLlnDjWGQKWt8KIMSNCa9ZY1+L+0mpI2XHJG0VU/fPckH3
 WbNlG6vOdzbsFlksEiJ+7qDroHb4yE8RzmLf9W1qNzxv4xeqrFFu7htlEth8eCiUtk
 wV5TbBG68Fuaw==
Message-ID: <sashiko-outbox-284838@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 06/20] drm/i915/alpm: alpm_init() for DP2.1
To: "Animesh Manna" <animesh.manna@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222183110.3466923-7-animesh.manna@intel.com>
References: <20261222183110.3466923-1-animesh.manna@intel.com>
 <20261222183110.3466923-7-animesh.manna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:43:44 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/i915/alpm: stale alpm_dpcd retained on DPCD read error in
  detect
- [Low] drm/i915/alpm: commit message contradicts diff on ALPM mutex
  init
--

commit 40e13e3a71918dd7dfd7ec0f2db7f241e6998dc1
Author: Animesh Manna <animesh.manna@intel.com>

drm/i915/alpm: alpm_init() for DP2.1

This commit gates ALPM initialization, DPCD readout, and disablement on
source support for eDP and DP 2.1 (DISPLAY_VER >=3D 35), moves
intel_alpm_init() to intel_dp_init_connector(), reads ALPM DPCD caps
during external DP detection, and resets alpm_dpcd on disconnect.

> Initialize ALPM for DP2.1 and separate out ALPM mutex-init
> from alpm-init.

[Severity: Low]
Does this commit message still match the diff?

mutex_init(&intel_dp->alpm.lock) remains inside intel_alpm_init(); the
DPCD readout was already split out in commit "drm/i915/alpm: Move alpm
sink capability readout into a separate function".  This patch instead
adds source-support gating and external DP ALPM initialization.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index 9be895b9fcad4..03231175b633b 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -6645,6 +6645,7 @@ intel_dp_detect(struct drm_connector *_connector,
>  		connector->dp.panel_replay_caps.su_support =3D false;
>  		connector->dp.panel_replay_caps.dsc_support =3D
>  			INTEL_DP_PANEL_REPLAY_DSC_NOT_SUPPORTED;
> +		intel_dp->alpm_dpcd =3D 0;
> =20
>  		intel_dp_mst_disconnect(intel_dp);
> =20
> @@ -6667,8 +6668,10 @@ intel_dp_detect(struct drm_connector *_connector,
>  	if (ret =3D=3D 1)
>  		connector->base.epoch_counter++;
> =20
> -	if (!intel_dp_is_edp(intel_dp))
> +	if (!intel_dp_is_edp(intel_dp)) {
> +		intel_alpm_init_dpcd(intel_dp);
>  		intel_psr_init_dpcd(intel_dp, connector);
> +	}

[Severity: Medium]
Can intel_dp->alpm_dpcd retain stale capability bits here if reading
DP_RECEIVER_ALPM_CAP fails?

When a monitor is swapped across suspend/resume without an intervening
disconnected detect, intel_dp_detect() skips the disconnect reset and
ignores the error return from intel_alpm_init_dpcd().  On read failure,
intel_alpm_init_dpcd() returns early without clearing alpm_dpcd.

Later modesets on DISPLAY_VER >=3D 35 can then treat a non-ALPM sink as
ALPM-capable and attempt invalid ALPM configuration.  Resetting
intel_dp->alpm_dpcd =3D 0 before drm_dp_dpcd_read_byte() in
intel_alpm_init_dpcd() (as intel_dp_get_dsc_sink_cap() does) avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222183110.3466=
923-1-animesh.manna@intel.com?part=3D6
