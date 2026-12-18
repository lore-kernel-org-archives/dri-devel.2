Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92F3C606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:44:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j9guqyKX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0522B11275E;
	Fri, 18 Dec 2026 09:44:06 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3B2A211275E
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:43:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4D7AD60F7B
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:43:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7E8A1F000DA;
 Fri, 18 Dec 2026 09:43:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797587038;
 bh=AYNQ6IebnuB6/JQYhA1PQF/cSaU7yALG9aQrd9ngrhQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=j9guqyKXZBoGQ2ZyknlYBNvm2UaoFrTPxF1rQ3eK5U/QehDK2QJKIVpwSsJvXfk6+
 ydMXa1m/N/3uhEIpIRLrdNg4ryfg/4U47gVT/52ke0eSPSyjdEg24qBubVh94MFR3A
 WOjrIDicCjtIJXgjR6OAHevYy1rNmgY9RUtirnf54Ez/jD4BD/f+dP7YN+1ddPsSAl
 SNVnQcK7CpHhLDnQnTG7Y8HqXgVOZN7mvvfv+hIiXTFqGmDXORDcww8s97Qp+arSU7
 On3BElhynpDO5ZeeYZaknA4CgdcwTMSBeFRzIVCfPfr+vtbtGvPGhUkd1yzvlga3vX
 ACDCXmFVgM9Hg==
Message-ID: <sashiko-outbox-277222@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 3/9] drm/atomic: Allow filling a commit with
 pristine object states
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-drm-reset-state-flag-v15-3-3e176d137240@kernel.org>
References: <20261218-drm-reset-state-flag-v15-0-3e176d137240@kernel.org>
 <20261218-drm-reset-state-flag-v15-3-3e176d137240@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:43:57 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/atomic: atomic_create_state() wipes driver-private state on
  reset
- [Medium] drm/atomic: drm_atomic_commit_fill_with_defaults() drops
  default max_bpc
- [Low] drm/atomic: undocumented contract in
  drm_atomic_commit_fill_with_defaults()
- [Low] drm/atomic: color_mgmt_changed misses driver-private color
  properties
--

commit 6ba8b9e3289a09cb124568c80830e53c9f993908
Author: Maxime Ripard <mripard@kernel.org>

drm/atomic: Allow filling a commit with pristine object states

This commit adds drm_atomic_commit_fill_with_defaults() to populate an
atomic commit with freshly created default states for all leased CRTCs,
planes, connectors, and color operations via their atomic_create_state()
hooks.

> diff --git a/drivers/gpu/drm/drm_atomic.c b/drivers/gpu/drm/drm_atomic.c
> index b6f9f2536d63e..d2a3c41049602 100644
> --- a/drivers/gpu/drm/drm_atomic.c
> +++ b/drivers/gpu/drm/drm_atomic.c
> @@ -1721,6 +1721,328 @@ bool drm_atomic_implements_create_state(struct dr=
m_device *dev)

[ ... ]

