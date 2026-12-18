Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0230606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:13:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gXgt2Q0b
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 259621134F8;
	Fri, 18 Dec 2026 09:13:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 521B510E330
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:12:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 50BA362333
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:12:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED2811F000DD;
 Fri, 18 Dec 2026 09:12:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797585175;
 bh=lW8aTWuNLggDVGm0lkHysFWiuNTg+5as4mIP5FcTtL4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gXgt2Q0bN/5Upkew0qQPE+3ja6PSTZx59hRDPpdipuN3FI4YLOdgKRvbGGz7tTih2
 KY93t/DLz48Ar2RRGN7KjQzDgIBDJrVhu5PYyzh5NVkYV+U5Vfhd1/lvefnh/BM/4Z
 fhCANtaC0Id9KN4pa07CtbvOJzvrnywH6MbJ8JOFWX+QjywBUiX71UMfrO11c1t4Az
 6meoImpjLfnigjryqjNUVebY5G8lKQFQAQQpWausUkscUy4dRMkEgqaiMoIC8C/LUf
 l88VlkKPFvHi6/yyW4S2RVXVWnJnwdBDO9CycGsXhzUUvAszvRhXC0YxG6YnaSCth2
 kOwsrs+BlVdKw==
Message-ID: <sashiko-outbox-277118@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 10/29] drm/atomic_helper: Compare actual and readout
 states once the commit is done
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-drm-state-readout-v12-10-fa96143f4e5b@kernel.org>
References: <20261218-drm-state-readout-v12-0-fa96143f4e5b@kernel.org>
 <20261218-drm-state-readout-v12-10-fa96143f4e5b@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:12:54 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/atomic: unconditional post-commit SRO readout and scans
  in commit_tail()
- [Medium] drm/atomic: skipped plane and connector SRO comparisons mask
  hw mismatches
--

commit 700bd88e3fe476b7a1e84a487683cab8b13d5ed7
Author: Maxime Ripard <mripard@kernel.org>

drm/atomic_helper: Compare actual and readout states once the commit is done

This commit adds atomic_sro_compare_state hooks for KMS objects and calls
drm_atomic_sro_readout_and_compare() at the end of commit_tail() to read ba=
ck
and compare the hardware state after blocking commits.

> diff --git a/drivers/gpu/drm/drm_atomic_helper.c b/drivers/gpu/drm/drm_at=
omic_helper.c
> index ccfe3840d5052..bd7f3eea38db6 100644
> --- a/drivers/gpu/drm/drm_atomic_helper.c
> +++ b/drivers/gpu/drm/drm_atomic_helper.c
[ ... ]
> @@ -2087,6 +2088,55 @@ static void commit_tail(struct drm_atomic_commit *=
state, bool nonblock)
> =20
>  	drm_atomic_helper_commit_cleanup_done(state);
> =20
[ ... ]
> +	if (!nonblock && !state->legacy_cursor_update)
> +		drm_atomic_sro_readout_and_compare(state);
> +
>  	drm_atomic_commit_put(state);
>  }

[Severity: Medium]
Should post-commit state readout and comparison run unconditionally on every
blocking commit?

Because drm_atomic_sro_status defaults to DRM_ATOMIC_SRO_ENABLED with no
separate debug toggle, synchronous drm_mode_atomic_ioctl() calls on an
SRO-capable driver perform hardware and bridge readouts while holding all
modeset locks, delaying complete_signaling() and stalling concurrent commit=
s.

Every blocking commit also re-scans all private objects, planes, CRTCs, and
connectors twice in drm_atomic_sro_device_can_readout() (taking
connector_list_lock per connector) and allocates device-wide arrays in
drm_atomic_sro_state_init().

Gating post-commit verification behind a debug Kconfig or separate opt-in
knob and caching device SRO capability would keep boot-time readout free of
this per-commit overhead.

> diff --git a/drivers/gpu/drm/drm_atomic_state_readout.c b/drivers/gpu/drm=
/drm_atomic_state_readout.c
> index 1e764c6ada8e0..a01ed0e7596e6 100644
> --- a/drivers/gpu/drm/drm_atomic_state_readout.c
> +++ b/drivers/gpu/drm/drm_atomic_state_readout.c
[ ... ]
> +	for_each_new_plane_in_state(commit, plane, new_plane_state, i) {
> +		const struct drm_plane_funcs *plane_funcs =3D
> +			plane->funcs;
> +		struct drm_plane_state *readout_plane_state;
> +
> +		/*
> +		 * A plane can be left attached to a framebuffer and a
> +		 * CRTC without being scanned out, either because its
> +		 * CRTC was turned off by a DPMS off commit, or because
> +		 * it was clipped off-screen. The hardware plane is then
> +		 * disabled and its readout is pristine, so there is
> +		 * nothing to compare. A plane left on in hardware after
> +		 * its CRTC was turned off is caught by the CRTC
> +		 * comparison below.
> +		 */
> +		if (new_plane_state->crtc &&
> +		    (!new_plane_state->visible ||
> +		     !drm_atomic_sro_crtc_is_active(commit, new_plane_state->crtc)))
> +			continue;
[ ... ]
> +	for_each_new_connector_in_state(commit, conn, new_conn_state, i) {
> +		const struct drm_connector_funcs *conn_funcs =3D
> +			conn->funcs;
> +		struct drm_connector_state *readout_conn_state;
> +
> +		/*
> +		 * The connector routing and its negotiated properties
> +		 * can't be read out of a pipeline that isn't driving a
> +		 * picture anymore. A connector left on in hardware
> +		 * after the commit turned its CRTC off is caught by the
> +		 * CRTC comparison above.
> +		 */
> +		if (!drm_atomic_sro_crtc_is_active(commit, new_conn_state->crtc))
> +			continue;

[Severity: Medium]
Can skipping these plane and connector comparisons hide hardware that was
left enabled?

Both comments rely on CRTC comparison to catch planes or connectors left on
in hardware, but drm_atomic_helper_sro_readout_commit_crtcs_state() merges
the committed masks into the readout CRTC state beforehand:

drivers/gpu/drm/drm_atomic_state_readout_helper.c:drm_atomic_helper_sro_rea=
dout_commit_crtcs_state() {
	...
		readout_crtc_state =3D drm_atomic_sro_get_crtc_state(state, crtc);
		if (readout_crtc_state) {
			readout_crtc_state->plane_mask |=3D new_crtc_state->plane_mask;
			readout_crtc_state->connector_mask |=3D new_crtc_state->connector_mask;
			readout_crtc_state->encoder_mask |=3D new_crtc_state->encoder_mask;
		}
	...
}

Because clipped-off-screen planes and DPMS-off objects remain in those mask=
s,
leaving one enabled in hardware produces the same CRTC masks and passes
verification silently.

In addition, the connector check omits a new_conn_state->crtc guard, so a
detached connector (new_conn_state->crtc =3D=3D NULL) is skipped as well an=
d a
connector left routed in hardware goes undetected.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-drm-state-=
readout-v12-0-fa96143f4e5b@kernel.org?part=3D10
