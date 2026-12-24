Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC2E0606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h/bcBkLK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 535A710EB9D;
	Thu, 24 Dec 2026 09:22:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 490C810E110;
 Thu, 24 Dec 2026 09:22:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 087CC60D75;
 Thu, 24 Dec 2026 09:22:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9B121F000D9;
 Thu, 24 Dec 2026 09:22:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798104141;
 bh=WuDsPpLDeC9D0pk89taUJwgpy3JPmaNxV3j3YUIChSI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=h/bcBkLKmRU93MlPuHTn7XFsvkZgrCpZBLpdrUBGI1USWIIuwXPraLu9fIKZd5p2u
 rtCl2LnpE3weDWavcDopnDYbdakPANfWZy0mqEK6uOUclnI50Lz7pcaNJtODOKBflH
 QHZq88ZYAiBAxgBlqHqGX+Ffifvjw6cX5yqAZM+yM6ov1UgVTweCwpCvZ7IQZboEpr
 c8I/o8H7mwpkn6h0H0tncqVTsyQxPHUmOm476P85P2opVDV3SMdm6JcmYgANOdlmtR
 BfdI/sSkvgoFwlorHwHDZB2qP6ASR1oeCLMcfyIorz8Y325TcDT+lOWHF7XnWKW/Dz
 vP3HCUp5avAsw==
Message-ID: <sashiko-outbox-287130@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 19/19] drm/i915/dp: Add a connector debugfs knob to
 disable the DP symbol TG
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261224-vlk-64036-dp-symbol-tg-v8-19-c193173c6215@intel.com>
References: <20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com>
 <20261224-vlk-64036-dp-symbol-tg-v8-19-c193173c6215@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 09:22:18 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/i915/dp: NULL deref in intel_dp_stream_link_required() for
  MST tunnels
- [Medium] drm/i915/dp: unlocked i915_dp_disable_symbol_tg writes race
  atomic checks
- [Medium] drm/i915/dp: tunnel initial BW uses live disable_symbol_tg
  over crtc_state
- [Low] drm/i915/dp: i915_dp_disable_symbol_tg created without
  HAS_DP_SYMBOL_TG
--

commit c17605e3f562b1897ed78402c3934212a458573a
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/dp: Add a connector debugfs knob to disable the DP symbol TG

This commit adds a per-connector i915_dp_disable_symbol_tg debugfs file
for DP and eDP connectors and checks it in intel_dp_use_symbol_tg() to
allow falling back to the pixel based timing generator.

