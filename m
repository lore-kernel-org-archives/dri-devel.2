Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0328D606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGKVYV/B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6829E10E355;
	Fri, 18 Dec 2026 09:53:25 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A68F10F06E
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:53:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D9FB861EF2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:53:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81A4D1F000D9;
 Fri, 18 Dec 2026 09:53:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797587598;
 bh=gWmqLMMMovG4GRtOOg32Pc6/FEjcKuEX7YgBRJdEsa4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=AGKVYV/BiEKBONNeRlAXBODQUoh+59s2hrCScw8JFPgwaxNCgS/zKGsVWQlnxxIUW
 08SwTtZZb52PlmLU2DNgAh//2oHrJsv+OT/h6MHtnA/b6BM/LG5A+qiiEK+qYLeXet
 IWfpk8n2TEAYXCj/uRzomFebUHaXOXs/9gLhf0FBs1TVlnr7iWFjXawjVdqr/EV0Ft
 a9v8aCsMmoEJy4xEOH8boD6KUqDf/9DalSV1bnIEsbhwhIt6FU3oGMJvszyuzi6+xN
 pQH3s4jCJG2/g8zY9ySbV0jlxMlOEgX/K9Ak/oQn/NzZ0zNjCd0JEfqb5jZkQ3n9iE
 2RnAtjB4FY0LQ==
Message-ID: <sashiko-outbox-277240@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH DO NOT MERGE v12 29/29] drm/tidss: oldi: Implement
 hardware state readout
To: "Maxime Ripard" <mripard@kernel.org>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-drm-state-readout-v12-29-fa96143f4e5b@kernel.org>
References: <20261218-drm-state-readout-v12-0-fa96143f4e5b@kernel.org>
 <20261218-drm-state-readout-v12-29-fa96143f4e5b@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 09:53:18 +0000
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

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] drm/tidss: unchecked tidss_runtime_get() in
  tidss_oldi_read_config()
- [Medium] drm/tidss: OLDI readout omits link-mode validation against
  link_type
- [Medium] drm/tidss: OLDI readout ignores OLDI_PD_CTRL IO and bandgap
  power state
- [Medium] drm/tidss: tidss_oldi_atomic_check() misses mode_changed on
  bus change
- [Low] drm/tidss: commit message inaccurately claims AM65x uses
  tidss_oldi bridge
- [Low] drm/tidss: unused bitfield.h and drm_panel.h includes in
  tidss_oldi.c
--

commit db0fce6776bbf77b723099fdd8a92e2eb72ecb04
Author: Maxime Ripard <mripard@kernel.org>

drm/tidss: oldi: Implement hardware state readout

This commit adds hardware state readout and connector readout hooks to
the tidss OLDI bridge driver so pipelines left enabled by firmware can
be matched against the first atomic commit.

> On the AM65x and the AM625, an OLDI transmitter sits between a video
> port and the panel or the bridge it drives. Without a readout of the
> transmitter, the bridge chain of a pipeline the firmware left running
> has no state for it, and the first commit can't be matched against what
> is programmed.

[Severity: Low]
Is mentioning AM65x accurate here?

On AM65x the OLDI TX is modeled as part of DSS VP0 (see
dispc_vp_is_am65x_oldi()) with no oldi-transmitters DT node, so
tidss_oldi_init() returns early without registering a bridge and AM65x
OLDI readout is already handled in dispc_vp_get_bus_format().

> diff --git a/drivers/gpu/drm/tidss/tidss_oldi.c b/drivers/gpu/drm/tidss/t=
idss_oldi.c
> index f767b0c115ac3..0ad4ef34ba640 100644
> --- a/drivers/gpu/drm/tidss/tidss_oldi.c
> +++ b/drivers/gpu/drm/tidss/tidss_oldi.c
> @@ -5,6 +5,7 @@
>   * Aradhya Bhatia <a-bhatia1@ti.com>
>   */
> =20
> +#include <linux/bitfield.h>
>  #include <linux/clk.h>
>  #include <linux/of.h>
>  #include <linux/of_graph.h>
> @@ -13,8 +14,12 @@
>  #include <linux/regmap.h>
> =20
>  #include <drm/drm_atomic_helper.h>
> +#include <drm/drm_atomic_state_readout.h>
> +#include <drm/drm_atomic_state_readout_helper.h>
>  #include <drm/drm_bridge.h>
> +#include <drm/drm_connector.h>
>  #include <drm/drm_of.h>
> +#include <drm/drm_panel.h>

[Severity: Low]
Are linux/bitfield.h and drm/drm_panel.h used anywhere in this file?
Neither header appears to have any symbols referenced in tidss_oldi.c.

[ ... ]

