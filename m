Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C9C2606A31D
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 05:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L8T47WX0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C6AE210E60E;
	Sat, 12 Dec 2026 05:41:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E716310E5AC;
 Sat, 12 Dec 2026 05:41:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 94A3344015;
 Sat, 12 Dec 2026 05:41:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B86E1F01562;
 Sat, 12 Dec 2026 05:41:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797054108;
 bh=Mfl19T4um2PzVRCAnqL5aGKgy3PQ2hD+PL1qtnJjxjA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=L8T47WX0oF9g4/E6BErKnDc0KGU95WYsGRvWiwyq74JeCkBFQ+zNouNOSftu+EaeI
 2xXp9Ilq6zd75RvMRjxMGsI+dckBWzYS+jYaRjeygoRmWPc+daZ9Uq2xaLdbD4c6XL
 eOdbB+jNI8ipZx0Yvsa/ZSNXbo8Qp5yUenEqoNXKltdIWYjFfk2LNcMVlrJgiJzZEU
 IzektS3qNItBfsgQg3HEeKGkTmnLKEO1hpvgcyyEVqPhKMSJQbkh+EhtNhUnlpypWC
 u8IgamsJVd7eyVnDVGEJzhfpNNp57Mo6dz9R1/oarx5ieihXL2jef2YWsqMp25w6uY
 oHdaE/jOdw2ag==
Message-ID: <sashiko-outbox-265102@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 2/5] drm/i915/dp: Attach HDR_OUTPUT_METADATA on eDP
 with TCON HDR support
To: "Yitian Shao" <fighters390@qq.com>, intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <tencent_D8BA978941C4DF73FBDDB2F7B1A544126606@qq.com>
References: <20261212052039.217059-1-fighters390@qq.com>
 <tencent_D8BA978941C4DF73FBDDB2F7B1A544126606@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 05:41:48 +0000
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
- [Medium] drm/i915/dp: intel_dp_aux_is_hdr_backlight() misses
  backlight.present check
--

commit 9a223b00c43672a736a0167d407d5df9a250be32
Author: Yitian Shao <fighters390@qq.com>

drm/i915/dp: Attach HDR_OUTPUT_METADATA on eDP with TCON HDR support

This commit attaches the HDR_OUTPUT_METADATA property on pre-ICL eDP
panels that support ST2084 decoding through the Intel AUX HDR backlight
interface, and skips computing the gamut metadata infoframe SDP when the
encoder has no gamut metadata DIP.

> diff --git a/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c b/driv=
ers/gpu/drm/i915/display/intel_dp_aux_backlight.c
> index dc2f0f3088a94..1f78a7eedf6cd 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp_aux_backlight.c
> @@ -679,6 +679,11 @@ static const struct intel_panel_bl_funcs intel_dp_hd=
r_bl_funcs =3D {
>  	.get =3D intel_dp_aux_hdr_get_backlight,
>  };
> =20
> +bool intel_dp_aux_is_hdr_backlight(const struct intel_connector *connect=
or)
> +{
> +	return connector->panel.backlight.funcs =3D=3D &intel_dp_hdr_bl_funcs;
> +}

[Severity: Medium]
Should intel_dp_aux_is_hdr_backlight() also check
connector->panel.backlight.present?

intel_panel_init() sets panel->backlight.funcs before
intel_backlight_setup() runs.  If setup fails or returns early because VBT
reports no backlight, panel->backlight.present stays false while funcs
remains set, and intel_edp_backlight_setup() ignores the return value.

intel_dp_hdr_metadata_supported() will then attach HDR_OUTPUT_METADATA
even though intel_backlight_enable() and intel_backlight_update() return
early when !panel->backlight.present, so intel_dp_aux_hdr_enable_backlight()
never runs to program HDR metadata on the TCON.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_10E2BC032D2=
F921CD3B34C4022309F09EE09@qq.com?part=3D2
