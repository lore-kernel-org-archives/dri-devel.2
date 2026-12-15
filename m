Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18C9A606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kKfFJTiH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6CF8310FB35;
	Tue, 15 Dec 2026 13:50:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 119B910FB35
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:50:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BD04A406F4;
 Tue, 15 Dec 2026 13:50:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F0891F00936;
 Tue, 15 Dec 2026 13:50:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797342626;
 bh=xA+nP4sRRvH+GaZz5a/PV7tttbD1Tgy0NGB9WRfGNRY=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kKfFJTiHdUcpgDcXlKyx13NRHHQseNxPrgRn1XqdUyZ8eT7ijPVBxgejBDPDf8Xu7
 JWuimgs4Z6GdPOyP+KCNXYqusKxbKBxWWNc4i9Oud8llqffnxPd23GwlXeSIZbAzv7
 XCzbsuDbfPsJrp4JoCwK0yRiBETjLgXDgZfkagU9kOebDr7uTCA0Eu5LO8/R6PdTSl
 RL+SGhM580niV7dWaJoHJc2vnVrXZ9FKw+jYI3kb67T1FqVjUGRUsKW0QT7GteXBgo
 V7E/lF5uCSaq/9abzgfl6tT4hRhRk5X07HJAT2b5wZri3tHxXZY+4D8/4nl3T3BKeW
 f1GWV0hw+AU7w==
Message-ID: <sashiko-outbox-270722@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 12/17] arm64: dts: qcom: hawi: Add GPU support
To: "Akhil P Oommen" <akhilpo@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-hawi-gpu-v2-12-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-12-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 13:50:25 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: hawi: GMU bringup runs 788 MHz at
  LOW_SVS_D3 undervolt
--

commit b98b9f8b66eb9cb3a7b0c0449dda8fbd621fae44
Author: Akhil P Oommen <akhilpo@oss.qualcomm.com>

arm64: dts: qcom: hawi: Add GPU support

This commit adds the Adreno 850 GPU and GMU device tree nodes, including
register maps, interrupts, clocks, power domains, IOMMU, interconnect
paths, and OPP tables, to hawi.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qco=
m/hawi.dtsi
> index 8d594920c14b5..91d68be453e13 100644
> --- a/arch/arm64/boot/dts/qcom/hawi.dtsi
> +++ b/arch/arm64/boot/dts/qcom/hawi.dtsi

[ ... ]

> @@ -3629,6 +3899,73 @@ gxclkctl: clock-controller@3d64000 {
>  			#power-domain-cells =3D <1>;
>  		};
> =20
> +		gmu: gmu@3d6c000 {

[ ... ]

> +			gmu_opp_table: opp-table {
> +				compatible =3D "operating-points-v2";
> +
> +				opp-556000000 {
> +					opp-hz =3D /bits/ 64 <556000000>;
> +					opp-level =3D <RPMH_REGULATOR_LEVEL_LOW_SVS_D3>;
> +				};
> +
> +				opp-788000000 {
> +					opp-hz =3D /bits/ 64 <788000000>;
> +					opp-level =3D <RPMH_REGULATOR_LEVEL_LOW_SVS>;
> +				};

[Severity: Medium]
Does this mismatch with ftbl_gpu_cc_gmu_clk_src undervolt the GMU at
788 MHz during bringup?

In drivers/clk/qcom/gpucc-hawi.c, ftbl_gpu_cc_gmu_clk_src has no 556 MHz
entry, so its lowest frequency above 19.2 MHz is 788 MHz.  During
a6xx_gmu_resume(), clk_set_rate(gmu->core_clk, 200000000) rounds up to
788 MHz via clk_rcg2_shared_ops before GMU firmware boots.

Meanwhile, the gpucc node only votes rpmhpd_opp_low_svs_d3 on RPMHPD_CX,
RPMHPD_MX, and RPMHPD_GMXC before GMU firmware starts.  Running the GMU
at 788 MHz on LOW_SVS_D3 instead of the LOW_SVS corner required here
risks GMU boot failure or hangs on runtime resume.

Should 556 MHz be added to ftbl_gpu_cc_gmu_clk_src, or should gpucc
raise its required-opps to rpmhpd_opp_low_svs?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-hawi-gpu-v=
2-0-25da554ab8bb@oss.qualcomm.com?part=3D12
