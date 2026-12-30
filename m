Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDFC4606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 20:01:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aWhlby/N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 437B210EE75;
	Wed, 30 Dec 2026 20:01:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1D9EF10EE75
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 20:01:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CE37143B1F;
 Wed, 30 Dec 2026 20:01:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 025901F000DB;
 Wed, 30 Dec 2026 20:00:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798660860;
 bh=bDoRXtOJ+hGSgCFLtILHtl+1Wn9s4FLmTadfuD54438=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=aWhlby/NKckfxu8L/Rol90b0Ibyjj8jhzOToYbJIoQz9Vqvjvvl9cpdeOrjILC441
 2ZRzCwfEHMgmdG0HHxunvUnsIlRIaA8tbciyukOA02kGIbgOVtW++RDU0xFSEWwK1I
 ICH1f6164W2PoXcWn8vovoBx1e0AhFiGybew87cyLW7R5w0JcLkgTkkC63ufNpzjTl
 lpUaye1Kl31QkIKsruJof6MfDdExG0bY1ff9Rav553pqqo78hOWmdDByBjWfW65cFm
 XYupwwUfqareeTYYVQ0Tpp+tFdUZ+JjCdrcm/Xbr7alhbRqnjhb97kHwqGF+nBX6D8
 Ms/crfsuOt4+w==
Message-ID: <sashiko-outbox-293263@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] arm64: dts: qcom: msm8996-oneplus: Add the display
 panel
To: "Vladlen Grachev" <webholt@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230-op3t-panel-v1-3-86800fa5ea80@gmail.com>
References: <20261230-op3t-panel-v1-0-86800fa5ea80@gmail.com>
 <20261230-op3t-panel-v1-3-86800fa5ea80@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 20:00:57 +0000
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: msm8996-oneplus: wrong vcca and missing
  vddio on mdss_dsi0
--

commit 6794f3f57d69c0332621961edb751adc3006d497
Author: Vladlen Grachev <webholt@gmail.com>

arm64: dts: qcom: msm8996-oneplus: Add the display panel

This commit adds the DSI display panel node to the OnePlus 3/3T common
devicetree, enables mdss_dsi0 and mdss_dsi0_phy, and sets the Samsung
panel compatible strings in the OnePlus 3 and OnePlus 3T board files.

Link: https://gitlab.com/msm8996-mainline/linux/-/commit/3f7e1778d22dfd098a=
85bea3df258289a0ee28b6

> diff --git a/arch/arm64/boot/dts/qcom/msm8996-oneplus-common.dtsi b/arch/=
arm64/boot/dts/qcom/msm8996-oneplus-common.dtsi
> index 546ca9fcd9aff..bc71e523f979b 100644
> --- a/arch/arm64/boot/dts/qcom/msm8996-oneplus-common.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8996-oneplus-common.dtsi
> @@ -189,14 +189,37 @@ &mdss {
>  &mdss_dsi0 {
>  	vdda-supply =3D <&vreg_l2a_1p25>;
>  	vcca-supply =3D <&vreg_l22a_3p0>;
> +	status =3D "okay";

[Severity: Medium]
Should vcca-supply on mdss_dsi0 point to vreg_l28a_0p925 instead of
vreg_l22a_3p0, and is vddio-supply missing here?

The MSM8996 DSI host driver expects a 0.925 V vcca rail and a 1.8 V vddio
rail:

drivers/gpu/drm/msm/dsi/dsi_cfg.c:msm8996_dsi_regulators[] {
	{ .supply =3D "vdda", .init_load_uA =3D 18160 },	/* 1.25 V */
	{ .supply =3D "vcca", .init_load_uA =3D 17000 },	/* 0.925 V */
	{ .supply =3D "vddio", .init_load_uA =3D 100000 },	/* 1.8 V */
}

Now that mdss_dsi0 is enabled, msm_dsi_host_init() and
msm_dsi_host_power_on() will enable and hold the unrelated 3.0V-3.3V
touchscreen rail vreg_l22a_3p0 instead of voting on vreg_l28a_0p925, which
mdss_dsi0_phy already uses as its vcca-supply.

Because vddio-supply is omitted, devm_regulator_bulk_get_const() also falls
back to a dummy regulator instead of enabling and casting the 100 mA load
vote on the 1.8 V rail, which can leave the DSI I/O rail unpowered if no
other consumer holds it on.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-op3t-panel=
-v1-0-86800fa5ea80@gmail.com?part=3D3
