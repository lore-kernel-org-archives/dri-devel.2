Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1119606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:06:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aR1s+J8T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D89D10FE4B;
	Tue, 15 Dec 2026 12:06:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A362310FE46
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 12:06:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4A2B241269;
 Tue, 15 Dec 2026 12:06:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0CB31F00936;
 Tue, 15 Dec 2026 12:06:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797336375;
 bh=wtcBLBeMLN6FJagJt88v/fLEhnLEGDabNfEffjNfviI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=aR1s+J8T7yrjIHYYXQI4iCE+x27lwRQEekoak1QEYwUTFJgxb4DCwY1NzRd35UoqJ
 29k8z1AGMmwBGba+40ur+02u8J8vHcEuKosDMoiYeVuVOtwFg8r7gEpJnXXGEsiz4a
 X1xQ8BJxSVcCVMrRNObL/OPpd4X8KDTnoUys++hOrTFBnVIctfxkKqVmKftogW4n81
 PxxaSLUtd70CFqpf27hnFDyRIrDeYRiwP6k1ACL0tVjBMSkRlVEcXJpkuadYPrGXYO
 vkOeV3arWHqcwidHpLpPP7Hm6R4juyOlgPjLw2pZCwmc6Orgpn+EhHeBhk0ak/cE1c
 3hHIRELbtH+mg==
Message-ID: <sashiko-outbox-270541@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: display/msm: Fix SC8180X DSI PHY
 selection
To: "Roman Linev" <admin@mswin.me>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215115827.1302369-2-admin@mswin.me>
References: <20261213102549.870390-1-admin@mswin.me>
 <20261215115827.1302369-1-admin@mswin.me>
 <20261215115827.1302369-2-admin@mswin.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 12:06:14 +0000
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: display/msm: SC8180X MDSS binds bare SM8150 DSI PHY
  compatible
--

commit e65334ab156417b02e093f0b948abc9bf373bb67
Author: Roman Linev <admin@mswin.me>

dt-bindings: display/msm: Fix SC8180X DSI PHY selection

This commit updates the SC8180X MDSS binding to allow the SM8150 7 nm
DSI PHY compatible, marks the generic qcom,dsi-phy-7nm compatible as
deprecated, and updates both examples to use qcom,dsi-phy-7nm-8150.

Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84=
443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583

> diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-m=
dss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.=
yaml
> index 00e82bdbbcc7e..3897fef43ec04 100644
> --- a/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
> +++ b/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
> @@ -78,7 +78,10 @@ patternProperties:
> =20
>      properties:
>        compatible:
> -        const: qcom,dsi-phy-7nm
> +        oneOf:
> +          - const: qcom,dsi-phy-7nm-8150
> +          - const: qcom,dsi-phy-7nm
> +            deprecated: true

[Severity: Low]
Should this allow an SC8180X-specific compatible such as
qcom,sc8180x-dsi-phy-7nm with qcom,dsi-phy-7nm-8150 as a fallback, rather
than requiring a bare SM8150 compatible?

Locking SC8180X device trees to bare qcom,dsi-phy-7nm-8150 leaves the kernel
unable to distinguish SC8180X from SM8150 if a platform-specific DSI PHY
quirk or vdds regulator load difference is needed later, which would force
another DT ABI deprecation.

Other SoCs in Documentation/devicetree/bindings/phy/qcom,dsi-phy-7nm.yaml
(such as qcom,sc8280xp-dsi-phy-5nm falling back to qcom,sa8775p-dsi-phy-5nm)
follow the SoC-specific plus fallback pattern recommended by
Documentation/devicetree/bindings/writing-bindings.rst.

Adding qcom,sc8180x-dsi-phy-7nm with qcom,dsi-phy-7nm-8150 as fallback in
qcom,dsi-phy-7nm.yaml and matching it here requires no driver changes since
dsi_phy_dt_match already matches qcom,dsi-phy-7nm-8150.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215115827.1302=
369-1-admin@mswin.me?part=3D1
