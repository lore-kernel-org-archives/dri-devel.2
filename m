Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AE06606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 05:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2ln3dcT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AC1F010E2DF;
	Tue, 22 Dec 2026 05:39:55 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 92A6310E96A
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 05:39:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 917AA60B51;
 Tue, 22 Dec 2026 05:39:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17C841F000D9;
 Tue, 22 Dec 2026 05:39:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797917988;
 bh=WDLMt28rjc/hf+klT2RHvUuNq9AJ9N5DUQEwpdINgqE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=A2ln3dcTWzxb4+uLV2CeJPWljYjv0tS/I//8OLhI/QQpd4o+MeJMseT89zTzobxLx
 VVXAFZT34sz/pQa9+e+poSGDFJfxZ/yS+fMwe4HmUKoIcjdlpifLWBm57f3wRbiVu1
 t8cON5clEk36T6Q11zKaKeGo6ki6O/P1RD59AOZsAAXumBGySILfLz/+KH1XUoRPOP
 Pv6CP+i6C6vjphm1PqXykiC14YIMj2upqQ5cl/iZeHqD7gwx6MTA0ath/m2/e9HX9s
 GAlZy3yAQLL20VLVk7xYHXMeqt7LZaY03F/vPxdfOj2R37G5idZhlt+7TzAL908jnP
 18STX5zmt0DJQ==
Message-ID: <sashiko-outbox-283812@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 6/7] arm64: dts: rockchip: add NPU (RKNN) nodes to
 rk3576
To: "Jiaxing Hu" <gahing@gahingwoo.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <def755476617057024a788c5e8bd7a7ce9030754.1797916149.git.gahing@gahingwoo.com>
References: <cover.1797916149.git.gahing@gahingwoo.com>
 <def755476617057024a788c5e8bd7a7ce9030754.1797916149.git.gahing@gahingwoo.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 05:39:47 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: rockchip: undocumented rk3576-npu-iommu
  compatible and clocks
--

commit bcfd5d734540589fa7415817d1e9b238c5023976
Author: Jiaxing Hu <gahing@gahingwoo.com>

arm64: dts: rockchip: add NPU (RKNN) nodes to rk3576

This commit labels the PD_NPU power domain and adds the two RKNN NPU
cores and their IOMMU nodes to rk3576.dtsi, disabled by default.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3576.dtsi b/arch/arm64/boot/d=
ts/rockchip/rk3576.dtsi
> index f8bc79ac47ac5..e82a3ff923e6c 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3576.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk3576.dtsi

[ ... ]

> +		rknn_mmu_0: iommu@27702000 {
> +			compatible =3D "rockchip,rk3576-npu-iommu", "rockchip,rk3568-iommu";
> +			reg =3D <0x0 0x27702000 0x0 0x100>,
> +			      <0x0 0x27702100 0x0 0x100>;
> +			interrupts =3D <GIC_SPI 247 IRQ_TYPE_LEVEL_HIGH>;
> +			clocks =3D <&cru ACLK_RKNN0>, <&cru HCLK_RKNN_ROOT>,
> +				 <&cru ACLK_RKNN_CBUF>, <&cru HCLK_RKNN_CBUF>;
> +			clock-names =3D "aclk", "iface", "aclk_cbuf", "hclk_cbuf";
> +			#iommu-cells =3D <0>;
> +			power-domains =3D <&power RK3576_PD_NPU0>;
> +			status =3D "disabled";
> +		};

[Severity: Medium]
Should rockchip,rk3576-npu-iommu and the extra cbuf clocks be documented
in Documentation/devicetree/bindings/iommu/rockchip,iommu.yaml first?

That schema only allows rockchip,rk3576-iommu with rockchip,rk3568-iommu
and restricts clocks and clock-names to two entries (aclk and iface),
so both rknn_mmu_0 and rknn_mmu_1 fail make dtbs_check validation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797916149.gi=
t.gahing@gahingwoo.com?part=3D6
