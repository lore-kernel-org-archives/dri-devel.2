Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D0D606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 00:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lC57whHC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3851D10E8B1;
	Thu, 31 Dec 2026 00:30:34 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EFDED10E8B1
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 00:30:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 90D634171E;
 Thu, 31 Dec 2026 00:30:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 371C21F000DB;
 Thu, 31 Dec 2026 00:30:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798677027;
 bh=vMbBsunhXFK/vPYK6ytf2T43pxijHK5OXej0BkBDy3g=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=lC57whHCgZIuguMslYDHqikGLlu53PITYMTfkiQYpLcUu2hOH3sRHDN9kn77zGqly
 f43WvdRTXqoSoyek215fz32UAs5MDvvyH/03UW3RGuhhKkub7KLSKlpxs54HmDzvxv
 lC1VSkVlAvZjnIBu+bcafLmdc98+kgnaRLNBzXgXRtlqih5/avEGFUYAT7uzv5fTU4
 gFRQtyonObn1pMVTb5VBYgsjlw7wo8EJJvdoZV3kVHl1ZtnlaxFIfo/patGFJ6BW1n
 iWWipUqOFiaTsQVXmUrzqUkUGprPBgH7YVOVF61hGn8aElKUPC723Vugi7QPVV99Xv
 SZx3D8nS/fMDg==
Message-ID: <sashiko-outbox-293421@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] arm64: dts: qcom: nord: Add GPU and GMU nodes
To: "Akhil P Oommen" <akhilpo@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-nord-gpu1-v3-1-85d21872d466@oss.qualcomm.com>
References: <20261231-nord-gpu1-v3-0-85d21872d466@oss.qualcomm.com>
 <20261231-nord-gpu1-v3-1-85d21872d466@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 00:30:26 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: qcom: nord: gmu_0 memnoc wired to GPUCC instead of
  NWGCC
- [Medium] arm64: dts: qcom: nord: gmu_opp_table_0 500 MHz mismatches
  gpucc-nord
--

commit 2067c73fece39c2204fd82922d86418fed8cffe7
Author: Shivam Rawat <shivrawa@qti.qualcomm.com>

arm64: dts: qcom: nord: Add GPU and GMU nodes

This commit adds the Adreno 753 GPU and GMU nodes to nord.dtsi and wires up
their clocks, power domains, interconnects, and OPP tables in
nord-embedded.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi b/arch/arm64/boo=
t/dts/qcom/nord-embedded.dtsi
> index bedbdac1dbde6..e364af8780f7c 100644
> --- a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
> @@ -76,6 +76,85 @@ &crypto {
>  	status =3D "okay";
>  };
> =20
> +&gmu_0 {
> +	clocks =3D <&gpucc GPU_CC_AHB_CLK>,
> +		 <&gpucc GPU_CC_CX_GMU_CLK>,
> +		 <&gpucc GPU_CC_CXO_CLK>,
> +		 <&nwgcc NW_GCC_HSCNOC_GPU_AXI_CLK>,
> +		 <&gpucc GPU_CC_MEMNOC_GFX_CLK>,
> +		 <&gpucc GPU_CC_HUB_CX_INT_CLK>;
> +	clock-names =3D "ahb",
> +		      "gmu",
> +		      "cxo",
> +		      "axi",
> +		      "memnoc",
> +		      "hub";

[Severity: High]
Should the memnoc clock be wired to <&nwgcc NW_GCC_GPU_HSCNOC_GFX_CLK>
instead of <&gpucc GPU_CC_MEMNOC_GFX_CLK>?

Other Qualcomm SoC device trees wire the GMU memnoc clock to the GCC/NoC-si=
de
clock rather than GPU_CC_MEMNOC_GFX_CLK.

In drivers/clk/qcom/nwgcc-nord.c, nw_gcc_gpu_hscnoc_gfx_clk is not critical
or CLK_IGNORE_UNUSED and has no DT consumer.  clk_disable_unused() will gate
it off and a6xx_gmu_resume() will never enable it, breaking GPU and GMU
memory transactions across HSCNOC.

[ ... ]

> +	gmu_opp_table_0: opp-table {
> +		compatible =3D "operating-points-v2";
> +
> +		opp-500000000 {
> +			opp-hz =3D /bits/ 64 <500000000>;
> +			opp-level =3D <RPMH_REGULATOR_LEVEL_SVS>;
> +		};
> +
> +		opp-625000000 {
> +			opp-hz =3D /bits/ 64 <625000000>;
> +			opp-level =3D <RPMH_REGULATOR_LEVEL_SVS_L1>;
> +		};
> +	};

[Severity: Medium]
Does opp-500000000 match the Nord GMU clock plan?

In drivers/clk/qcom/gpucc-nord.c, ftbl_gpu_cc_gmu_clk_src only defines
416666667 Hz and 625000000 Hz.  At boot, a6xx_gmu_resume() sets the core
clock to 416666667 Hz while a6xx_hfi_send_perf_table() sends 500 MHz at SVS
and 625 MHz at SVS_L1 from this table to the GMU firmware.

If the firmware expects the gpucc-nord.c clock plan, advertising 500 MHz at
SVS can fail perf-table validation or cause a frequency/voltage mismatch;
otherwise, gpucc-nord.c is missing the 500 MHz entry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-nord-gpu1-=
v3-0-85d21872d466@oss.qualcomm.com?part=3D1
