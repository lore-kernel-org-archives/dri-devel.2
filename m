Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 395A5606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNbkjLop
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9754811350E;
	Fri, 18 Dec 2026 09:19:20 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F346311350E
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:19:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DD64340214
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:19:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE3D51F000D9;
 Fri, 18 Dec 2026 09:19:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797585554;
 bh=MzHJkMmeyXX+36dZWD1IxFS0NWCT0+0P4XEm5xmWx6o=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=TNbkjLopexcLsr/IZlThGnlJyrR097b80i0LWFIElXpS9t/XolgWwV/f8L23i5wK9
 9VfyMSjar5Yp+Xt/xadYEFMeQHjk0e7UV+P+ih4Jrwlbw31CoK9hjhh7qpPRjY805M
 Dlaie2ucoMPBvllqqP0/yAkH2T0A9CaENBBYIavcMjLa0uLsOlrQfGfZ0cJ70MpkKh
 Nub48f+fhtxoMYAGtGTpg3LnTHX6R8DQbrXBfUEx9NI3aXIoqL9zdWiFv+36y8Zl6i
 8OBfG7QeH2URb0knanoWdcBBtPr551s3diOMRDMtbKoFSGgxqOrIqKwqTuJA2dlVpp
 WyL/rRBY6+Z2w==
Message-ID: <sashiko-outbox-277144@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 12/29] drm/atomic-state-helper: Provide
 atomic_compare_state helpers
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-drm-state-readout-v12-12-fa96143f4e5b@kernel.org>
References: <20261218-drm-state-readout-v12-0-fa96143f4e5b@kernel.org>
 <20261218-drm-state-readout-v12-12-fa96143f4e5b@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:19:14 +0000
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

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] drm: drm_atomic_helper_plane_compare_state() checks raw
  unclipped coordinates
- [Medium] drm: STATE_CHECK_INFOFRAME() mismatches stale HDMI vendor
  infoframe length
- [Medium] drm/atomic-state-helper: compare unrecoverable HDCP/aspect
  connector props
- [Medium] drm/atomic-state-helper: byte-exact memcmp on quantized
  LUT/CTM blobs
- [Low] drm: drm_atomic_helper_crtc_compare_state() checks software-only
  no_vblank flag
- [Low] drm: drm_atomic_helper_connector_compare_state() checks
  tv.select_subconnector
- [Low] drm/atomic-state-helper: skip hdmi.scrambler_needed in connector
  compare
- [Low] drm/atomic-state-helper: compare legacy YUV color props with
  color_pipeline
--

commit 1c50c592f37f55377487ed4ff84d75b751c0e95b
Author: Maxime Ripard <mripard@kernel.org>

drm/atomic-state-helper: Provide atomic_compare_state helpers

This commit adds default state comparison helpers for planes, CRTCs,
connectors, and bridges, and wires the bridge private object compare
callback to the bridge's atomic_sro_compare_state hook.

> diff --git a/drivers/gpu/drm/drm_atomic_state_readout_helper.c b/drivers/=
gpu/drm/drm_atomic_state_readout_helper.c
> index a8514c141ab4c..2d3491588642e 100644
> --- a/drivers/gpu/drm/drm_atomic_state_readout_helper.c
> +++ b/drivers/gpu/drm/drm_atomic_state_readout_helper.c

[ ... ]

> @@ -1214,6 +1215,431 @@ void drm_atomic_helper_sro_install_state(struct d=
rm_atomic_sro_state *state)

[ ... ]

