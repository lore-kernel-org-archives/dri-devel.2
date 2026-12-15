Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F08EB606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 04:41:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d95323EG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A67A10E727;
	Tue, 15 Dec 2026 04:41:12 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F324710E668;
 Tue, 15 Dec 2026 04:41:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 920F743588;
 Tue, 15 Dec 2026 04:41:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E18B1F01567;
 Tue, 15 Dec 2026 04:41:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797309665;
 bh=MTxaeQ1T5yMCZVBxlunjuil01fH1EntW5BB1xLCKaQo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=d95323EGCKzWy5rK2Cvnv9njgg3GmHwTIeZthXONcnbLuBWgottA1INjCx39AnZx2
 ReHTgmWAc6oI1tzdF65tjnx/DKfGBv5EikXwjdw3nn+PfM94/3rUMMa7J5NlwCTTxl
 RAp7OZtlifLRM0qXEZFlqjjgD0ePGCgJB9nHpr933dGq1Dr1y9fUt8ZLputOFWuPV7
 Uu8hblg6TzrTOupwF6VeMEiam4PRxRI6TzoNSDehlh2vxcmIwxpRYAVz0NyOWfoULd
 8AmNlqQ1Bzg5hwW6xAWFV5YL9p1rkoBDxlnRf8dfPKQL3tNtWLRfnPJ/5z27n3zV0Y
 9+RVSp5YKSRcw==
Message-ID: <sashiko-outbox-269990@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] drm/i915/hdmi: Allow fastset for GCP changes at 8 bpc
To: "Alexandre Bury" <alexandre.bury@gmail.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261215012727.785000-4-alexandre.bury@gmail.com>
References: <20261215012727.785000-1-alexandre.bury@gmail.com>
 <20261215012727.785000-4-alexandre.bury@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 04:41:04 +0000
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
- [Medium] drm/i915/hdmi: hsw_update_gcp() toggles GCP DIP live without
  spec backing
--

commit 01aee9255a703a5488d07a305f475f8489173757
Author: Alexandre Bury <alexandre.bury@gmail.com>

drm/i915/hdmi: Allow fastset for GCP changes at 8 bpc

This commit adds the HDMI General Control Packet (GCP) to the set of
infoframes allowed to change during a fastset at 8 bpc on DDI platforms,
and updates VIDEO_DIP_ENABLE_GCP_HSW live in hsw_update_gcp().

> diff --git a/drivers/gpu/drm/i915/display/intel_hdmi.c b/drivers/gpu/drm/=
i915/display/intel_hdmi.c
> index 0d60e36e66b0a..c87c4464304bb 100644
> --- a/drivers/gpu/drm/i915/display/intel_hdmi.c
> +++ b/drivers/gpu/drm/i915/display/intel_hdmi.c

[ ... ]

