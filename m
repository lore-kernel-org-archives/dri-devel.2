Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 701C7606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EbeZ72AN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D1ACD10FDD3;
	Tue, 15 Dec 2026 13:54:30 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1CDC810E2D2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:54:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3BD9B62453;
 Tue, 15 Dec 2026 13:54:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD8F11F00936;
 Tue, 15 Dec 2026 13:54:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797342862;
 bh=6n9zIrzgl4+GYD2RmhhcH88BLKFD8xYtSUmGq85jDvI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=EbeZ72ANM05TAUB20CoW+hudkLGzL/Xct9iss9wmMzvgr2lcOPV484SvCVRCO6Rdz
 L7O74rJS5IVxu+HO3E3sIFcXhfuzI7kmwiUp/+JyQgpIJmVPD960bDj15FVkzMI3wY
 gp4AxdB+dmbX4tQK+u4BZvsUbuCwji33UFeAVsqzTa4v/KfDEGRe2KEJ1TN+Z9nbSw
 q2WHwLRmv9+GNdpEYjw9gRQ0nRV1BR+GeIWs5tnGTDPrMfQJMXRhEfKbo3/9lTb01q
 T9c9K/A5ivqy8+7BDqDfe0Q6U/ml96H+gY1BEcgs//7vVRN9zqFXSs5bqqLsJlXNep
 DPmBzdNTeJYYQ==
Message-ID: <sashiko-outbox-270731@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 15/17] arm64: dts: qcom: maili: Add GPU support
To: "Akhil P Oommen" <akhilpo@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-hawi-gpu-v2-15-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-15-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 13:54:22 +0000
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
- [Medium] arm64: dts: qcom: maili: uniform 0x0f opp-supported-hw
  disables speedbinning
--

commit 76db0a47beeba0f6345cf4028fb31a2ba5928ea5
Author: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>

arm64: dts: qcom: maili: Add GPU support

This commit adds the GPU and GMU device tree nodes for the Maili SoC,
including register maps, interrupts, clocks, power domains, IOMMU,
interconnects, and OPP tables.

> diff --git a/arch/arm64/boot/dts/qcom/maili.dtsi b/arch/arm64/boot/dts/qc=
om/maili.dtsi
> index 081cf052c77ac..2305ca2753deb 100644
> --- a/arch/arm64/boot/dts/qcom/maili.dtsi
> +++ b/arch/arm64/boot/dts/qcom/maili.dtsi
> @@ -3753,6 +3753,250 @@ tcsrcc: clock-controller@3b13040 {
>  			#reset-cells =3D <1>;
>  		};
> =20
> +		gpu: gpu@3d00000 {
> +			compatible =3D "qcom,adreno-44041400", "qcom,adreno";

[ ... ]

> +			nvmem-cells =3D <&gpu_speed_bin>;
> +			nvmem-cell-names =3D "speed_bin";

[ ... ]

> +			gpu_opp_table: opp-table {
> +				compatible =3D "operating-points-v2-adreno",
> +					     "operating-points-v2";
> +
> +				opp-1450000000 {
> +					opp-hz =3D /bits/ 64 <1450000000>;
> +					opp-level =3D <RPMH_REGULATOR_LEVEL_TURBO_L3_1>;
> +					opp-peak-kBps =3D <20832031>;
> +					opp-supported-hw =3D <0x0f>;
> +					qcom,opp-acd-level =3D <0x88295ffd>;
> +				};

[Severity: Medium]
Does setting opp-supported-hw =3D <0x0f> on every OPP in gpu_opp_table
disable speedbin frequency capping?

During probe, a6xx_set_supported_hw() reads the speed_bin fuse and maps
it in fuse_to_supp_hw() using the Adreno 845 (0x44041400) catalog entry:

drivers/gpu/drm/msm/adreno/a8xx_catalog.c:a8xx_gpus {
    ...
		.speedbins =3D ADRENO_SPEEDBINS(
			{ 0, 0 },
			{ 0xd8, 0 },
			{ 0x11c, 1 },
		),
    ...
}

This passes BIT(0) (0x01) or BIT(1) (0x02) to
devm_pm_opp_set_supported_hw().  Because all 26 OPPs from 125 MHz up to
1450 MHz set opp-supported-hw =3D <0x0f>, both speedbins match every OPP
and no upper frequencies are filtered out.

Lower-binned Maili SKUs can then scale up to 1450 MHz beyond their rated
Fmax, risking GPU hangs or instability.  The upper OPPs should narrow
opp-supported-hw to restrict each speedbin to its supported maximum
frequency.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-hawi-gpu-v=
2-0-25da554ab8bb@oss.qualcomm.com?part=3D15