> @@ -350,6 +355,154 @@ tidss_oldi_mode_valid(struct drm_bridge *bridge,
>  	return MODE_OK;
>  }
> =20
> +static u32 tidss_oldi_read_config(struct tidss_oldi *oldi)
> +{
> +	u32 cfg;
> +
> +	tidss_runtime_get(oldi->tidss);
> +	cfg =3D tidss_get_oldi_config(oldi->tidss, oldi->parent_vp);
> +	tidss_runtime_put(oldi->tidss);
> +
> +	return cfg;
> +}

[Severity: Medium]
Can this underflow dev->power.usage_count and read an unpowered register
if tidss_runtime_get() fails?

tidss_runtime_get() wraps pm_runtime_resume_and_get(), which drops its
usage reference on error.  Ignoring a negative return here still calls
tidss_get_oldi_config() while the DSS may be suspended and then calls
tidss_runtime_put() without a matching get.

Returning an int error code (with cfg via an out-parameter) would also
let callers abort state readout on failure, matching
tidss_crtc_readout_state().

> +static int
> +tidss_oldi_bridge_readout_state(struct drm_bridge *bridge,
> +				struct drm_atomic_sro_state *state,
> +				struct drm_bridge_state *bridge_state,
> +				struct drm_crtc_state *crtc_state,
> +				struct drm_connector_state *conn_state)
> +{
> +	struct tidss_oldi *oldi =3D drm_bridge_to_tidss_oldi(bridge);
> +	const struct oldi_bus_format *bus_fmt =3D NULL;
> +	unsigned int i;
> +	u32 cfg, map, flags;
> +
> +	cfg =3D tidss_oldi_read_config(oldi);
> +
> +	/* The transmitter is off, there is nothing to read out. */
> +	if (!(cfg & OLDI_ENABLE))
> +		return 0;

[Severity: Medium]
Should this and tidss_oldi_bridge_connector_readout() also check
OLDI_PD_CTRL in oldi->io_ctrl?

tidss_oldi_atomic_pre_enable() clears the active-low TX lane and bandgap
power-down bits in OLDI_PD_CTRL via tidss_oldi_tx_power().  If firmware
set OLDI_ENABLE with those bits still asserted, a matching first commit
skips tidss_oldi_atomic_pre_enable() and leaves the LVDS lanes off.

> +	/*
> +	 * The most significant bit of the data mapping field carries
> +	 * the dual-link flag rather than the LVDS mapping: mask it out
> +	 * before looking for the bus format the mapping corresponds
> +	 * to.
> +	 */
> +	map =3D cfg & (OLDI_MAP & ~BIT(3));

[Severity: Medium]
Should readout validate the link-mode bits in cfg (BIT(3),
OLDI_DUALMODESYNC, OLDI_CLONE_MODE, OLDI_MASTERSLAVE, and OLDI_SRC)
against oldi->link_type instead of just masking out BIT(3)?

If firmware left a mismatched link mode programmed (such as dual-link on
a single-link board), accepting it here lets the first commit skip
tidss_oldi_atomic_pre_enable() instead of returning -EINVAL to trigger a
hardware reset.

Disabling a single-link instance later would also only power down
oldi->oldi_instance, leaving the companion TX lane powered on.

[ ... ]

> +	bridge_state->input_bus_cfg.format =3D bus_fmt->input_bus_fmt;
> +	bridge_state->output_bus_cfg.format =3D bus_fmt->bus_fmt;

[ ... ]

> +	flags =3D conn_state->connector->display_info.bus_flags;
> +
> +	if (cfg & OLDI_DEPOL) {
> +		flags &=3D ~DRM_BUS_FLAG_DE_HIGH;
> +		flags |=3D DRM_BUS_FLAG_DE_LOW;
> +	} else if (flags & DRM_BUS_FLAG_DE_LOW) {
> +		flags &=3D ~DRM_BUS_FLAG_DE_LOW;
> +		flags |=3D DRM_BUS_FLAG_DE_HIGH;
> +	}
> +
> +	bridge_state->output_bus_cfg.flags =3D flags;

[Severity: Medium]
Does tidss_oldi_atomic_check() need to set crtc_state->mode_changed when
the negotiated bus format or DE polarity differs from the readout state?

If firmware left the OLDI active at the panel's native timings with a
different LVDS mapping (such as JEIDA_24 instead of SPWG_24) or opposite
OLDI_DEPOL, the first matching commit updates the bridge state in
drm_atomic_bridge_chain_check() without setting mode_changed.

tidss_oldi_atomic_pre_enable() is then skipped, leaving
DISPC_VP_DSS_OLDI_CFG misprogrammed and causing post-commit readout
comparison to report a mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-drm-state-=
readout-v12-0-fa96143f4e5b@kernel.org?part=3D29
