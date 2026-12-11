Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D27606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 20:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jpGvaVwB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8E7EF10E871;
	Fri, 11 Dec 2026 20:31:55 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 801A210E871
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 20:31:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1B08245517
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 20:31:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFA921F01562;
 Fri, 11 Dec 2026 20:31:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797021109;
 bh=npfiLnAunzcnkg7IiVOJdHSH649LYO3T6s5WFUWUGQw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=jpGvaVwBuh3u8QMXZ+yKiEAbL9fQ2OdFGR4eoDFHF9yUTqTnKYm0XR5labpaHXfpQ
 Oyjdq1hpoEAwFIu7A0rIWbZlRoTWmgD8v/iW8+R68BLHksM7zLU7g6ujl/c0estHpQ
 2sSYHtuYmFaDTG3oQLrAza0S21mnu0YTYHTLPbxEpXakUH4ukyPbBI3n2gCNRuIwas
 OFXRcpmarY/gdhBPpm5MZpGCsMtL4lE+UeSYuRklq9KvNEohdaZl9xCgwfw+3YrHq5
 neoTGvtUN3febv4bgKT9J75ZYEko8S4bA6l5fTMnCr4IZPT7+6/q20DHV8jEHZm/S5
 kk0VBiCokOFjw==
Message-ID: <sashiko-outbox-264544@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 22/30] drm/tidss: encoder: Implement hardware state
 readout
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211-drm-state-readout-v11-22-7f0b26824fa4@kernel.org>
References: <20261211-drm-state-readout-v11-0-7f0b26824fa4@kernel.org>
 <20261211-drm-state-readout-v11-22-7f0b26824fa4@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 20:31:48 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/tidss: false SRO bus_flags mismatches in
  tidss_bridge_funcs
--

commit 61e0f317d801f1be0fda9d2418366e3d749a0daa
Author: Maxime Ripard <mripard@kernel.org>

drm/tidss: encoder: Implement hardware state readout

This commit implements the atomic_sro_readout_state hook for the tidss brid=
ge
using the CRTC readout state, and wires atomic_sro_compare_state to
drm_atomic_helper_bridge_compare_state().

> diff --git a/drivers/gpu/drm/tidss/tidss_encoder.c b/drivers/gpu/drm/tids=
s/tidss_encoder.c
> index 10dbcc6cdf6a8..5034e601ac86b 100644
> --- a/drivers/gpu/drm/tidss/tidss_encoder.c
> +++ b/drivers/gpu/drm/tidss/tidss_encoder.c

[ ... ]

> @@ -73,12 +75,52 @@ static int tidss_bridge_atomic_check(struct drm_bridg=
e *bridge,
>  	return 0;
>  }
> =20
> +static int tidss_readout_state(struct drm_bridge *bridge,
> +			       struct drm_atomic_sro_state *state,
> +			       struct drm_bridge_state *bridge_state,
> +			       struct drm_crtc_state *crtc_state,
> +			       struct drm_connector_state *conn_state)
> +{
> +	struct tidss_crtc_state *tcrtc_state =3D to_tidss_crtc_state(crtc_state=
);

[ ... ]

> +	bridge_state->output_bus_cfg.flags =3D tcrtc_state->bus_flags;
> +	bridge_state->input_bus_cfg.flags =3D tcrtc_state->bus_flags;
> +
> +	return 0;
> +}
> +
>  static const struct drm_bridge_funcs tidss_bridge_funcs =3D {
>  	.attach				=3D tidss_bridge_attach,
>  	.atomic_check			=3D tidss_bridge_atomic_check,
>  	.atomic_create_state			=3D drm_atomic_helper_bridge_create_state,
>  	.atomic_duplicate_state		=3D drm_atomic_helper_bridge_duplicate_state,
>  	.atomic_destroy_state		=3D drm_atomic_helper_bridge_destroy_state,
> +	.atomic_sro_readout_state	=3D tidss_readout_state,
> +	.atomic_sro_compare_state	=3D drm_atomic_helper_bridge_compare_state,
>  };

[Severity: Medium]
Can drm_atomic_helper_bridge_compare_state() report false bus_flags
mismatches here?

dispc_vp_prepare() only encodes three single-bit polarity settings in
DISPC_VP_POL_FREQ (DE polarity, forced high on AM65x OLDI; pixel data edge;
and sync edge).  Unset polarity flags default to 0 in hardware, and
non-polarity bits such as DRM_BUS_FLAG_DATA_MSB_TO_LSB are not stored.

On readout, dispc_vp_get_bus_flags() always sets one flag from each of the
three polarity pairs and clears all other bits, and tidss_readout_state()
copies that value into input_bus_cfg.flags and output_bus_cfg.flags.

During atomic check, drm_atomic_bridge_propagate_bus_flags() copies the
downstream flags verbatim into the expected state.  With
rocktech_rk101ii01d_ct in panel-simple.c, expected flags only have
DRM_BUS_FLAG_DE_HIGH, while readout also sets the pixel and sync edge flags.

Because drm_atomic_helper_bridge_compare_state() requires exact bitwise
equality on both flag fields, every blocking atomic commit on such pipelines
logs spurious state readout mismatches.  A custom atomic_sro_compare_state
callback matching the hardware polarity bits would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-drm-state-=
readout-v11-0-7f0b26824fa4@kernel.org?part=3D22
