Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29993606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:09:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OTUPOYEQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A4901126BD;
	Wed, 16 Dec 2026 10:09:06 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 937981126B1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:09:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6247D40051;
 Wed, 16 Dec 2026 10:09:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBDD31F00936;
 Wed, 16 Dec 2026 10:08:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797415740;
 bh=/d7SvKP6ZEQuG6RMbc2J2ovvHBf1P+mJe87ZS7yHDr0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=OTUPOYEQeA+BYIWZIWTrMwrAZFw3zYw9hl0ZpEXyrXAuhNG2zUVr++fc+YQJCRLFI
 eqNu9nQV5AkLEd9IQHZOJ2glDZaT+TD75u4dmfKpAbzkqCVgcAKI+vyzs4CB1zvzRx
 6obk5c2VNPyUBc+sCRTg1T+E+m5UQDm3Kgg5Vmr8T7ZcIMsWKHohSshAczw5LhcSk5
 /NKI5D4B5Ru9oyt4Nh3dWSmutTVgXmV/FpUb2hzmtsEpbBrTWc3NzX3bXRddVHW1qd
 4MWlCepUjL0VMijHpmO2k+s9tiz21AcdKYs97TNirZDwGxII8JBUTDoBjEe3v7GveB
 lhxEUiP8gQK+g==
Message-ID: <sashiko-outbox-272704@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/13] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216095343.2504526-4-midgy971@gmail.com>
References: <20261216095343.2504526-4-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 10:08:59 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: rockchip: unnecessary regulator-boot-on on vdd_npu
--

commit ca95d9e4d3bc62152d83350ec4be2feb06fa92fe
Author: Midgy BALON <midgy971@gmail.com>

arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU

This commit enables the NPU and its IOMMU on the Radxa ROCK 3B, wires
vdd_npu as the domain-supply for pd_npu, and updates the vdd_npu
regulator constraints.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64=
/boot/dts/rockchip/rk3568-rock-3b.dts
> index b9f09087b1766..fa745facbc69d 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
> +++ b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
> @@ -383,10 +383,12 @@ regulator-state-mem {
> =20
>  			vdd_npu: DCDC_REG4 {
>  				regulator-name =3D "vdd_npu";
> +				regulator-boot-on;
>  				regulator-initial-mode =3D <0x2>;
> -				regulator-min-microvolt =3D <500000>;
> +				regulator-min-microvolt =3D <825000>;
>  				regulator-max-microvolt =3D <1350000>;
>  				regulator-ramp-delay =3D <6001>;
> +				regulator-enable-ramp-delay =3D <500>;
> =20
>  				regulator-state-mem {
>  					regulator-off-in-suspend;

[Severity: Low]
Is regulator-boot-on needed on vdd_npu?

Documentation/devicetree/bindings/regulator/regulator.yaml restricts
regulator-boot-on to regulators whose state software cannot read, whereas
RK809 DCDC_REG4 supports readback via rk8xx_is_enabled_wmsk_regmap().

Raising the rail from 500 mV to 825 mV does not depend on it either:
set_machine_constraints() calls machine_constraints_voltage() before
handling boot_on, and pd_npu already manages vdd_npu via domain-supply.

With regulator-boot-on set, set_machine_constraints() needlessly powers
on vdd_npu during PMIC probe when the bootloader left it off and the NPU
domain is idle, until regulator_late_cleanup() turns it back off (or
indefinitely with regulator_ignore_unused).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216095343.2504=
526-1-midgy971@gmail.com?part=3D3
