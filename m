Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4815606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tq8dqFiT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1FC1010E4EF;
	Fri,  4 Dec 2026 08:19:55 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 042C010E4EF
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 08:19:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id EBCF16012A;
 Fri,  4 Dec 2026 08:19:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70B6B1F000C2;
 Fri,  4 Dec 2026 08:19:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796372387;
 bh=klipGcoeYoybQYy+5izxQVTllUfo86fEVcFFhrMSrJE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Tq8dqFiTMyjsD/89WlVNnveNNNUEUUOdw+ScJxHA+vSYMX+xZxi4Sdul2ZPIAEvQl
 7JZrdRPD6XEpTj+qLmLCfm+AmqSbWSCoqKDU/8T9AcFy3hBCk2/Y8YOQGk6JHFvAFo
 z4DWJNAfrnL1+Xo7IMNmPK96yUan97myaVPkbJo6AYdQk5aHzdWmK+3QXkLr4jexT/
 F1qvguI72XE9QKiSGEI/et39uy2v5B7iSKuL6ZAfubx9Z3VH+NdsX3VGlmEWNM8Dg9
 nQyhUeKmOk8TmdDnsJEa8akmh9/NMdDSuOCPqQj5/9XlMO8wjJXwyQDDq5NDpKmJd3
 cDtg/IlgaFMzg==
Message-ID: <sashiko-outbox-249384@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 3/5] drm/bridge: trilinear: add the DPTX DRM bridge
To: "Luo Liu" <Luo.Liu@cixtech.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204074239.133559-4-Luo.Liu@cixtech.com>
References: <20261204074239.133559-1-Luo.Liu@cixtech.com>
 <20261204074239.133559-4-Luo.Liu@cixtech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 08:19:47 +0000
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
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] drm/bridge: trilinear: dptx_bridge_attach() omits downstream
  bridge chaining
- [Medium] drm/bridge: unquantized bpc and missing zero info->bpc cap in
  dptx_cal_bpc()
- [Medium] drm/bridge: UAF of dp->dev in dptx_bridge_atomic_enable()
  error paths
- [Medium] drm/bridge: trilinear: UAF calling device_link_del() after
  consumer removal
- [Medium] drm/bridge: trilinear: dptx_bridge_atomic_check() validates
  link on DPMS off
- [Low] drm/bridge: unreachable RGB bpc fallback in
  dptx_pick_format_bpc()
- [Low] drm/bridge: 32-bit overflow in dptx_hw_stream_timing_set() from
  valid modes
--

commit a2fe608ed44e66c7e1c705abc9a47feab7f0a6e0
Author: Luo Liu <Luo.Liu@cixtech.com>

drm/bridge: trilinear: add the DPTX DRM bridge

This commit adds the DRM bridge layer for the Trilinear DisplayPort
transmitter, covering detection, EDID and downstream mode enumeration,
mode validation, format and bpc selection, atomic enable and disable, and
device-link management on attach and detach.

> diff --git a/drivers/gpu/drm/bridge/trilinear/dptx_drm.c b/drivers/gpu/dr=
m/bridge/trilinear/dptx_drm.c
> new file mode 100644
> index 0000000000000..55e8caef39a2d
> --- /dev/null
> +++ b/drivers/gpu/drm/bridge/trilinear/dptx_drm.c

[ ... ]

> +static int dptx_cal_bpc(struct drm_connector_state *connector_state,
> +			int format, int bpc)
> +{
> +	struct drm_display_info *info =3D
> +		&connector_state->connector->display_info;
> +
> +	if (dptx_bt2020_colorspace(connector_state))
> +		bpc =3D min(bpc, 10);
> +
> +	if (info->bpc)
> +		bpc =3D min_t(int, bpc, info->bpc);
> +
> +	if (connector_state->max_requested_bpc)
> +		bpc =3D min(bpc, connector_state->max_requested_bpc);
> +
> +	if (bpc < 6)
> +		return -EINVAL;
> +
> +	if (bpc < 8 && format !=3D DRM_OUTPUT_COLOR_FORMAT_RGB444)
> +		return -EINVAL;
> +
> +	return bpc;
> +}

[Severity: Medium]
Can dptx_cal_bpc() return an odd bpc value that the hardware register
programming silently maps to 8 bpc?

max_requested_bpc comes from a continuous range property, so userspace can
request values such as 7 or 9.  dptx_cal_bpp() computes the transfer unit
and user data count from that unquantized bpp, while dptx_hw_stream_misc()
and dptx_hw_stream_format_set() in dptx_hw.c only encode discrete DP depths
(6, 8, 10, 12, 16) and fall through to 8 bpc for anything else, corrupting
stream framing and exceeding a 7-bpc cap.

