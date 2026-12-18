Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EB19606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:36:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CK4reLhY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 02951113512;
	Fri, 18 Dec 2026 09:36:03 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 76DD7113512
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:35:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E0D3662451
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:35:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88B441F000D9;
 Fri, 18 Dec 2026 09:35:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797586555;
 bh=Vm8q2MeErPERuPFgHLtTidpUHCY8x4y4JT3lwqtPx1I=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=CK4reLhY5CgbR0kgklL12getYt8TI8UdH/sSlsPbVCKGWfnhX+9L2h2i0SbYiGkF7
 UAHMoaMH//cO8MtRcq8b81YzB4Uk8nW2IpAIrq7xik+uwUJr7fORidbL3+moc6r5R5
 VzyS6QBic7JaK4GrkvTtUiSTReP9k4scdoA93Un5EcZBhFIzaK1DjS4raQk+Rnoe19
 RgmwhfkBj/64QoAAI6Z6CXcdFxaRk23QQZ3wpSezi0ROk8h23l+Xxyz4ZxT4ugQ7Ky
 QgRDg5x5AFQYT9EcP1pkBSVWEXN38R+QLitXrISBrBZruA5iCJ1pfwzYqtI+JslAKn
 7GUmjQWhk0nvA==
Message-ID: <sashiko-outbox-277189@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 22/29] drm/tidss: encoder: Implement hardware state
 readout
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-drm-state-readout-v12-22-fa96143f4e5b@kernel.org>
References: <20261218-drm-state-readout-v12-0-fa96143f4e5b@kernel.org>
 <20261218-drm-state-readout-v12-22-fa96143f4e5b@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:35:55 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

commit 98d24177d6bf477c9aedf501772a4a0631784d34
Author: Maxime Ripard <mripard@kernel.org>

drm/tidss: encoder: Implement hardware state readout

This commit implements the atomic_sro_readout_state and
atomic_sro_compare_state hooks for the tidss encoder bridge,
reconstructing its bus format and flags from the CRTC readout state and
comparing them with drm_atomic_helper_bridge_compare_state().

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
Can using drm_atomic_helper_bridge_compare_state() with
tcrtc_state->bus_flags cause false SRO mismatches on every blocking atomic
commit?

dispc_vp_prepare() reduces bus_flags to three polarity bits in
DISPC_VP_POL_FREQ (forcing IEO low on AM65x OLDI), dropping other flags
and collapsing unset polarities to defaults. On readout,
dispc_vp_get_bus_flags() always sets one flag per polarity pair.

Because drm_atomic_helper_bridge_compare_state() requires exact u32
equality on input_bus_cfg.flags and output_bus_cfg.flags, valid pipelines
such as panel-lvds (which sets DRM_BUS_FLAG_DATA_MSB_TO_LSB or
DRM_BUS_FLAG_DATA_LSB_TO_MSB) will log spurious mismatch warnings.

A custom atomic_sro_compare_state callback comparing only the effective
polarity bits stored in hardware, as noted in
drm_atomic_helper_bridge_compare_state(), would avoid these false
positives.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-drm-state-=
readout-v12-0-fa96143f4e5b@kernel.org?part=3D22