> +bool drm_atomic_helper_plane_compare_state(struct drm_plane *plane,
> +					   struct drm_printer *p,
> +					   struct drm_plane_state *expected,
> +					   struct drm_plane_state *actual)
> +{

[ ... ]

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
Can comparing crtc_x/y/w/h and src_w/h cause false mismatches whenever a
visible plane is partially clipped against the CRTC viewport?

drm_atomic_helper_check_plane_state() clips plane_state->src and
plane_state->dst in place while leaving the raw userspace coordinates in
crtc_x/y/w/h and src_w/h untouched, and drivers program the hardware from
the clipped rectangles.  Hardware readout cannot recover the off-screen
portions of a partially clipped plane, so checking those raw fields will
trigger spurious drm_warn() mismatches even though the clipped dst and src
size checks below already verify the scanned-out geometry.

[ ... ]

> +	/*
> +	 * The color encoding and range only apply to the YUV formats,
> +	 * and the hardware doesn't store them for the other ones. The
> +	 * format has been compared with the framebuffers already.
> +	 */
> +	if (expected->fb->format->is_yuv) {
> +		STATE_CHECK_U32(ret, p, plane->name, expected, actual, color_encoding);
> +		STATE_CHECK_U32(ret, p, plane->name, expected, actual, color_range);
> +	}

[Severity: Low]
Should color_encoding and color_range be skipped when
expected->color_pipeline is set?

For clients using DRM_CLIENT_CAP_PLANE_COLOR_PIPELINE, the legacy
COLOR_ENCODING and COLOR_RANGE properties are hidden and ignored in favor of
the colorop pipeline, leaving any previously set values stale in expected.
Comparing them unconditionally on YUV planes will produce spurious mismatch
warnings against hardware programmed from the color pipeline.

[ ... ]

> +bool drm_atomic_helper_crtc_compare_state(struct drm_crtc *crtc,
> +					  struct drm_printer *p,
> +					  struct drm_crtc_state *expected,
> +					  struct drm_crtc_state *actual)
> +{

[ ... ]

> +	/* Both active, compare everything. */
> +	STATE_CHECK_BOOL(ret, p, crtc->name, expected, actual, no_vblank);

[Severity: Low]
Is no_vblank a software-only flag that shouldn't be compared against
hardware readout?

drm_atomic_helper_check_modeset() sets no_vblank in software when
!drm_dev_has_vblank(dev), and some CRTCs (such as writeback CRTCs) set it in
atomic_check.  Because __drm_atomic_helper_crtc_state_init() leaves
no_vblank false in a pristine readout state and nothing in readout populates
it, active blocking commits on no-vblank or writeback CRTCs will hit a
spurious mismatch here.

[ ... ]

> +	STATE_CHECK_PROPERTY_BLOB(ret, p, crtc->name, expected, actual, degamma=
_lut);
> +	STATE_CHECK_PROPERTY_BLOB(ret, p, crtc->name, expected, actual, ctm);
> +	STATE_CHECK_PROPERTY_BLOB(ret, p, crtc->name, expected, actual, gamma_l=
ut);

[Severity: Medium]
Can STATE_CHECK_PROPERTY_BLOB() match degamma_lut, ctm, and gamma_lut on
hardware with lower precision than the UAPI structs?

STATE_CHECK_PROPERTY_BLOB() does a byte-exact memcmp() over the full 16-bit
channels and unvalidated reserved field of struct drm_color_lut, and over
all 64 bits of the S31.32 coefficients in struct drm_color_ctm.  Drivers
quantize these when programming hardware (for example, tidss shifts LUT
channels to 8 or 10 bits in dispc_vp_set_gamma() and drops the lower 24
fractional bits of CTM coefficients), so a blob reconstructed from hardware
cannot match the committed userspace blob byte-for-byte, producing spurious
mismatch warnings on color-management commits.

[ ... ]

> +bool drm_atomic_helper_connector_compare_state(struct drm_connector *con=
n,
> +					       struct drm_printer *p,
> +					       struct drm_connector_state *expected,
> +					       struct drm_connector_state *actual)
> +{

[ ... ]

> +	STATE_CHECK_U32(ret, p, conn->name, expected, actual, tv.select_subconn=
ector);
> +	STATE_CHECK_U32(ret, p, conn->name, expected, actual, tv.subconnector);

[Severity: Low]
Should tv.select_subconnector be excluded here, like max_bpc and
hdmi.broadcast_rgb below?

tv.select_subconnector is the userspace request (defaulting to
DRM_MODE_SUBCONNECTOR_Automatic), while tv.subconnector is the resolved
output actually driven on hardware.  Hardware registers cannot tell whether
an active output came from Automatic or an explicit selection, so checking
tv.select_subconnector will cause false mismatches on TV connectors.

[ ... ]

> +	STATE_CHECK_U32(ret, p, conn->name, expected, actual, picture_aspect_ra=
tio);
> +	STATE_CHECK_U32(ret, p, conn->name, expected, actual, content_type);
> +	STATE_CHECK_U32(ret, p, conn->name, expected, actual, hdcp_content_type=
);
> +	STATE_CHECK_U32(ret, p, conn->name, expected, actual, scaling_mode);
> +	STATE_CHECK_U32(ret, p, conn->name, expected, actual, content_protectio=
n);

[Severity: Medium]
Can content_protection, hdcp_content_type, and picture_aspect_ratio be
reliably compared against hardware readout?

DRM_MODE_CONTENT_PROTECTION_DESIRED is a software request state that
transitions asynchronously to ENABLED after authentication, whereas hardware
only knows whether encryption is active or off, so a blocking commit
requesting DESIRED will mismatch readout either way.  hdcp_content_type is
also checked unconditionally even when content_protection is UNDESIRED and
HDCP hardware is disabled.

Similarly, picture_aspect_ratio defaults to HDMI_PICTURE_ASPECT_NONE and
drm_hdmi_avi_infoframe_from_display_mode() derives the transmitted AVI
InfoFrame aspect ratio from the mode or VIC, so hardware cannot distinguish
NONE from an explicit override (and the transmitted value is already covered
by hdmi.infoframes.avi.data below).

[ ... ]

> +	STATE_CHECK_BOOL(ret, p, conn->name, expected, actual, hdmi.infoframes.=
hdmi.set);
> +	if (expected->hdmi.infoframes.hdmi.set && actual->hdmi.infoframes.hdmi.=
set)
> +		STATE_CHECK_INFOFRAME(ret, p, conn->name, expected, actual, hdmi.infof=
rames.hdmi.data);

[Severity: Medium]
Can STATE_CHECK_INFOFRAME() falsely mismatch hdmi.infoframes.hdmi.data on
non-modeset blocking commits for 4K HDMI VIC or 3D modes?

drm_atomic_helper_connector_hdmi_check() unconditionally runs
hdmi_generate_hdmi_vendor_infoframe() ->
drm_hdmi_vendor_infoframe_from_display_mode(), which calls
hdmi_vendor_infoframe_init() (setting length to 4) and fills vic or
s3d_struct without calling hdmi_vendor_infoframe_check().  On a non-modeset
commit, hdmi_vendor_infoframe_pack() does not run to update length, so
expected keeps length 4 while hardware readout via
hdmi_vendor_any_infoframe_unpack() sets length to 5 or 6, causing the raw
memcmp() in STATE_CHECK_INFOFRAME() to fail even when the wire infoframes
are identical.

[ ... ]

> +	STATE_CHECK_U64(ret, p, conn->name, expected, actual, hdmi.tmds_char_ra=
te);
> +
> +	/*
> +	 * hdmi.scrambler_needed is derived from hdmi.tmds_char_rate, so
> +	 * comparing tmds_char_rate already covers it.
> +	 */

[Severity: Low]
Does skipping hdmi.scrambler_needed leave it unverified during readout?

During SRO readout, drm_atomic_helper_sro_readout_connector_state() does not
derive hdmi.scrambler_needed from hdmi.tmds_char_rate, so each driver's
readout hook must populate it directly.  Without comparing it here, a driver
that forgets to set hdmi.scrambler_needed on modes above 340 MHz will pass
verification and install a state with scrambling marked false, which
consumers like drm_connector_hdmi_enable_scrambling() check directly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-drm-state-=
readout-v12-0-fa96143f4e5b@kernel.org?part=3D12