> diff --git a/drivers/gpu/drm/i915/display/intel_display_debugfs.c b/drive=
rs/gpu/drm/i915/display/intel_display_debugfs.c
> index 3289535650aa2..48c3b1ddae688 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_debugfs.c
> +++ b/drivers/gpu/drm/i915/display/intel_display_debugfs.c
> @@ -1354,6 +1354,9 @@ void intel_connector_debugfs_add(struct intel_conne=
ctor *connector)
>  	    connector_type =3D=3D DRM_MODE_CONNECTOR_eDP) {
>  		debugfs_create_file("i915_joiner_force_enable", 0644, root,
>  				    connector, &i915_joiner_fops);
> +
> +		debugfs_create_bool("i915_dp_disable_symbol_tg", 0644, root,
> +				    &connector->dp.disable_symbol_tg);
>  	}
> =20
>  	if (connector_type =3D=3D DRM_MODE_CONNECTOR_DSI ||

[Severity: Low]
Should i915_dp_disable_symbol_tg be gated on HAS_DP_SYMBOL_TG(display)?

Without that check, the writable debugfs file is created on all pre-Xe3p
platforms (DISPLAY_VER < 35) where intel_dp_use_symbol_tg() always returns
false.  Writes succeed with no effect, and userspace or IGT cannot use file
presence to detect symbol TG support, unlike sibling version-gated entries
such as i915_dsc_* in the same function.

[Severity: Medium]
Can concurrent writes to i915_dp_disable_symbol_tg race with an active
atomic modeset check?

debugfs_create_bool() uses debugfs_write_file_bool(), which performs a
plain unlocked store to connector->dp.disable_symbol_tg without holding
mode_config.connection_mutex.  Within a single atomic check,
intel_dp_use_symbol_tg() re-reads connector->dp.disable_symbol_tg across
coupled phases:

CPU0 (atomic check)               CPU1 (debugfs write)
intel_dp_mtp_tu_compute_config()
  intel_dp_mst_bw_params(... false)
    intel_dp_use_symbol_tg() -> true
                                  debugfs_write_file_bool()
                                    *val =3D true
  intel_dp_mst_bw_params(... true)
    intel_dp_use_symbol_tg() -> false
  drm_WARN_ON(..., remote_tu < dp_m_n.tu)  <-- warning

A flip between link config search and intel_dp_compute_symbol_tg() can
likewise trigger drm_WARN(), fail the modeset with -EINVAL, or program the
pixel TG with bypassed Link M/N ratio limits, and the plain concurrent
accesses also form a KCSAN data race.  Serializing writes with
mode_config.connection_mutex (as in force_link_bpp_write()) and using
WRITE_ONCE()/READ_ONCE() or snapshotting the flag per check would prevent
this.

[ ... ]

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index 0eaa10267ec3a..5094c2a0cc14b 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -1307,13 +1307,18 @@ bool intel_dp_has_dsc(const struct intel_connecto=
r *connector)
>  	return true;
>  }
> =20
> -/* The symbol based timing generator is used for 8b/10b MST and 128b/132=
b SST/MST */
> +/*
> + * The symbol based timing generator is used for 8b/10b MST and 128b/132b
> + * SST/MST, unless disabled by the i915_dp_disable_symbol_tg connector d=
ebugfs
> + * knob.
> + */
>  bool intel_dp_use_symbol_tg(const struct intel_connector *connector,
>  			    bool is_mst, bool is_uhbr)
>  {
>  	struct intel_display *display =3D to_intel_display(connector);
> =20
> -	return HAS_DP_SYMBOL_TG(display) && (is_mst || is_uhbr);
> +	return HAS_DP_SYMBOL_TG(display) && !connector->dp.disable_symbol_tg &&
> +		(is_mst || is_uhbr);
>  }

[Severity: Medium]
Can reading the live connector->dp.disable_symbol_tg here miscompute
initial DP tunnel bandwidth for already-active pipes?

During tunnel detection or suspend/resume,
allocate_initial_tunnel_bw_for_pipes() calls
intel_dp_config_required_rate(intel_dp->attached_connector, crtc_state) ->
intel_dp_stream_link_required() -> intel_dp_use_symbol_tg() instead of
checking crtc_state->dp_symbol_tg.enable.  If i915_dp_disable_symbol_tg is
toggled on an active connector before a modeset, initial tunnel bandwidth
is under- or over-allocated relative to the timing generator currently
running in hardware.

For MST streams, allocate_initial_tunnel_bw_for_pipes() also passes the
root intel_dp->attached_connector rather than the MST connector, so
per-MST-connector i915_dp_disable_symbol_tg settings are ignored.

[Severity: High]
Can intel_dp_stream_link_required() dereference a NULL intel_dp when
computing initial DP tunnel bandwidth for active MST pipes?

intel_dp_get_active_pipes() includes active MST pipes via
intel_dp_has_connector(), and allocate_initial_tunnel_bw_for_pipes() passes
the root connector intel_dp->attached_connector (where connector->mst.dp is
always NULL) to intel_dp_config_required_rate().  For an active MST pipe,
is_mst is true:

drivers/gpu/drm/i915/display/intel_dp.c:intel_dp_stream_link_required() {
    ...
	struct intel_dp *intel_dp =3D is_mst ? connector->mst.dp :
					     intel_attached_dp(connector);
    ...
	if (!intel_dp_use_symbol_tg(connector, is_mst, is_uhbr))
		return intel_dp_link_required(...);

	ret =3D intel_dp_symbol_tg_bw_params(intel_dp, ...);
    ...
}

On DISPLAY_VER >=3D 35 with the default disable_symbol_tg =3D=3D false,
intel_dp_use_symbol_tg() returns true and passes NULL into
intel_dp_symbol_tg_bw_params() -> intel_dp_symbol_tg_ssc_allowed(NULL),
causing a NULL pointer dereference crash during tunnel detection or
recreation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-vlk-64036-=
dp-symbol-tg-v8-0-c193173c6215@intel.com?part=3D19
