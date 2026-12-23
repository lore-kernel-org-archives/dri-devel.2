Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C47606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 04:28:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HaDv3fRD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DAC9910E03F;
	Wed, 23 Dec 2026 04:27:56 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 58C6210E03F;
 Wed, 23 Dec 2026 04:27:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B285042342;
 Wed, 23 Dec 2026 04:27:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 709681F000D9;
 Wed, 23 Dec 2026 04:27:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798000070;
 bh=DZ3zjWuu3K1aZE6HWimae6Dz6Marrkiy1D/gBfbvT3Y=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=HaDv3fRD57nGnIpG53S4A6zs3BcNgMlmdZC/rshtxsPsFCl2EL+imitlfZK0cq8+u
 AKPAawjKe0KLtoQu+0VvzwcQfI/TvPEfTM10GmK4H7gWEI7IppolhPDX5ruo4wfI7q
 zLX7dBeMPwd8iKqf5cX5W5WZn5SfocBQI52LxMRRLvFkugDfb8A2iNJtGHOhz5VicP
 vGhnTUm9GU1A1GsPS2NN06IbC4TcbGEqZir9pR7Y8duxaUw0Cvj3nXQk9iegoBSCv4
 +vX1FcRxFADo0cIObUA7s4Lx3LMtj3P1be3nKHud4gj386TbVDP8mdVBPcTnV329pk
 zZnkthZbjwKuA==
Message-ID: <sashiko-outbox-285487@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] drm/i915/dp: Apply the VBT data rate override to
 all DP ports
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261223-uhbr13-v2-1-b75b5c02e0bf@intel.com>
References: <20261223-uhbr13-v2-0-b75b5c02e0bf@intel.com>
 <20261223-uhbr13-v2-1-b75b5c02e0bf@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 04:27:50 +0000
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
- [Medium] drm/i915/dp: filtering sink_rates instead of source_rates
  bypasses fastset
- [Medium] drm/i915/dp: intel_dp_set_data_override_rates() can empty
  sink_rates
--

commit 41738b6a7f42621650d8180d4d16eb039ad69970
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/dp: Apply the VBT data rate override to all DP ports

This commit renames the VBT eDP rate override helpers for general DP use and
applies the per-port VBT data rate override mask to sink rates on non-eDP DP
ports in intel_dp_update_sink_caps().

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index bc7d86d83cc91..d7a7435866a82 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -294,6 +294,23 @@ static void intel_dp_set_dpcd_sink_rates(struct inte=
l_dp *intel_dp)
>  	intel_dp->num_sink_rates =3D i;
>  }
> =20
> +static void
> +intel_dp_set_data_override_rates(struct intel_dp *intel_dp)
> +{
> +	struct intel_encoder *encoder =3D &dp_to_dig_port(intel_dp)->base;
> +	int *sink_rates =3D intel_dp->sink_rates;
> +	int i, count =3D 0;
> +
> +	for (i =3D 0; i < intel_dp->num_sink_rates; i++) {
> +		if (intel_bios_encoder_reject_dp_rate(encoder->devdata,
> +						      intel_dp->sink_rates[i]))
> +			continue;
> +
> +		sink_rates[count++] =3D intel_dp->sink_rates[i];
> +	}
> +	intel_dp->num_sink_rates =3D count;
> +}
> +
>  static void intel_dp_set_sink_rates(struct intel_dp *intel_dp)
>  {
>  	struct intel_display *display =3D to_intel_display(intel_dp);

[Severity: Medium]
Can intel_dp_set_data_override_rates() leave intel_dp->num_sink_rates at
zero?

intel_bios_encoder_reject_dp_rate() only ignores the override mask when all
12 bits of BDB_263_VBT_EDP_RATES_MASK are set, including eDP-only
intermediate rates.  If an external DP port with a partial VBT mask is
connected to a sink whose supported rates are all masked, count becomes 0.

intel_dp_update_sink_caps() then calls intel_dp_set_common_link_params() ->
intel_dp_get_common_rates(), hitting both drm_WARN_ON() checks and falling
back to 162000 kHz even when VBT masked it.

[ ... ]

> @@ -5153,6 +5153,7 @@ void intel_dp_update_sink_caps(struct intel_dp *int=
el_dp)
>  	struct intel_display *display =3D to_intel_display(intel_dp);
> =20
>  	intel_dp_set_sink_rates(intel_dp);
> +	intel_dp_set_data_override_rates(intel_dp);
>  	intel_dp_set_max_sink_lane_count(intel_dp);
>  	/*
>  	 * Handle unexpected sink cap changes, or a race between setting

[Severity: Medium]
Should the VBT data rate override filter intel_dp->source_rates in
intel_dp_set_source_rates() instead of intel_dp->sink_rates here?

The override describes a per-port board or retimer limit.  Leaving masked
rates in source_rates lets a BIOS-configured masked rate pass
intel_dp_initial_fastset_check(), which checks crtc_state->port_clock only
against source_rates, keeping the disallowed rate active across fastboot.

For the same reason, debugfs i915_dp_force_link_rate advertises and accepts
masked rates, and intel_dp_init_connector() computes initial common link
params without the override.  Filtering in intel_dp_set_source_rates()
alongside vbt_max_link_rate() would handle all of these consistently.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-uhbr13-v2-=
0-b75b5c02e0bf@intel.com?part=3D1
