Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 169EA606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:23:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMOQO5mY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7750910E121;
	Wed, 16 Dec 2026 08:23:09 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1BD4E10E121
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:23:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 320BD61160;
 Wed, 16 Dec 2026 08:23:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A88661F00936;
 Wed, 16 Dec 2026 08:23:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797409381;
 bh=p/JVXPt51pI8rVO25Xs5hampB2/rXmE1Vt1a+evTR7k=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cMOQO5mYgZI/uBCSsTvTGN5WroYqlLF289GUeiC9LHVz52KFLEuNyuydjLKYEC02w
 c/iD/oC8eDzoFutP3VDWkCNHSHgEXP2Bu8E8xmyuBT1ovj+bV5y4sZPedYOhhBUmsp
 yxjpzLIvyFKQYGagYxl6+DJK2jWhRXKpg+Yfu/GLtlSQ+5kuxYeoiTMSIzK20f6Bjw
 ViKEwUBeNZ/upzpFwMpEEn0MJAnx3WoIb/o/Q9qJyDTEMBft8Qh1oOFTpRE5+HYS0j
 nrZ7MYfoZKrFgG1TxeBpSB4osFGg4P9ay2m7EFGAj6xWDbgIiUJU85LMhCL3cSwUGV
 QRi7RdmaXZiCA==
Message-ID: <sashiko-outbox-272486@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/13] arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
To: MidG971 <midgy971@gmail.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216081143.2332759-5-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
 <20261216081143.2332759-5-midgy971@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 08:23:01 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: rockchip: vdd_npu regulator-enable-ramp-delay
  uses slew rate
- [Low] arm64: dts: rockchip: out-of-order phandle nodes and EOF blank
  line
--

commit db4c1c8e54b940559c0161e67f98f1d2aa537a58
Author: Midgy BALON <midgy971@gmail.com>

arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU

This commit enables the NPU and its IOMMU on the Radxa ROCK 3B, wires
vdd_npu as the domain-supply for pd_npu, and updates vdd_npu's minimum
voltage, boot-on flag, and enable ramp delay.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts b/arch/arm64=
/boot/dts/rockchip/rk3568-rock-3b.dts
> index b9f09087b1766..281d2c08d142c 100644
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
> +				regulator-enable-ramp-delay =3D <6001>;

[Severity: Medium]
Should regulator-enable-ramp-delay be set to the enable ramp time in
microseconds rather than copying regulator-ramp-delay?

regulator-ramp-delay is a slew rate in uV/us (mapped to 6300 uV/us in
rk817_buck1_4_ramp_table, where ramping to 825-1350 mV takes ~131-215 us),
whereas regulator-enable-ramp-delay is a duration in microseconds.

of_get_regulation_constraints() stores it directly in
constraints->enable_time, so _regulator_do_enable() sleeps via fsleep(6001)
on every pd_npu power-on via rockchip_pd_power_on(), adding 6 to 7.5+ ms of
synchronous wake-up latency.

Setting regulator-enable-ramp-delay to the actual enable ramp time in
microseconds (typically 400-500 us on comparable Rockchip boards, verified
against the RK809 datasheet) and updating the commit message to not equate
the two properties would avoid this delay.

[ ... ]

> @@ -852,3 +854,17 @@ vp0_out_hdmi: endpoint@ROCKCHIP_VOP2_EP_HDMI0 {
>  		remote-endpoint =3D <&hdmi_in_vp0>;
>  	};
>  };
> +
> +&pd_npu {
> +	domain-supply =3D <&vdd_npu>;
> +};
> +
> +&rknn_core_0 {
> +	npu-supply =3D <&vdd_npu>;
> +	status =3D "okay";
> +};
> +
> +&rknn_mmu_0 {
> +	status =3D "okay";
> +};
> +

[Severity: Low]
Should &pd_npu, &rknn_core_0, and &rknn_mmu_0 be kept in alphabetical order
like the rest of the phandle overrides in this file?  Placing &pd_npu
between &pcie3x2 and &pinctrl and &rknn_core_0/&rknn_mmu_0 between &pwm8
and &saradc would match the existing ordering and dts-coding-style.rst.

There is also an extra trailing blank line at the end of the file that
triggers git whitespace warnings.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216081143.2332=
759-1-midgy971@gmail.com?part=3D3
