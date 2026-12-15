Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EE8D606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RszItvxr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EEF6A10FD98;
	Tue, 15 Dec 2026 10:57:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F6A110FD98
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:57:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3AC114238A;
 Tue, 15 Dec 2026 10:57:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7BF51F00936;
 Tue, 15 Dec 2026 10:57:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797332253;
 bh=8X7Jlj9mS0kQM4YGtX3R2QQ2EikLuCnHK7UXjjwsxqk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=RszItvxriVDCMPEWEXZgVxEPKMRprl8xLOm8x2Q2QL8taW36bnV4vBGMASgHrKaCv
 3w7q22ErSVfW/iQfTS+72ysAXQTG14C8PtlwypYrOxcUoIYX07ANrRPXkLidL57Mfw
 wWDzTLS0E46504+mnOw4AGBKkYu9wFBnxgl8malgal5WI/Sa46OaO+qPWo/Q3dTIvZ
 MJsTPfCDmV6/I70YwsTAGZtN/wxJplQ1Ifr7Iyki8e6HsrBMrk5L3Zxz4Q1nYbq4LO
 /FJ2dOzVbMwfmFXLuGd2bsb2+f7lunPAi9+exlK88t8ZHCSYHGARF9UVpFsZ2c2Km5
 MW74WYqpXqvVw==
Message-ID: <sashiko-outbox-270437@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 12/15] arm64: dts: rockchip: rk3568-rock-3b: power the
 NPU power domain
To: MidG971 <midgy971@gmail.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215104332.1959585-13-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
 <20261215104332.1959585-13-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 10:57:32 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] arm64: dts: rockchip: duplicate pd_npu domain-supply contradicts
  commit msg
- [Low] arm64: dts: rockchip: nonexistent sram-supply added to RK3568
  rknn_core_0
--

commit c40e987d3ee2f855688cdd8c6451d52fb131bcd4
Author: Midgy BALON <midgy971@gmail.com>

arm64: dts: rockchip: rk3568-rock-3b: power the NPU power domain

This commit adds sram-supply to rknn_core_0 and sets domain-supply on
power-domain@RK3568_PD_NPU in the RK3568 Rock 3B device tree.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64=
/boot/dts/rockchip/rk3568-rock-3b.dts
> index fe5350f2fc255..95715a4506237 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
> +++ b/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts
> @@ -860,9 +860,16 @@ &pd_npu {
> =20
>  &rknn_core_0 {
>  	npu-supply =3D <&vdd_npu>;
> +	sram-supply =3D <&vdd_npu>;
>  	status =3D "okay";
>  };

[Severity: Low]
Does RK3568 have a separate NPU SRAM supply rail?

Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
scopes sram-supply to rockchip,rk3588-rknn-core, and drivers/accel/rocket/
does not request sram-supply.  Adding it here describes a supply rail that
does not exist on RK3568 and has no consumer in the driver.

> =20
> +&power {
> +	power-domain@RK3568_PD_NPU {
> +		domain-supply =3D <&vdd_npu>;
> +	};
> +};

[Severity: Low]
Is this &power block a duplicate of the &pd_npu override just above it?

In arch/arm64/boot/dts/rockchip/rk356x-base.dtsi, pd_npu is the label on
power-domain@RK3568_PD_NPU under power: power-controller, and &pd_npu in
this file already sets domain-supply =3D <&vdd_npu>.  As a result, this
block produces no change in the compiled DTB and contradicts the commit
message's claim that domain-supply was missing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215104332.1959=
585-1-midgy971@gmail.com?part=3D12
