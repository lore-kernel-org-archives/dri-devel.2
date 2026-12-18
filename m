Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6933C606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+I8i4A6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CF83E113BB3;
	Fri, 18 Dec 2026 23:44:24 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 238E0113BB3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:44:19 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0CF1A416F0;
 Fri, 18 Dec 2026 23:44:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94E3E1F000D9;
 Fri, 18 Dec 2026 23:44:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797637458;
 bh=qiO8TrSeSu06VmVvY/t3bQ8uipek0okk0HIdYb+tdbU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=C+I8i4A6a/CMPn2B6TJwudJz6VvD1og/DncLrHlGmrq2lSIYDTxGPKWxDrc4UNGxt
 aD5C9DYz4ZJixvSlluKLZ86ZSHFETqWtu+5e+y38X4QcuDeCbkuUac/86S2psGxPM4
 P2hoyq3LNbRgaG0x3oNJm58dH1AFGWWhdkQLWUuvE28ZaEjppPgmtw109EsejYw7ya
 HbcPNyOF74w4un7uB85C54S9qClnIKMXTCG2V2udNTrR+sl+dRk98w15ti61KXYMqk
 RKRPp9SUmUzbBYQQETKJLcd1qLdf/yI6T70fCYV4KUk0UhMMC6o//D9dsgvRju+aAh
 6Uofi8By88L5Q==
Message-ID: <sashiko-outbox-278825@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 59/70] arm64: dts: qcom: msm8996: Add and wire the
 GFX CPR3 node
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-59-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-59-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:44:18 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: mandatory cpr3_gfx power domain breaks
  GPU/display probe
- [Low] arm64: dts: qcom: duplicate @1fd and @1fe qfprom unit-addresses
  warn on W=3D1
--

commit 80c6d15c105c211d1a81c4d4199fb1841c822348
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

arm64: dts: qcom: msm8996: Add and wire the GFX CPR3 node

This commit adds the GFX CPR3 power-controller node, its QFPROM fuse cells,
and its OPP table for MSM8996 and MSM8996pro, wires the Adreno GPU to the
CPR and MX performance domains, and updates board VDD_GFX regulator
constraints.

> diff --git a/arch/arm64/boot/dts/qcom/msm8996.dtsi b/arch/arm64/boot/dts/=
qcom/msm8996.dtsi
> index fb31882d9a4ca..161056122fc94 100644
> --- a/arch/arm64/boot/dts/qcom/msm8996.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8996.dtsi
> @@ -771,6 +771,51 @@ speedbin_efuse: speedbin@133 {

[ ... ]

> +			cpr_gfx_init_voltage4: gfx-init-voltage4@1fd {
> +				reg =3D <0x1fd 0x1>;
> +				bits =3D <0 5>;
> +			};
> +
> +			cpr_gfx_init_voltage3: gfx-init-voltage3@1fd {
> +				reg =3D <0x1fd 0x2>;
> +				bits =3D <5 5>;
> +			};
> +
> +			cpr_gfx_init_voltage2: gfx-init-voltage2@1fe {
> +				reg =3D <0x1fe 0x1>;
> +				bits =3D <2 5>;
> +			};
> +
> +			cpr_gfx_init_voltage1: gfx-init-voltage1@1fe {
> +				reg =3D <0x1fe 0x2>;
> +				bits =3D <7 5>;
> +			};

[Severity: Low]
Will the duplicate @1fd and @1fe unit-addresses under qfprom@74000 trigger
dtc warnings under make W=3D1 dtbs?

scripts/Makefile.dtbs enables -Wunique_unit_address_if_enabled on W=3D1 bui=
lds,
so enabled sibling nodes sharing a unit-address warn.  Using the offset,bit
format permitted by nvmem-deprecated-cells.yaml (@1fd,0, @1fd,5, @1fe,2,
@1fe,7) avoids the warnings.

[ ... ]

> @@ -1283,7 +1395,9 @@ gpu: gpu@b00000 {
>  			interconnects =3D <&bimc MASTER_GRAPHICS_3D &bimc SLAVE_EBI_CH0>;
>  			interconnect-names =3D "gfx-mem";
> =20
> -			power-domains =3D <&mmcc GPU_GX_GDSC>;
> +			power-domains =3D <&mmcc GPU_GX_GDSC>, <&cpr3_gfx>,
> +					<&rpmpd MSM8996_VDDMX>;
> +			power-domain-names =3D "gx", "cpr", "mx";
>  			iommus =3D <&adreno_smmu 0>;

[Severity: Medium]
Can making cpr3_gfx a mandatory power domain on gpu@b00000 break both GPU
and display bringup whenever the cpr3_gfx provider is absent?

When cpr_probe() does not register the domain (for example on MSM8996 v3.0
where it returns -ENODEV, or without CONFIG_QCOM_CPR3_GFX), a5xx_gpu_init()
defers forever in devm_pm_domain_attach_list().  Because msm_drv_probe()
binds the GPU and display into one DRM master, display bringup fails too.

This also breaks DTB backwards compatibility with older kernels predating
commit "drm/msm/a5xx: support the GX and rail power domains", where listing
multiple power-domains stops the driver core from auto-attaching
GPU_GX_GDSC.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D59
