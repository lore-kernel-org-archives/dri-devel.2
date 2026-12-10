Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F31D606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hhW9n5BH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B8A0210E80A;
	Thu, 10 Dec 2026 08:25:48 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5B2EE10E1B3;
 Thu, 10 Dec 2026 08:25:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F29D14531B;
 Thu, 10 Dec 2026 08:25:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0FA51F00A06;
 Thu, 10 Dec 2026 08:25:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796891141;
 bh=pcbhw1Ot4Ev2r/qk0YROaxebjxx2rxv9DA8hTeGLpKA=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=hhW9n5BHS/VkBzbT1DySblwei5S0rf4TRHEKS6dtdOL34ibOc/Hn1K9jPToyE5X8D
 FEMPT159IVjfes1Fn8CNa7xnJyBBNIgBRyZLQCJkNrwYP6Exy092UL2UxtPr2moIun
 3gUt6+eNoH+7GJ3xHYe/imitBnK0ILUcIJ928ibnNr3HZL9rxLsYwgjC//W0MRNmCV
 Y4msew+0SCtvAf232G/X8WYqHg6Ynrg83HAfSK4gHxulUx8/tC8v061bCGPyD9gxFM
 Zsobymp5XD2tk0jj735xrWU9KknD5fCtKMgNuTPmSSyyoGZPY28+/eUbFjN+q84Qlz
 MNXiMCc/i2Q0w==
Message-ID: <sashiko-outbox-260523@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 03/13] drm/i915/display: Add the DP symbol timing
 generator crtc state
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261210-vlk-64036-dp-symbol-tg-v7-3-3565f5ad9bf3@intel.com>
References: <20261210-vlk-64036-dp-symbol-tg-v7-0-3565f5ad9bf3@intel.com>
 <20261210-vlk-64036-dp-symbol-tg-v7-3-3565f5ad9bf3@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 08:25:41 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/i915/display: signed %lli formatting for u64 dp_symbol_tg
  data_m/data_n
--

commit f79a4d0a15a42722a6669a1a446e749337525fe0
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/display: Add the DP symbol timing generator crtc state

This commit adds the DP link layer symbol based timing generator parameters
to struct intel_crtc_state, dumps them in intel_crtc_state_dump(), and
checks them in intel_pipe_config_compare().

> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/d=
rm/i915/display/intel_display.c
> index 19caae633d29f..5a58222e7b4f4 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.c
> +++ b/drivers/gpu/drm/i915/display/intel_display.c
> @@ -5483,6 +5483,17 @@ intel_pipe_config_compare(const struct intel_crtc_=
state *current_config,
> =20
>  	PIPE_CONF_CHECK_I(min_hblank);
> =20
> +	PIPE_CONF_CHECK_BOOL(dp_symbol_tg.enable);
> +	if (pipe_config->dp_symbol_tg.enable) {
> +		PIPE_CONF_CHECK_I(dp_symbol_tg.hactive);
> +		PIPE_CONF_CHECK_I(dp_symbol_tg.htotal);
> +		PIPE_CONF_CHECK_I(dp_symbol_tg.chunk_size);
> +		PIPE_CONF_CHECK_LLI(dp_symbol_tg.data_m[0]);
> +		PIPE_CONF_CHECK_LLI(dp_symbol_tg.data_m[1]);
> +		PIPE_CONF_CHECK_LLI(dp_symbol_tg.data_n[0]);
> +		PIPE_CONF_CHECK_LLI(dp_symbol_tg.data_n[1]);
> +	}

[Severity: Low]
Should these u64 data_m and data_n limbs be checked with an unsigned hex
macro instead of PIPE_CONF_CHECK_LLI()?

PIPE_CONF_CHECK_LLI() formats mismatches with signed %lli, while data_m[2]
and data_n[2] hold unsigned 128-bit values as {low, high} 64-bit limbs.
When bit 63 is set on a mismatching limb, mismatch logs print negative
decimal numbers instead of matching intel_crtc_state_dump()'s hex format.

Using an unsigned hex macro such as PIPE_CONF_CHECK_LLX() or a dedicated
128-bit M/N checker would keep the mismatch output consistent with the
state dump.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-vlk-64036-=
dp-symbol-tg-v7-0-3565f5ad9bf3@intel.com?part=3D3
