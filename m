Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E14606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:11:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jLJYgJvI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8630D10FE08;
	Thu, 24 Dec 2026 09:11:25 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F3B2F10FE02;
 Thu, 24 Dec 2026 09:11:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AE7934445B;
 Thu, 24 Dec 2026 09:11:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 698F61F000D9;
 Thu, 24 Dec 2026 09:11:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798103478;
 bh=36awEGJKOXajResmYcq4QV2jipO3qIFZmmd3g6r6KKI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=jLJYgJvIEyvarXcpKKmP89ThHGjq1RTqdDbanHa3Jy2x2lkD70AXIlNKCxwv7ers7
 PEIkyzd95LuUQFm2qesClXxmXI4XVWylha7b9EXUFzk1gSwi/VMiN4I5AOyMYVJPg4
 DXhEDaWBtYcKkm0uqIi8p24X3IXuWpnp6C3u+0994Wqt7MSukDSluGR6NCM0ZWk0gA
 1Oy9QnWxcDuOQ9HFt1+gRlaFROCJbi2JuR4yLRArJ7KesBs46bOJ97t7GUgaf4BCDY
 kqDbgM+4lLddEPU1edS01Xwrn5Z2xUaL09VLdgui9eo4DezsxbBmFxURLNQ0Jv2bk7
 ZRr9Nw9FUMDJQ==
Message-ID: <sashiko-outbox-287107@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 03/19] drm/i915/display: Add the DP symbol timing
 generator crtc state
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261224-vlk-64036-dp-symbol-tg-v8-3-c193173c6215@intel.com>
References: <20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com>
 <20261224-vlk-64036-dp-symbol-tg-v8-3-c193173c6215@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 09:11:17 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/i915/display: asymmetric dp_symbol_tg gate in
  intel_pipe_config_compare()
- [Low] drm/i915/display: leaked PIPE_CONF_CHECK_LLX macro in
  intel_display.c
--

commit 3cee985f41c4317ab58f6dcb1321398cf5a85eff
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/display: Add the DP symbol timing generator crtc state

This commit adds the DP link layer symbol timing generator parameters to
struct intel_crtc_state, dumps them in intel_crtc_state_dump(), and
compares them in intel_pipe_config_compare().

> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/d=
rm/i915/display/intel_display.c
> index 91dd9d3c9f351..402b42ad35162 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.c
> +++ b/drivers/gpu/drm/i915/display/intel_display.c
> @@ -5306,6 +5306,16 @@ intel_pipe_config_compare(const struct intel_crtc_=
state *current_config,
>  	} \
>  } while (0)
> =20
> +#define PIPE_CONF_CHECK_LLX(name) do { \
> +	if (current_config->name !=3D pipe_config->name) { \
> +		pipe_config_mismatch(&p, fastset, crtc, __stringify(name), \
> +				     "(expected 0x%016llx, found 0x%016llx)", \
> +				     current_config->name, \
> +				     pipe_config->name); \
> +		ret =3D false; \
> +	} \
> +} while (0)
> +

[Severity: Low]
Should PIPE_CONF_CHECK_LLX also be undefined in the #undef block at the
end of intel_pipe_config_compare()?  The sibling PIPE_CONF_CHECK_LLI
macro is undefined there, so leaving PIPE_CONF_CHECK_LLX defined leaks
the function-local macro into the rest of intel_display.c.

[ ... ]

> @@ -5483,6 +5493,17 @@ intel_pipe_config_compare(const struct intel_crtc_=
state *current_config,
> =20
>  	PIPE_CONF_CHECK_I(min_hblank);
> =20
> +	PIPE_CONF_CHECK_BOOL(dp_symbol_tg.enable);
> +	if (pipe_config->dp_symbol_tg.enable) {
> +		PIPE_CONF_CHECK_I(dp_symbol_tg.hactive);
> +		PIPE_CONF_CHECK_I(dp_symbol_tg.htotal);
> +		PIPE_CONF_CHECK_I(dp_symbol_tg.chunk_size);
> +		PIPE_CONF_CHECK_LLX(dp_symbol_tg.data_m[0]);
> +		PIPE_CONF_CHECK_LLX(dp_symbol_tg.data_m[1]);
> +		PIPE_CONF_CHECK_LLX(dp_symbol_tg.data_n[0]);
> +		PIPE_CONF_CHECK_LLX(dp_symbol_tg.data_n[1]);
> +	}

[Severity: Low]
Should this condition check both current_config->dp_symbol_tg.enable and
pipe_config->dp_symbol_tg.enable?

When intel_crtc_check_fastset() transitions from a non-symbol-TG mode to
a symbol-TG mode, gating only on pipe_config runs all seven subfield
checks against zeroed current_config fields and logs redundant mismatch
messages, whereas the reverse transition only logs the enable mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-vlk-64036-=
dp-symbol-tg-v8-0-c193173c6215@intel.com?part=3D3
