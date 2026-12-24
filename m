Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F0BB606A320
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:24:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jj2yy9Jj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB06210FE45;
	Thu, 24 Dec 2026 09:24:43 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 08DF110E18B;
 Thu, 24 Dec 2026 09:24:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DCF1F6129E;
 Thu, 24 Dec 2026 09:24:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B9801F000D9;
 Thu, 24 Dec 2026 09:24:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798104275;
 bh=sc5FQ1e6CrAWf/+ujlmFVOI5RZiA1SP5CyqxsXUdw/0=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=Jj2yy9JjkrcXEOdAIc5bewYeE1WTKJqXeNmh39Gu/D9a8A13tMDcLLtSetgy8Bqm/
 xmwS7bdRG7Xr7avmeCuHZA4lRT9zpLWU9rYJv+d9GboOoMxu2fhyJOiniaz2yqeFlo
 KC7WT0RIiGZm215zfnsgWyfqgPaKfExDywfhZ0WNPbKQR/KjdD75o9Ws0h9T3wgQ1j
 EwvTrJwCpqByTcFTSkIWk4yfDiMFRnb+NyncqOBZMQXUoELEyOGQrkgS9/P5ogQD5N
 nCfr8qLLJexfmjE/INE4OSKHc0BFgG+BY1qgaDnd+9HUvgJAoszM12c45io01p/vMf
 d23rUP5wnbBhQ==
Message-ID: <sashiko-outbox-287133@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 15/19] drm/i915/display: Program the DP symbol based
 timing generator
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261224-vlk-64036-dp-symbol-tg-v8-15-c193173c6215@intel.com>
References: <20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com>
 <20261224-vlk-64036-dp-symbol-tg-v8-15-c193173c6215@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 09:24:35 +0000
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
- [Low] drm/i915/display: intel_disable_transcoder() skips
  TRANS_LLSYM_CHUNK_SIZE
--

commit 7cd59d358525ce15aad68155b9ff774af75b49a3
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/display: Program the DP symbol based timing generator

This commit programs and reads out the DP link layer symbol based timing
generator registers (128-bit Data M/N, HACT, HTOTAL, CHUNK_SIZE, and
TRANSCONF enable), and disables the timing generator when disabling the
transcoder.

> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/d=
rm/i915/display/intel_display.c
> index e71182f79cadd..ace0f0d84f6ea 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.c
> +++ b/drivers/gpu/drm/i915/display/intel_display.c
> @@ -588,6 +588,14 @@ void intel_disable_transcoder(const struct intel_crt=
c_state *old_crtc_state)
> =20
>  	if ((val & TRANSCONF_ENABLE) =3D=3D 0)
>  		intel_wait_for_pipe_off(old_crtc_state);
> +
> +	/* Disable the DP symbol based timing generator */
> +	if (old_crtc_state->dp_symbol_tg.enable) {
> +		intel_de_rmw(display, TRANSCONF(display, cpu_transcoder),
> +			     TRANSCONF_DP_SYMBOL_TG_ENABLE, 0);
> +		intel_de_write(display, TRANS_LLSYM_HACT(display, cpu_transcoder), 0);
> +		intel_de_write(display, TRANS_LLSYM_HTOTAL(display, cpu_transcoder), 0=
);
> +	}
>  }

[Severity: Low]
Should intel_disable_transcoder() also clear TRANS_LLSYM_CHUNK_SIZE?

intel_set_transcoder_timings() programs TRANS_LLSYM_HACT,
TRANS_LLSYM_HTOTAL, and TRANS_LLSYM_CHUNK_SIZE together when
dp_symbol_tg.enable is set, and skips all three otherwise.  Leaving
TRANS_LLSYM_CHUNK_SIZE uncleared on disable leaves a stale non-zero value
after a DSC stream if the transcoder is later reused without the DP symbol
timing generator.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-vlk-64036-=
dp-symbol-tg-v8-0-c193173c6215@intel.com?part=3D15
