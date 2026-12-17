Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29E37606A321
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 04:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TpJopSaB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 33F7810F709;
	Thu, 17 Dec 2026 04:56:30 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3AB6310E066;
 Thu, 17 Dec 2026 04:56:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E0C194118F;
 Thu, 17 Dec 2026 04:56:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1C7A1F00936;
 Thu, 17 Dec 2026 04:56:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797483383;
 bh=AE5AhG6qfer5HUZ42oyfhBk9j2wEOq1TgQBvIyK8ODQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=TpJopSaBaZ6zwmceM3z7zKNDUFoTMTEnyH57luwHWWAAAzWEPM2NfRgCB1Ab0IPAY
 cwAJCQLDUr6EMtVr/tFhS1uZeI72EDUglkXH6trF5p1JgaPkm/8BgU7GmjTtvLzAS9
 q3mlHZpYe56Qklefk0MiDDyK+eTzYVGDlKwWzgnRE7Q5JoEUQb+dE3VcC1Ocsw/f4P
 2aAcjv2DYYQb7arDANhDnAa3wXq9ihGH/Bu3Nl7JufJvbaZcyRlcZ37KQ7yYv4liJ4
 oq2Dr1VoP6+GQgE1dh3yUG9zGD1ARDxeg1fyGUk1HMDVAXY9dchmVSEkO6y1KaiVCD
 U4GU2nr2B2img==
Message-ID: <sashiko-outbox-274481@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/i915/dp: Apply the VBT data rate override to
 all DP ports
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261217-uhbr13-v1-1-d8998fc6717d@intel.com>
References: <20261217-uhbr13-v1-0-d8998fc6717d@intel.com>
 <20261217-uhbr13-v1-1-d8998fc6717d@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 04:56:19 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/i915/dp: VBT rate override can empty sink_rates and
  trigger warnings
- [Medium] drm/i915/dp: filtering sink_rates instead of source_rates
  bypasses fastset
--

commit 83f03d57a38fc167023f35e10763a97d1c8e1c44
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/dp: Apply the VBT data rate override to all DP ports

This commit renames the VBT data rate override helpers to be DP-generic
and applies the override mask to non-eDP DP sink rates in
intel_dp_update_sink_caps().

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index 0c7c57d9f3abf..6e3a20c723ffa 100644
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

[Severity: Medium]
Can intel_dp_set_data_override_rates() leave intel_dp->num_sink_rates at
zero on an external DP port?

Unlike a fixed eDP panel, an external DP sink plugged in at runtime may
only support rates that VBT masks, such as a DP 1.1 monitor limited to
1.62 and 2.7 Gbps.  A VBT that masks all standard DP rates while leaving
eDP-only bits clear also bypasses the BDB_263_VBT_EDP_RATES_MASK guard.

When count is zero, intel_dp_set_common_link_params() ->
intel_dp_get_common_rates() triggers both drm_WARN_ON() checks on every
probe and silently falls back to 162000 kHz even if VBT masked it.

[ ... ]

> @@ -5132,6 +5132,7 @@ void intel_dp_update_sink_caps(struct intel_dp *int=
el_dp)
>  	struct intel_display *display =3D to_intel_display(intel_dp);
> =20
>  	intel_dp_set_sink_rates(intel_dp);
> +	intel_dp_set_data_override_rates(intel_dp);
>  	intel_dp_set_max_sink_lane_count(intel_dp);

[Severity: Medium]
Should the VBT data rate override filter intel_dp->source_rates in
intel_dp_set_source_rates() instead of mutating intel_dp->sink_rates
here?

Because masked rates remain in intel_dp->source_rates,
intel_initial_commit() -> intel_dp_initial_fastset_check() will accept a
BIOS-programmed VBT-masked link rate (such as UHBR13.5 on a port whose
retimer cannot handle it) instead of forcing a full modeset.

Leaving masked rates in source_rates also causes i915_dp_force_link_rate
to advertise and accept them, and leaves unconnected DP connectors
initialized in intel_dp_init_connector() without the override until DPCD
is read.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-uhbr13-v1-=
0-d8998fc6717d@intel.com?part=3D1
