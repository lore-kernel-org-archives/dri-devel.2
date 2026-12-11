Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21834606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 18:21:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tnish73t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 903A710E9E9;
	Fri, 11 Dec 2026 18:21:27 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B6E2010EE60
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 18:21:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6EC4A401C5
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 18:21:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F9861F01562;
 Fri, 11 Dec 2026 18:21:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797013280;
 bh=LA1B1aWmzddoy5Jit5O8+xJIDHhuatVAtwS6066L3ek=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Tnish73tgtF8quB9q2z0Wws5/QAY3kzCF196WlM+ZfKM4jpwEJ9U3DEGTOfCDtQNT
 QSa61XDw4/9VbAN7jmf61nqMbamTmwccSUpYHShr53gqrXyrZFXVMN2OYdlIOOYI0z
 rMQjm7sBlEh/7rF7TAXGtzVuHOK4rOY0q03xzRx93X2Tk3RKF3aY1Djk3Am1gEAur6
 MOZziVC2U7CLY1MhoxYIxfgID94x0b6R3A4IjgE/P+sAUdjofG+PIZaIR47TA+7Az3
 am/aAPdcnsvtQybZpNzmTtr8ZlV56rq13hSpBLkZbNggTeiz+QkD33QiSd11BSdxSb
 QOHxB0V0rY1Jw==
Message-ID: <sashiko-outbox-264274@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 12/30] drm/atomic-state-helper: Provide
 atomic_compare_state helpers
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261211-drm-state-readout-v11-12-7f0b26824fa4@kernel.org>
References: <20261211-drm-state-readout-v11-0-7f0b26824fa4@kernel.org>
 <20261211-drm-state-readout-v11-12-7f0b26824fa4@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 18:21:19 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] drm: drm_atomic_helper_fb_compare() compares UAPI
  DRM_MODE_FB_MODIFIERS flag
- [Medium] drm: drm_atomic_helper_plane_compare_state() checks unclipped
  raw coordinates
- [Medium] drm: drm_atomic_helper_crtc_compare_state() skips
  self_refresh_active check
- [Medium] drm/bridge: drm_bridge_atomic_compare_priv_state() fails when
  hook is NULL
- [Medium] drm/atomic-state-helper: plane compare checks YUV color
  properties for RGB
- [Medium] drm/atomic-state-helper: CRTC compare checks unadjusted mode
  and aspect ratio
- [Medium] drm: STATE_CHECK_INFOFRAME() mismatches stale HDMI vendor
  infoframe length
- [Low] drm: drm_atomic_helper_crtc_compare_state() omits
  sharpness_strength
--

commit 8c9223f2c22c027ec94ab02c6a06a53ddd3e0c1b
Author: Maxime Ripard <mripard@kernel.org>

drm/atomic-state-helper: Provide atomic_compare_state helpers

This commit adds default atomic_sro_compare_state helpers for planes, CRTCs,
connectors, and bridges, and wires up the bridge private object compare
callback.

> diff --git a/drivers/gpu/drm/drm_atomic_state_readout_helper.c b/drivers/=
gpu/drm/drm_atomic_state_readout_helper.c
> index 7a7bed0bca0f9..b086061c9d172 100644
> --- a/drivers/gpu/drm/drm_atomic_state_readout_helper.c
> +++ b/drivers/gpu/drm/drm_atomic_state_readout_helper.c

[ ... ]

