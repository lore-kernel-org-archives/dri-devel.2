Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64797606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:17:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hCFF1nKK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C2ACB10FE1D;
	Thu, 24 Dec 2026 09:16:56 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8723010FE1D;
 Thu, 24 Dec 2026 09:16:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 94F6160618;
 Thu, 24 Dec 2026 09:16:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23F561F000D9;
 Thu, 24 Dec 2026 09:16:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798103809;
 bh=4mIazRyKtg+h7aCjKUE+x3V3E97fffmKXv5hKnBSK0o=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=hCFF1nKKYJva2LWwT8+BCtTRhcTuVkq83LO/Vg+tE0l5zmkYNDfx40hs3cJN08QsQ
 0AkgIQv2q+fGTLeGFvdqA1b5L9Z4ot8e05IDMfElioF8nmXEndIIryr7ZZcqQqJ/1N
 RRmc4wxiqykvqcNmZrUwLJNok6DfGZ4nRDtKv2OV4iJtSvbUAbqfDA1EcRJeTcHByu
 q/LTnv9mAinT1AuQ/hq8Lj7Hmoh8nYZGcH9Ltj1Rcy0eQ7OCGJc+c4MggG6s8m4ge+
 67szq3Wy+XxQ3EEb1IKVoMut5Z1fY27fjQ5lhecsbgy8SZsb0XHiLrxD5JtcAdaj8E
 +l+uEFrfPLXTg==
Message-ID: <sashiko-outbox-287116@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 07/19] drm/i915/dp: Account for the symbol TG in the
 SST BW calculations
To: "Arun R Murthy" <arun.r.murthy@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261224-vlk-64036-dp-symbol-tg-v8-7-c193173c6215@intel.com>
References: <20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com>
 <20261224-vlk-64036-dp-symbol-tg-v8-7-c193173c6215@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 09:16:48 +0000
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
- [Low] drm/i915/dp: unused struct drm_display_mode declaration in
  intel_dp.h
--

commit 7ace078c5e05e3e3547935d12f15729571e11ff3
Author: Arun R Murthy <arun.r.murthy@intel.com>

drm/i915/dp: Account for the symbol TG in the SST BW calculations

This commit adds link-layer symbol cycle and effective bpp calculations
for the DP symbol based timing generator and wires them into the SST
bandwidth checks, while keeping intel_dp_use_symbol_tg() returning false.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp.h b/drivers/gpu/drm/i9=
15/display/intel_dp.h
> index c0e5310a99160..d3b3689b56147 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.h
> +++ b/drivers/gpu/drm/i915/display/intel_dp.h
> @@ -16,6 +16,7 @@ enum port;
>  struct drm_connector_state;
>  struct drm_dp_desc;
>  struct drm_dp_vsc_sdp;
> +struct drm_display_mode;
>  struct drm_encoder;
>  struct drm_modeset_acquire_ctx;
>  struct intel_atomic_state;

[Severity: Low]
Is this forward declaration of struct drm_display_mode needed?  Nothing in
intel_dp.h references struct drm_display_mode in this patch or in the rest
of the series.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-vlk-64036-=
dp-symbol-tg-v8-0-c193173c6215@intel.com?part=3D7