Separately, when a sink leaves info->bpc as 0 (treated as 8 bpc elsewhere
in the driver), skipping the info->bpc cap lets 10-bpc YCbCr 4:2:2 or
BT.2020 RGB exceed the sink's default 8-bpc depth.  Clamping against
info->bpc ? info->bpc : 8 and rounding bpc down to the nearest discrete DP
depth would prevent both mismatches.

[ ... ]

> +			if (suggest_bpc > 10 &&
> +			    !compute_available_clock_rate(dp, conn_state, 10,
> +							  adjusted_mode->clock,
> +							  format, bpc, bpp)) {
> +				if (color_format)
> +					*color_format =3D format;
> +				return 0;
> +			}
> +
> +			if (!compute_available_clock_rate(dp, conn_state,
> +							  suggest_bpc,
> +							  adjusted_mode->clock,
> +							  format, bpc, bpp)) {

[Severity: Low]
Does trying 10 bpc before suggest_bpc make 12-bpc RGB unreachable?

When a sink advertises more than 10 bpc, the first check succeeds and
returns early at 10 bpc if link bandwidth allows; if 10 bpc does not fit,
the higher suggest_bpc requires more bandwidth and can never succeed
either.

[ ... ]

> +static int dptx_bridge_atomic_check(struct drm_bridge *bridge,
> +				    struct drm_bridge_state *bridge_state,
> +				    struct drm_crtc_state *crtc_state,
> +				    struct drm_connector_state *conn_state)
> +{
> +	struct dptx_dev *dp =3D bridge_to_dp(bridge);
> +	int bpc;
> +	int bpp;
> +	int ret;
> +	bool vsc_supported;
> +
> +	if (!conn_state->crtc)
> +		return 0;
> +
> +	if (!dptx_adjust_mode(&crtc_state->mode, &crtc_state->adjusted_mode))
> +		return -EINVAL;

[Severity: Low]
Can a custom userspace mode accepted here overflow 32-bit arithmetic when
programming the secondary data window?

Neither dptx_bridge_mode_valid() nor dptx_bridge_atomic_check() caps
htotal - hdisplay below U16_MAX, so a custom mode with large horizontal
blanking (over 35349 pixels at HBR2 or 23566 at HBR3) wraps modulo 2^32 in
dptx_hw_stream_timing_set():

drivers/gpu/drm/bridge/trilinear/dptx_hw.c:dptx_hw_stream_timing_set() {
    ...
	dptx_hw_write(hw, DPTX_SECONDARY_DATA_WINDOW(stream_id),
		      (mode->htotal - mode->hdisplay) * (link_rate / 40) *
		      9 / mode->clock);
    ...
}

Because link_rate is u32, the numerator overflows before division by
mode->clock and writes a corrupted secondary data window.  Using 64-bit
arithmetic with mul_u32_u32() and div_u64() would avoid the wraparound.

> +	scoped_guard(mutex, &dp->lock) {
> +		ret =3D dptx_pick_config(dp, conn_state, &crtc_state->mode,
> +				       &crtc_state->adjusted_mode,
> +				       NULL, &bpc, &bpp);
> +		vsc_supported =3D dp->hw->ops->vsc_supported(dp->hw);
> +	}
> +	if (ret)
> +		return ret;

[Severity: Medium]
Can dptx_bridge_atomic_check() reject a DPMS off commit after hot-swapping
to a lower-bandwidth sink?

When an active high-bandwidth sink (such as 4-lane HBR2 at 4K@60Hz) is
swapped for a lower-bandwidth sink, the HPD worker updates
dp->link_max_lanes and dp->link_max_rate immediately.  A subsequent DPMS
off commit sets crtc_state->active to false while leaving conn_state->crtc
non-NULL and mode_changed and connectors_changed false.

In drm_atomic_helper_check_modeset(), mode_valid() skips the connector in
that case, but mode_fixup() still calls drm_atomic_bridge_chain_check().
Unconditionally running dptx_pick_config() against the new sink's lower
limits then returns -EINVAL and prevents userspace from turning the output
off.  Skipping link validation when !crtc_state->active (or when
!crtc_state->mode_changed && !crtc_state->connectors_changed) would avoid
this.

[ ... ]

> +	ret =3D dp->ops->prepare(dp);
> +	if (ret) {
> +		if (ret !=3D -ENODEV)
> +			dev_err(dp->dev, "failed to prepare DP output: %d\n",
> +				ret);
> +		return;
> +	}
> +
> +	ret =3D dptx_bridge_mode_set(dp, crtc_state, conn_state);
> +	if (ret) {
> +		dev_err(dp->dev, "failed to set DP mode: %d\n", ret);
> +		goto err_unprepare;
> +	}
> +
> +	ret =3D dp->ops->encoder_enable(dp, 0, true);
> +	if (ret) {
> +		dev_err(dp->dev, "failed to enable DP output: %d\n", ret);
> +		goto err_unprepare;
> +	}

[Severity: Medium]
Can these dev_err(dp->dev, ...) calls hit a use-after-free if the
transmitter platform device is removed concurrently?

struct dptx_dev can outlive its backing platform device while the
refcounted drm_bridge remains attached, and neither
__devm_drm_bridge_alloc() nor probe takes a get_device(dp->dev) reference.
Because dp->lock is not held across prepare(), dptx_bridge_mode_set(), and
encoder_enable(), platform device removal can finish in between:

CPU0                              CPU1
dptx_bridge_atomic_enable()
  dp->ops->prepare(dp) -> 0
                                  device_del(dp->dev)
                                    ... -> dptx_deinit()
                                      dp->released =3D true
                                    put_device(dp->dev)  (freed)
  dptx_bridge_mode_set() -> -ENODEV
  dev_err(dp->dev, ...)           <-- use-after-free

The same race applies to the encoder_enable() error path and to the
prepare() error path after a non--ENODEV failure.  Logging with
drm_err(bridge->dev, ...) or holding a get_device(dp->dev) reference until
dptx_bridge_destroy() would prevent this.

[ ... ]

> +static int dptx_bridge_attach(struct drm_bridge *bridge,
> +			      struct drm_encoder *encoder,
> +			      enum drm_bridge_attach_flags flags)
> +{
> +	struct dptx_dev *dp =3D bridge_to_dp(bridge);
> +	int ret;
> +
> +	if (!(flags & DRM_BRIDGE_ATTACH_NO_CONNECTOR))
> +		return -EINVAL;
> +
> +	scoped_guard(mutex, &dp->lock) {
> +		if (dp->released) {
> +			ret =3D -ENODEV;
> +		} else {
> +			ret =3D dp->hw->ops->aux_register(dp->hw, bridge->dev);
> +			if (!ret) {
> +				dp->link =3D device_link_add(bridge->dev->dev,
> +							   dp->dev,
> +							   DL_FLAG_STATELESS);
> +				if (dp->link) {
> +					WRITE_ONCE(dp->hpd_stopped, false);
> +					dp->attached =3D true;
> +				} else {
> +					dp->hw->ops->aux_unregister(dp->hw);
> +					ret =3D -EINVAL;
> +				}
> +			}
> +		}
> +	}
> +	if (ret)
> +		return ret;
> +
> +	/* The bridge may have been attached long after the sink was plugged. */
> +	dp->ops->replay_deferred_hotplug(dp);
> +
> +	return 0;
> +}

[Severity: High]
Does omitting downstream bridge chaining in dptx_bridge_attach() break
out-of-band USB-C HPD delivery?

dptx_hpd_notify() relies on external drm_bridge_connector_hpd_notify()
calls when dp->oob_hpd is set.  Because neither probe nor
dptx_bridge_attach() acquires and chains a downstream bridge from port@1,
dp->bridge stays the last bridge in encoder->bridge_chain.

drm_bridge_connector_init() then sets connector->fwnode to the DP
controller's of_node rather than the usb-c-connector node, so
drm_connector_oob_hotplug_event() from typec_displayport fails to match in
drm_connector_find_by_fwnode() and silently drops every USB-C hotplug
event.  Any downstream bridge or panel wired to port@1 as described in the
DT binding also cannot be attached.

> +static void dptx_bridge_detach(struct drm_bridge *bridge)
> +{
> +	struct dptx_dev *dp =3D bridge_to_dp(bridge);
> +	struct device_link *link;
> +
> +	/* Stop workers before the connector goes away. */
> +	dp->ops->quiesce_hpd(dp);
> +
> +	scoped_guard(mutex, &dp->lock) {
> +		dp->attached =3D false;
> +
> +		if (!dp->released)
> +			dp->hw->ops->aux_unregister(dp->hw);
> +
> +		link =3D dp->link;
> +		dp->link =3D NULL;
> +	}
> +
> +	if (link)
> +		device_link_del(link);
> +}

[Severity: Medium]
Can calling device_link_del() on the cached dp->link pointer hit a
use-after-free if the consumer display controller is removed while
userspace holds the DRM device open?

When a display controller defers drm_mode_config_cleanup() via
drmm_mode_config_init() and userspace keeps /dev/dri/cardN open,
device_del(bridge->dev->dev) runs device_links_purge() and frees all
supplier links, including DL_FLAG_STATELESS ones, before the final
drm_dev_put() invokes drm_encoder_cleanup() -> dptx_bridge_detach().

Passing the cached pointer to device_link_del() then dereferences freed
memory and violates the drivers/base/core.c contract against calling
device_link_del() after links are purged.  Removing the link with
device_link_remove(consumer, dp->dev) instead of caching a raw struct
device_link pointer avoids dereferencing a purged link.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204074239.1335=
59-1-Luo.Liu@cixtech.com?part=3D3