> @@ -1249,14 +1249,28 @@ static void vlv_set_infoframes(struct intel_encod=
er *encoder,
>  u32 intel_hdmi_fastset_infoframes_mask(const struct intel_crtc_state *cr=
tc_state)
>  {
>  	struct intel_display *display =3D to_intel_display(crtc_state);
> +	u32 mask;
> =20
>  	if (!HAS_DDI(display) ||
>  	    !intel_crtc_has_type(crtc_state, INTEL_OUTPUT_HDMI))
>  		return 0;
> =20
> -	return intel_hdmi_infoframe_enable(HDMI_INFOFRAME_TYPE_AVI) |
> +	mask =3D intel_hdmi_infoframe_enable(HDMI_INFOFRAME_TYPE_AVI) |
>  		intel_hdmi_infoframe_enable(HDMI_INFOFRAME_TYPE_SPD) |
>  		intel_hdmi_infoframe_enable(HDMI_INFOFRAME_TYPE_VENDOR);
> +
> +	/*
> +	 * "GCP is only supported with HDMI when the bits per color is not equal
> +	 * to 8. GCP must be enabled prior to enabling TRANS_DDI_FUNC_CTL for
> +	 * HDMI with bits per color not equal to 8 and disabled after disabling
> +	 * TRANS_DDI_FUNC_CTL" (VIDEO_DIP_CTL). The ordering doesn't apply to
> +	 * 8 bpc, where i915 sends GCP anyway, with no data. pipe_bpp is the sa=
me
> +	 * in the old and the new state of a fastset.
> +	 */
> +	if (crtc_state->pipe_bpp =3D=3D 24)
> +		mask |=3D intel_hdmi_infoframe_enable(HDMI_PACKET_TYPE_GENERAL_CONTROL=
);
> +
> +	return mask;
>  }
> =20
>  static bool infoframe_is_enabled(const struct intel_crtc_state *crtc_sta=
te,
> @@ -1265,6 +1279,34 @@ static bool infoframe_is_enabled(const struct inte=
l_crtc_state *crtc_state,
>  	return crtc_state->infoframes.enable & intel_hdmi_infoframe_enable(type=
);
>  }
> =20
> +static void hsw_update_gcp(struct intel_encoder *encoder,
> +			   const struct intel_crtc_state *old_crtc_state,
> +			   const struct intel_crtc_state *new_crtc_state,
> +			   const struct drm_connector_state *conn_state)
> +{
> +	struct intel_display *display =3D to_intel_display(encoder);
> +	unsigned int type =3D HDMI_PACKET_TYPE_GENERAL_CONTROL;
> +	bool was_enabled =3D infoframe_is_enabled(old_crtc_state, type);
> +	bool is_enabled =3D infoframe_is_enabled(new_crtc_state, type);
> +	intel_reg_t reg;
> +
> +	if (was_enabled =3D=3D is_enabled &&
> +	    (!is_enabled ||
> +	     old_crtc_state->infoframes.gcp =3D=3D new_crtc_state->infoframes.g=
cp))
> +		return;
> +
> +	reg =3D HSW_TVIDEO_DIP_CTL(display, new_crtc_state->cpu_transcoder);
> +	if (!is_enabled) {
> +		intel_de_rmw(display, reg, VIDEO_DIP_ENABLE_GCP_HSW, 0);
> +		intel_de_posting_read(display, reg);
> +		return;
> +	}
> +
> +	intel_hdmi_set_gcp_infoframe(encoder, new_crtc_state, conn_state);
> +	intel_de_rmw(display, reg, 0, VIDEO_DIP_ENABLE_GCP_HSW);
> +	intel_de_posting_read(display, reg);
> +}

[Severity: Medium]
Is toggling VIDEO_DIP_ENABLE_GCP_HSW on a live transcoder in
hsw_update_gcp() actually supported at 8 bpc across all HAS_DDI platforms?

The quoted ICL PRM text scopes the TRANS_DDI_FUNC_CTL ordering rule to
bpc !=3D 8 because the preceding sentence states GCP is only supported when
bpc !=3D 8.  It does not state that live bit-16 toggling is safe at 8 bpc,
nor does an ICL PRM excerpt cover every HAS_DDI generation.

On full modesets, hsw_set_infoframes() enforces that TRANS_DDI_FUNC_CTL
is disabled via assert_hdmi_transcoder_func_disabled(), added in
8fc0aa6eaa56 ("drm/i915/ddi: Check transcoder instead of port when
setting HDMI infoframe") specifically for VIDEO_DIP_CTL bit 16.

On a HAS_DDI system booting at 8 bpc with firmware that leaves GCP
disabled, toggling VIDEO_DIP_ENABLE_GCP_HSW on an active transcoder can
cause hardware to ignore the write or glitch HDMI packet encoding,
leading to display corruption or verify_crtc_state() mismatches.

Unless live toggling at 8 bpc is verified across all DDI generations,
should intel_hdmi_compute_gcp_infoframe() avoid enabling an empty GCP at
8 bpc, or should fastset GCP updates be limited to verified platforms?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215012727.7850=
00-1-alexandre.bury@gmail.com?part=3D3
