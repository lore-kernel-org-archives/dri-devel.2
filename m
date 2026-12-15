Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6651D606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 04:41:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gFslsHu6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7449410E500;
	Tue, 15 Dec 2026 04:41:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2EC9410E341;
 Tue, 15 Dec 2026 04:40:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 23FB1611C4;
 Tue, 15 Dec 2026 04:40:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A22E81F00936;
 Tue, 15 Dec 2026 04:40:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797309654;
 bh=Yoi/fc+3Xz1F0j5Z0h6VdlukBC4W7+SnDD7Y2HBeRsQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gFslsHu6/S7VpS1uxTXnHD/fmSmH2EoVNQkmnCOXsROC5qhLPEjqaKE4Aku6zK2dp
 cKJ9rCFVaqR1UXxVmPwvPiYwuInqXePZAziinUoZHyVCu3QE4+VfGMF6miCywQSxD9
 EqHYdEC2EO8Eov6UgjkONmj052sXEOcbu7hySpE+cF4hhV0kqjuUaatE/TGzMM86JV
 0hfiDDMYJ2QCH+ld11aC6e5XIkFRjjpFkLcNjxBYx+J5Z+jVDwZLlXpeIah/Y2fQd3
 x7kJNXr1qSrwWNUe3t8yIiW9yzbv9fACKvhr/K7srhx2NO1fFrHpQTdoDRYo2Dwn7S
 yprtC+nSZjDpQ==
Message-ID: <sashiko-outbox-269989@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] drm/i915/hdmi: Allow fastset for AVI, SPD and
 vendor infoframe changes
To: "Alexandre Bury" <alexandre.bury@gmail.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215012727.785000-3-alexandre.bury@gmail.com>
References: <20261215012727.785000-1-alexandre.bury@gmail.com>
 <20261215012727.785000-3-alexandre.bury@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 04:40:54 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915: excessive locked MMIO accesses in
  hsw_fastset_infoframes()
--

commit bf1dfdea4e41b7eea00f8c077f8f4f0e31a8c813
Author: Alexandre Bury <alexandre.bury@gmail.com>

drm/i915/hdmi: Allow fastset for AVI, SPD and vendor infoframe changes

This commit allows DDI HDMI outputs to fastset changes to the AVI, SPD,
and vendor infoframes by excluding them from intel_pipe_config_compare()
during fastsets and programming changed infoframes in
hsw_fastset_infoframes().

Link: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/18095

> diff --git a/drivers/gpu/drm/i915/display/intel_hdmi.c b/drivers/gpu/drm/=
i915/display/intel_hdmi.c
> index f98d574a97018..0d60e36e66b0a 100644
> --- a/drivers/gpu/drm/i915/display/intel_hdmi.c
> +++ b/drivers/gpu/drm/i915/display/intel_hdmi.c
> @@ -1237,28 +1237,82 @@ static void vlv_set_infoframes(struct intel_encod=
er *encoder,

[ ... ]

> +	/* turns the infoframe off while it writes the data, then back on */
> +	intel_write_infoframe(encoder, new_crtc_state, type, new_frame);
> +}
> =20
> -	intel_write_infoframe(encoder, crtc_state,
> -			      HDMI_INFOFRAME_TYPE_DRM,
> -			      &crtc_state->infoframes.drm);
> +static void hsw_fastset_infoframes(struct intel_encoder *encoder,
> +				   const struct intel_crtc_state *old_crtc_state,
> +				   const struct intel_crtc_state *crtc_state,
> +				   const struct drm_connector_state *conn_state)
> +{
> +	hsw_update_infoframe(encoder, old_crtc_state, crtc_state,
> +			     HDMI_INFOFRAME_TYPE_AVI,
> +			     &old_crtc_state->infoframes.avi,
> +			     &crtc_state->infoframes.avi);
> +	hsw_update_infoframe(encoder, old_crtc_state, crtc_state,
> +			     HDMI_INFOFRAME_TYPE_SPD,
> +			     &old_crtc_state->infoframes.spd,
> +			     &crtc_state->infoframes.spd);
> +	hsw_update_infoframe(encoder, old_crtc_state, crtc_state,
> +			     HDMI_INFOFRAME_TYPE_VENDOR,
> +			     &old_crtc_state->infoframes.hdmi,
> +			     &crtc_state->infoframes.hdmi);
> +	hsw_update_infoframe(encoder, old_crtc_state, crtc_state,
> +			     HDMI_INFOFRAME_TYPE_DRM,
> +			     &old_crtc_state->infoframes.drm,
> +			     &crtc_state->infoframes.drm);
>  }

[Severity: Medium]
Can updating up to four infoframes sequentially via intel_write_infoframe()
exceed the 100 us vblank evasion budget in commit_pipe_pre_planes()?

On initial fastboot when AVI, SPD, and vendor infoframes differ from
firmware, hsw_fastset_infoframes() runs with IRQs disabled inside vblank
evasion.  Each changed enabled infoframe packs its payload and calls
hsw_write_infoframe(), doing 12 locked or DMC-wakelocked MMIO accesses.

Across 3 to 4 infoframes, that is 36 to 48 full intel_de_* accesses and
6 to 8 non-posted reads of HSW_TVIDEO_DIP_CTL (plus w/a 15015404425 dummy
writes on LNL) instead of _fw accessors.  Exceeding VBLANK_EVASION_TIME_US
triggers an atomic update failure and can split updates across two frames.

Packing payloads before vblank evasion and batching changed infoframes
under one HSW_TVIDEO_DIP_CTL read, disable, _fw data writes, enable, and
posting read would avoid the per-MMIO lock overhead and extra reads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215012727.7850=
00-1-alexandre.bury@gmail.com?part=3D2