> + * Returns:
> + * 0 on success, -EDEADLK if a modeset lock couldn't be acquired,
> + * -EACCES if the reset would need to access an object @file_priv
> + *  doesn't hold a lease on, or if its lease was revoked, or another
> + *  negative error code if a driver hook failed.
> + */
> +int drm_atomic_commit_fill_with_defaults(struct drm_file *file_priv,
> +					 struct drm_atomic_commit *commit)
> +{
> +	struct drm_device *dev =3D commit->dev;
> +	struct drm_mode_config *config =3D &dev->mode_config;
> +	struct drm_crtc *crtc;
> +	struct drm_plane *plane, *crtc_plane;
> +	struct drm_connector *connector;
> +	struct drm_connector_list_iter conn_iter;
> +	struct drm_colorop *colorop;
> +	int ret;
> +
> +	drm_WARN_ON(dev, !commit->acquire_ctx);

[Severity: Low]
Should the kernel-doc for this exported helper spell out its locking,
precondition, and cleanup contracts?

Callers must initialize commit->acquire_ctx beforehand, pass an empty
commit (the set_*_state helpers overwrite slots unconditionally), and
check drm_atomic_implements_create_state() first because the CRTC and
plane atomic_create_state hooks are called without NULL checks, unlike
the connector loop.

On failure, locks remain held in commit->acquire_ctx and commit may be
partially populated, so callers need to clear or put commit (and call
drm_modeset_backoff() on -EDEADLK).  The Returns section also omits
-EOPNOTSUPP for hotplugged connectors lacking atomic_create_state and
-ENOMEM from drm_atomic_commit_set_connector_state().

[ ... ]

> +		crtc_state =3D crtc->funcs->atomic_create_state(crtc);
> +		if (IS_ERR(crtc_state))
> +			return PTR_ERR(crtc_state);

[Severity: High]
Can calling atomic_create_state() for live non-modeset reset commits wipe
driver-private CRTC, plane, and connector state across drivers that
satisfy drm_atomic_implements_create_state()?

Because drm_atomic_commit_fill_with_defaults() carries over only
crtc_state->adjusted_mode and connector_state->best_encoder, re-applying
an active configuration without a modeset leaves driver-private subclass
fields zeroed when atomic_check() only recomputes them on a modeset.
In ast, ast_crtc_create_state() leaves ast_state->vmode NULL and
ast_crtc_helper_atomic_check() only sets it when a modeset is needed; a
non-modeset reset (or later non-modeset commit) that changes the primary
plane format then passes NULL vmode from
ast_primary_plane_helper_atomic_update() to ast_set_vbios_color_reg(),
causing a NULL pointer dereference.

Other in-tree drivers that advertise DRM_CAP_ATOMIC_RESET at the end of
this series hit similar regressions: msm/mdp5 leaks hardware pipes in
mdp5_plane_atomic_check_with_state() and dereferences NULL
pipeline->mixer in blend_setup() for an active CRTC with no visible
planes; nouveau dispnv50 leaves asyw->image and nv50_head_atom zeroed
(rejecting cursor commits with -EINVAL in curs507a_acquire()); and
arm/komeda leaves clock_ratio and affected_pipes zeroed in
komeda_crtc_atomic_check().  Later commits in this series
("drm/amd/display: Take over the current stream and dc_state", "drm/vc4:
Carry the HVS channel over to created CRTC states", and "drm/msm/dpu1:
Carry the mixers over to created CRTC states") fix amdgpu, vc4, and
msm/dpu1, but leave these drivers broken.

[ ... ]

> +		crtc_state->color_mgmt_changed =3D
> +			crtc->state->degamma_lut !=3D crtc_state->degamma_lut ||
> +			crtc->state->ctm !=3D crtc_state->ctm ||
> +			crtc->state->gamma_lut !=3D crtc_state->gamma_lut;

[Severity: Low]
Does computing color_mgmt_changed only from core degamma_lut, ctm, and
gamma_lut (and color_pipeline on planes) miss driver-private color
properties?

When amdgpu_dm is built with -DAMD_PRIVATE_COLOR, private properties such
as CRTC regamma_tf_property and plane degamma_lut_property rely on
base.color_mgmt_changed to trigger hardware updates in
amdgpu_dm_commit_planes().  If those were programmed while the core color
properties remained NULL, a non-modeset reset clears the software state
but leaves color_mgmt_changed false, leaving stale color programming
active in hardware.

[ ... ]

> +		connector_state =3D connector->funcs->atomic_create_state(connector);
> +		if (IS_ERR(connector_state)) {
> +			drm_connector_list_iter_end(&conn_iter);
> +			ret =3D PTR_ERR(connector_state);
> +			return ret;
> +		}

[Severity: Medium]
Does calling connector->funcs->atomic_create_state() drop the probe-time
max_bpc default on connectors that use
drm_connector_attach_max_bpc_property()?

drm_connector_attach_max_bpc_property() initializes max_requested_bpc and
max_bpc directly on the initial connector->state, while
__drm_atomic_helper_connector_state_init() leaves both fields at 0.  On
dw-hdmi (rockchip, sun4i) and meson_encoder_hdmi, a reset therefore sets
max_requested_bpc to 0, drm_atomic_connector_check() clamps max_bpc to 0,
and drm_atomic_helper_check_modeset() sets connectors_changed (forcing a
modeset or failing a non-modeset reset with -EINVAL).

amdgpu_dm has a related mismatch: amdgpu_dm_connector_atomic_create_state()
hardcodes max_requested_bpc =3D 8 while probe sets it to 16, downgrading
>8 bpc output and setting connectors_changed on reset.  Initializing
max_requested_bpc and max_bpc from max_bpc_property's default value in
__drm_atomic_helper_connector_state_init() (and matching the probe default
in amdgpu_dm) would keep resets consistent with initial state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-drm-reset-=
state-flag-v15-0-3e176d137240@kernel.org?part=3D3
