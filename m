Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B4A606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ECN00n8B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8973910FE32;
	Thu, 24 Dec 2026 09:19:26 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 044DA10FE34;
 Thu, 24 Dec 2026 09:19:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B293F412B8;
 Thu, 24 Dec 2026 09:19:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 723CD1F000DA;
 Thu, 24 Dec 2026 09:19:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798103960;
 bh=ntDEalAB5W5qdE2ATT7fmBhPksqWyEB/5rKSQ6OAzYI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ECN00n8BYvNJGIq5ajfhkyhZk37HFT+VRjlPG7Ti3wpwk/AwYs84eYgfv+JB8EzCw
 ZOPg6N5K3rP+4BN+ZrRWZK7ARJwLggXX4w+JHG61NMbnZK3REHE10Tud6AB9aLyvz+
 qULKQhhkHeC0yVSiok1MSwYlwn9+fdCKrw/EnlSTwn94BzaQ6JKpNWcL0iFQKp0FXw
 Tkf8GnKovGwdcDK2l279myPb7h3q5wZPqvwOZknq8SQXx7AlTRmDvGEsUB2SgjWqus
 h3AloIvFvaQ1vG/AtKK8ysNrkvF6NusAxBcu7dvPUIoBlIqrJGz900qyE4EDkWDs9f
 OONrgVCcfMAww==
Message-ID: <sashiko-outbox-287124@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 17/19] drm/i915/dp: Don't limit the Link M/N ratio
 with the symbol TG
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261224-vlk-64036-dp-symbol-tg-v8-17-c193173c6215@intel.com>
References: <20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com>
 <20261224-vlk-64036-dp-symbol-tg-v8-17-c193173c6215@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 09:19:20 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/i915/dp: broken NULL crtc_state MST handling in
  intel_dp_can_support_m_n()
- [Low] drm/i915/dp: uncomputed port_clock and is_mst=3Dfalse in M/N limit
  debug log
--

commit 86bc768dec644d8a32afe77ee75ae1f3314ee283
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/dp: Don't limit the Link M/N ratio with the symbol TG

This commit updates the DP Link M/N ratio limit helpers to take the
connector and link rate so they can return INT_MAX when the symbol based
timing generator is used, and skips the M/N check in MST mode validation
when the symbol timing generator is active.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index 10e145d89cc13..7afd3303b9922 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c

[ ... ]

> @@ -1346,11 +1352,14 @@ intel_dp_can_bypass_m_n_limit(struct intel_displa=
y *display, int link_rate,
>  		intel_display_can_bypass_m_n_limit(display, m_n_ratio, cpu_transcoder);
>  }
> =20
> -bool intel_dp_can_support_m_n(struct intel_display *display,
> +bool intel_dp_can_support_m_n(const struct intel_connector *connector,
>  			      const struct intel_crtc_state *crtc_state,
>  			      int pixel_clock, int link_rate)
>  {
> -	int max_m_n_ratio =3D intel_dp_get_max_m_n_ratio(display);
> +	struct intel_display *display =3D to_intel_display(connector);
> +	bool is_mst =3D crtc_state &&
> +		      intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP_MST);
> +	int max_m_n_ratio =3D intel_dp_get_max_m_n_ratio(connector, is_mst, lin=
k_rate);
>  	enum transcoder cpu_transcoder =3D TRANSCODER_A;
>  	u32 link_m, link_n;
>  	int m_n_ratio;

[Severity: Low]
Should intel_dp_can_support_m_n() handle MST connectors when crtc_state is
NULL?

Deriving is_mst solely from crtc_state treats MST connectors as SST whenever
crtc_state is NULL, forcing mst_connector_mode_valid_ctx() to duplicate the
intel_dp_use_symbol_tg() check externally and then call
intel_dp_use_symbol_tg() a second time with is_mst=3Dfalse when that check
fails.  Passing an explicit is_mst parameter (matching
intel_dp_use_symbol_tg()) or checking connector->mst.dp when crtc_state is
NULL would keep the symbol TG exemption in one place and drop the duplicate
guard in mst_connector_mode_valid_ctx().

[ ... ]

> @@ -2909,7 +2922,8 @@ intel_dp_compute_m_n_ratio_limits(struct intel_dp *=
intel_dp,
>  		drm_dbg_kms(display->drm,
>  			    "[CONNECTOR:%d:%s] No link config with a Link M/N ratio <=3D %d\n=
",
>  			    connector->base.base.id, connector->base.name,
> -			    intel_dp_get_max_m_n_ratio(display));
> +			    intel_dp_get_max_m_n_ratio(connector, false,
> +						       crtc_state->port_clock));
> =20
>  		return false;
>  	}

[Severity: Low]
Can crtc_state->port_clock be zero or stale here?

intel_dp_compute_m_n_ratio_limits() is called from
intel_dp_compute_config_limits() for both SST and MST before link rate
selection sets crtc_state->port_clock.  intel_modeset_pipe_config() zeroes
port_clock initially, and retry paths such as the DSC fallback in
intel_dp_compute_link_for_joined_pipes() can leave a stale rate from a
previous failed attempt.

Hardcoding is_mst=3Dfalse and passing that port_clock to
intel_dp_get_max_m_n_ratio() does not match the candidate configs checked
in the loop, and once intel_dp_use_symbol_tg() is enabled a stale UHBR rate
in port_clock causes this message to log INT_MAX (2147483647).  Logging the
pixel-based TG max M/N ratio directly would avoid depending on
crtc_state->port_clock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-vlk-64036-=
dp-symbol-tg-v8-0-c193173c6215@intel.com?part=3D17
