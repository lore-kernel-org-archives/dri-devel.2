Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B67606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 10:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+aekrxI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B784710F748;
	Tue,  1 Dec 2026 10:16:22 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F2A2410F73C
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 10:16:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BF0D1434ED;
 Tue,  1 Dec 2026 10:16:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 114D81F00897;
 Tue,  1 Dec 2026 10:16:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796120175;
 bh=60YIqCdIQFTm+l9RE6eu6PcLR7StXgqJOFLs1jGxfS4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=W+aekrxIpxXKjMa9x1C+ctJzxfgpvxEFJtzgvCOKFgNKEMiTdqvDDDVdumaZjWlAd
 ruuZAo+8K1kU5YiJ4e/4+eMPJS0VNysfq2oQjDL7Xs0hjtvNxTI50iEgRaTP5PVwuu
 uzSu8VIK48mXpCgZIvL/XNhk010HpGLdD+ol0Px9L6akvBigbYBxGeCir9yY4FJxrg
 8IuVARPQYJJvZ8Wp4OPWbffJaRUarb16kvfiy1UTQaa0k/Hy5171HrAqFhTV8aKy6b
 9EnBrxy0Rd/D2lPqWgElpWi5KRtFTQ9UZoQU+JiCwGNhTPwNaSoisdYcCb/Ad/EaXP
 qEU1N8MGqtPqg==
Message-ID: <sashiko-outbox-243060@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 8/9] arm64: dts: qcom: sdm845-samsung-starqltechn:
 Update panel compatible
To: "David Heidelberg" <david@ixit.cz>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261201-crosshatch-panel-v5-8-fe5a8c0a7fb2@ixit.cz>
References: <20261201-crosshatch-panel-v5-0-fe5a8c0a7fb2@ixit.cz>
 <20261201-crosshatch-panel-v5-8-fe5a8c0a7fb2@ixit.cz>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 10:16:14 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: qcom: incompatible panel@0 compatible and
  reset-gpios change
--

commit cf4df853f9a0e361e87ee792bf0e3df7e07dd93b
Author: David Heidelberg <david@ixit.cz>

arm64: dts: qcom: sdm845-samsung-starqltechn: Update panel compatible

This commit replaces the panel@0 compatible string with
"samsung,s6e3ha8-amb577px01" and changes reset-gpios to GPIO_ACTIVE_LOW on
sdm845-samsung-starqltechn.

> diff --git a/arch/arm64/boot/dts/qcom/sdm845-samsung-starqltechn.dts b/ar=
ch/arm64/boot/dts/qcom/sdm845-samsung-starqltechn.dts
> index bd59f1dcd96dc..c156ed3733b4e 100644
> --- a/arch/arm64/boot/dts/qcom/sdm845-samsung-starqltechn.dts
> +++ b/arch/arm64/boot/dts/qcom/sdm845-samsung-starqltechn.dts
> @@ -267,13 +267,13 @@ &mdss_dsi0 {
>  	status =3D "okay";
> =20
>  	panel@0 {
> -		compatible =3D "samsung,s6e3ha8";
> +		compatible =3D "samsung,s6e3ha8-amb577px01";
>  		reg =3D <0>;
>  		vci-supply =3D <&s2dos05_ldo4>;
>  		vddr-supply =3D <&s2dos05_buck>;
>  		vdd3-supply =3D <&s2dos05_ldo1>;
>  		te-gpios =3D <&tlmm 10 GPIO_ACTIVE_HIGH>;
> -		reset-gpios =3D <&tlmm 6 GPIO_ACTIVE_HIGH>;
> +		reset-gpios =3D <&tlmm 6 GPIO_ACTIVE_LOW>;

[Severity: High]
As reported by Krzysztof Kozlowski on v2 [1], doesn't replacing the
"samsung,s6e3ha8" compatible string without a fallback and inverting
reset-gpios break DTB ABI compatibility?

Any existing kernel or separate subsystem tree (such as the qcom SoC tree
before the drm-misc driver changes are merged) only matches
"samsung,s6e3ha8" and expects GPIO_ACTIVE_HIGH as established in
70005c18c9f7 ("arm64: dts: qcom: sdm845-starqltechn: add graphics
support"), so the panel-samsung-s6e3ha8 driver and mdss_dsi0 display
pipeline will fail to bind when booted with this DTB.

[1] https://lore.kernel.org/r/20260929-spirited-umber-hedgehog-300ebd@quoll

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-crosshatch=
-panel-v5-0-fe5a8c0a7fb2@ixit.cz?part=3D8
