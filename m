Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9FB3606A6A1
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nvG1bXit
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2FCFB10FE2E;
	Thu, 24 Dec 2026 09:19:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7B2A910FE2E;
 Thu, 24 Dec 2026 09:19:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9526660D2E;
 Thu, 24 Dec 2026 09:19:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 226D71F000D9;
 Thu, 24 Dec 2026 09:19:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798103992;
 bh=ii0vG0OZoEv9HEG6ksIn6K4MPTbVvxkO4Cob9/wqpw8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=nvG1bXit7FBhr1YycOsznUPlbKDFH65GLn4hf+SxRFMCcRS6PsNbIhwuYKsGZ3w90
 SYi2jFBFYYgQgy9K1fA/Czh/QFnw3fI2RAXIli4kNF3qTza73XEH3oxQcN93HLz2mh
 6YgqmnXzgZmQnuLCFQGuG0J6fyXT4uIC2EkUNl3mwuH0+RBJijCwiYjHVtSMgSKCKZ
 nqtiVu5m86vOI1LsRgITc0ZXg3cl7tjt+QVu6tJax9uHPBVWUVS7W4/qibfA4hO2T+
 43rXPpkfGx9g1jQs22lnG1BJyGaSi2XgcWsOwXN+0a4dV9T6j5UJgJd/qbD0rG2gQY
 Muq9nIgW6dGLQ==
Message-ID: <sashiko-outbox-287125@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 10/19] drm/i915/dp: Compute the DP symbol based
 timing generator parameters
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261224-vlk-64036-dp-symbol-tg-v8-10-c193173c6215@intel.com>
References: <20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com>
 <20261224-vlk-64036-dp-symbol-tg-v8-10-c193173c6215@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 09:19:51 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/i915/dp: unenforced MSO 8b/10b assumption in
  intel_dp_compute_symbol_tg()
--

commit b813a5b8b7d672d331e2d55aef0288b16dbfe49d
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/dp: Compute the DP symbol based timing generator parameters

This commit adds intel_dp_compute_symbol_tg() to compute the DP link layer
symbol timing generator parameters (HACT, HTOTAL, CHUNK_SIZE, and 128-bit
Data M/N for both SSC disabled and enabled) and wires it into the SST and
MST compute_config paths.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i9=
15/display/intel_dp.c
> index a06b98c917796..76d35f8a73ff2 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c

[ ... ]

> +/* Compute the DP link layer (LL) symbol based timing generator paramete=
rs */
> +int intel_dp_compute_symbol_tg(struct intel_dp *intel_dp,
> +			       struct intel_crtc_state *crtc_state,
> +			       const struct drm_connector_state *conn_state)
> +{

[ ... ]

> +	/* The symbol based timing generator is used for 8b/10b MST and 128b/13=
2b SST/MST */
> +	if (!intel_dp_use_symbol_tg(connector,
> +				    intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP_MST),
> +				    is_uhbr))
> +		return 0;
> +
> +	/* MSO is only used with 8b/10b SST, where the symbol TG isn't used */
> +	if (drm_WARN_ON(display->drm, crtc_state->splitter.enable))
> +		return -EINVAL;

[Severity: Medium]
As reported by Borah, Chaitanya Kumar on v4 [1], can an eDP MSO panel still
select a UHBR link rate and hit this drm_WARN_ON()?

On Xe3p, mtl_max_source_rate() allows UHBR rates on eDP encoders, and
neither intel_edp_mso_init() nor intel_dp_compute_config_limits() caps link
rates to 8b/10b when intel_dp->mso_link_count is non-zero.

In intel_dp_compute_config(), intel_dp_compute_formats() picks port_clock
before splitter.enable is set, so once intel_dp_use_symbol_tg() is enabled,
an MSO panel advertising a UHBR rate triggers this warning and fails modeset
with -EINVAL, leaving the panel blank.

Capping MSO panels to 8b/10b link rates before link selection would enforce
this assumption.

[1] https://lore.kernel.org/r/c39e99be-d923-4648-9fcc-b7d64421a250@intel.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-vlk-64036-=
dp-symbol-tg-v8-0-c193173c6215@intel.com?part=3D10