> @@ -1072,6 +1073,408 @@ void drm_atomic_helper_sro_install_state(struct d=
rm_atomic_sro_state *state)
>  }
>  EXPORT_SYMBOL(drm_atomic_helper_sro_install_state);
> =20
> +static bool drm_atomic_helper_fb_compare(struct drm_printer *p,
> +					 struct drm_framebuffer *expected,
> +					 struct drm_framebuffer *actual)
> +{
> +	unsigned int i;
> +	bool ret =3D true;
> +
> +	STATE_CHECK_FORMAT_INFO(ret, p, "framebuffer", expected, actual, format=
);

[ ... ]

> +	STATE_CHECK_U64(ret, p, "framebuffer", expected, actual, modifier);
> +	STATE_CHECK_S32_X(ret, p, "framebuffer", expected, actual, flags);

[Severity: Medium]
Will comparing fb->flags unmasked trigger false mismatches on
DRM_MODE_FB_MODIFIERS?

DRM_MODE_FB_MODIFIERS is a UAPI creation flag copied from mode_cmd->flags
in drm_helper_mode_fill_fb_struct(), not hardware state.  For an identical
linear framebuffer, modifier-aware ADDFB2 callers set DRM_MODE_FB_MODIFIERS
while in-kernel clients leave flags at 0, so hardware readout cannot
distinguish them and blocking commits log spurious mismatch warnings.

Since modifier is already checked above, masking out DRM_MODE_FB_MODIFIERS
and comparing only hardware-observable flags (such as
DRM_MODE_FB_INTERLACED) would avoid this.

[ ... ]

> +	/* Both enabled, compare framebuffer and geometry. */
> +	if (!drm_atomic_helper_fb_compare(p, expected->fb, actual->fb))
> +		ret =3D false;
> +
> +	STATE_CHECK_S32(ret, p, plane->name, expected, actual, crtc_x);
> +	STATE_CHECK_S32(ret, p, plane->name, expected, actual, crtc_y);
> +	STATE_CHECK_U32(ret, p, plane->name, expected, actual, crtc_w);
> +	STATE_CHECK_U32(ret, p, plane->name, expected, actual, crtc_h);
> +
> +	/*
> +	 * NOTE: We can't check src_x and src_y: the source offsets are
> +	 * baked into the DMA base address and cannot be read back.
> +	 */
> +	STATE_CHECK_U32_16_16(ret, p, plane->name, expected, actual, src_w);
> +	STATE_CHECK_U32_16_16(ret, p, plane->name, expected, actual, src_h);

[Severity: Medium]
Can comparing crtc_x, crtc_y, crtc_w, crtc_h, src_w, and src_h cause false
mismatches when a visible plane is partially clipped?

Those fields hold the raw unclipped userspace coordinates, whereas
drm_atomic_helper_check_plane_state() clips src and dst to the CRTC
viewport and leaves the raw fields unchanged.  Because display hardware
only stores the clipped scanout window, any partially off-screen plane
(such as a cursor extending past a screen edge) will mismatch on readout
and trigger drm_warn() messages.

The clipped dst rectangle and src width/height are already compared below,
so dropping the raw coordinate checks would cover both clipped and
unclipped planes.

[ ... ]

> +	STATE_CHECK_U32(ret, p, plane->name, expected, actual, color_encoding);
> +	STATE_CHECK_U32(ret, p, plane->name, expected, actual, color_range);

[Severity: Medium]
Should color_encoding and color_range only be compared for non-RGB formats?

Both properties apply only to YUV formats, and drivers bypass CSC hardware
when scanning out RGB framebuffers, leaving readout at the plane's default
values from __drm_atomic_helper_plane_state_init().  If userspace switches
a plane from YUV back to RGB without resetting those properties, the stale
values in expected->color_encoding and expected->color_range will mismatch
the defaults in actual and log spurious warnings.

Gating these two checks on expected->fb->format->is_yuv (and
actual->fb->format && actual->fb->format->is_yuv) would avoid this.

[ ... ]

> +bool drm_atomic_helper_crtc_compare_state(struct drm_crtc *crtc,
> +					  struct drm_printer *p,
> +					  struct drm_crtc_state *expected,
> +					  struct drm_crtc_state *actual)
> +{
> +	bool ret =3D true;
> +
> +	STATE_CHECK_PTR(ret, p, crtc->name, expected, actual, crtc);
> +	STATE_CHECK_BOOL(ret, p, crtc->name, expected, actual, active);
> +
> +	/* Both inactive, mode and properties are meaningless. */
> +	if (!expected->active && !actual->active)
> +		return ret;

[Severity: Medium]
Does this early return make the self_refresh_active check below
unreachable when self-refresh is actually enabled?

drm_self_refresh_transition() always pairs active =3D false with
self_refresh_active =3D true in a blocking commit, while
__drm_atomic_helper_crtc_duplicate_state() resets self_refresh_active to
false.  Returning early whenever both states are inactive silently skips
the self_refresh_active comparison during self-refresh entry transitions.

Checking self_refresh_active before this early return would catch
mismatches when entering self-refresh.

[ ... ]

> +	STATE_CHECK_DISPLAY_MODE(ret, p, crtc->name, expected, actual, mode);
> +	STATE_CHECK_DISPLAY_MODE(ret, p, crtc->name, expected, actual, adjusted=
_mode);

[Severity: Medium]
Can comparing both mode and adjusted_mode with STATE_CHECK_DISPLAY_MODE()
cause false mismatches on standard HDMI modes and adjusted timings?

STATE_CHECK_DISPLAY_MODE() calls drm_mode_equal(), which enforces
DRM_MODE_MATCH_ASPECT_RATIO and DRM_MODE_MATCH_3D_FLAGS.  Standard CEA-861
modes from EDID set picture_aspect_ratio (for example
HDMI_PICTURE_ASPECT_16_9), which CRTC timing registers do not store, so
readout leaves it at HDMI_PICTURE_ASPECT_NONE and fails comparison.

In addition, when a CRTC, encoder, or bridge modifies adjusted_mode during
atomic_check, hardware only reflects adjusted_mode and cannot reconstruct
the unadjusted userspace mode.

[ ... ]

> +	STATE_CHECK_BOOL(ret, p, crtc->name, expected, actual, vrr_enabled);
> +	STATE_CHECK_BOOL(ret, p, crtc->name, expected, actual, self_refresh_act=
ive);
> +	STATE_CHECK_U32(ret, p, crtc->name, expected, actual, scaling_filter);
> +	STATE_CHECK_U64(ret, p, crtc->name, expected, actual, background_color);
> +
> +	return ret;
> +}

[Severity: Low]
Should drm_atomic_helper_crtc_compare_state() also compare
sharpness_strength?

struct drm_crtc_state carries u8 sharpness_strength for hardware sharpening
intensity, so omitting it here means SRO drivers using this helper will
silently miss sharpness_strength readout mismatches.

[ ... ]

> +	STATE_CHECK_BOOL(ret, p, conn->name, expected, actual, hdmi.infoframes.=
hdmi.set);
> +	if (expected->hdmi.infoframes.hdmi.set && actual->hdmi.infoframes.hdmi.=
set)
> +		STATE_CHECK_INFOFRAME(ret, p, conn->name, expected, actual, hdmi.infof=
rames.hdmi.data);

[Severity: Medium]
Can STATE_CHECK_INFOFRAME() report a false mismatch on HDMI vendor
infoframes during non-modeset blocking commits for 4K HDMI VIC or 3D modes?

On any commit touching the connector,
drm_atomic_helper_connector_hdmi_check() calls
hdmi_generate_hdmi_vendor_infoframe() ->
drm_hdmi_vendor_infoframe_from_display_mode(), which initializes
frame->length to 4 and never calls hdmi_vendor_infoframe_check() to update
it to 5 or 6.  Because write_infoframe() only runs during modeset enable
hooks, non-modeset commits leave expected->hdmi.infoframes.hdmi.data with
length 4 while hdmi_infoframe_unpack() reads back length 5 or 6, causing
raw memcmp() in STATE_CHECK_INFOFRAME() to fail.

Calling hdmi_vendor_infoframe_check() in
hdmi_generate_hdmi_vendor_infoframe() or packing/normalizing the infoframe
before comparison would avoid this mismatch.

> diff --git a/drivers/gpu/drm/drm_bridge.c b/drivers/gpu/drm/drm_bridge.c
> index 60a1ceef40c9c..5716348f35b59 100644
> --- a/drivers/gpu/drm/drm_bridge.c
> +++ b/drivers/gpu/drm/drm_bridge.c
> @@ -640,6 +640,21 @@ drm_bridge_atomic_readout_priv_state(struct drm_priv=
ate_obj *obj,
>  	return 0;
>  }
> =20
> +static bool drm_bridge_atomic_compare_priv_state(struct drm_private_obj =
*obj,
> +						 struct drm_printer *p,
> +						 struct drm_private_state *a,
> +						 struct drm_private_state *b)
> +{
> +	struct drm_bridge *bridge =3D drm_priv_to_bridge(obj);
> +	struct drm_bridge_state *state_a =3D drm_priv_to_bridge_state(a);
> +	struct drm_bridge_state *state_b =3D drm_priv_to_bridge_state(b);
> +
> +	if (bridge->funcs->atomic_sro_compare_state)
> +		return bridge->funcs->atomic_sro_compare_state(bridge, p, state_a, sta=
te_b);
> +	else
> +		return false;
> +}

[Severity: Medium]
Should this return true instead of false when
bridge->funcs->atomic_sro_compare_state is NULL?

When drm.atomic_readout is set to 2 or 3 (DRM_ATOMIC_SRO_SKIP_MISSING_COMPA=
RE
or DRM_ATOMIC_SRO_SKIP_MISSING_READOUT), drm_bridge_attach() still attaches
drm_bridge_priv_state_funcs_with_sro to bridges that omit
atomic_sro_compare_state.  Returning false here makes
drm_atomic_sro_readout_and_compare() log a spurious private object mismatch
warning on every blocking commit for an active bridge pipeline, instead of
skipping the comparison as it does for other object types.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-drm-state-=
readout-v11-0-7f0b26824fa4@kernel.org?part=3D12
