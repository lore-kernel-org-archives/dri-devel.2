Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A536606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:41:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cNPdXu0I
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E97E113BAE;
	Fri, 18 Dec 2026 23:41:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A246C113BAF
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:41:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8C18D40B21;
 Fri, 18 Dec 2026 23:41:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C1D21F000DB;
 Fri, 18 Dec 2026 23:41:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797637299;
 bh=dU3yC2Y0eN00uanXo4xt5EzdFikU+WKrPcWpxpphvT8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=cNPdXu0IZjZ3Qeu3mefNPAnAN8ZGE/mZwd/0cOO0nrX/ht6rVLstiOIRsimXDpbPT
 7OGVpS874DjQTU4rLWJLfv7tnc2/1RdmouuZxZ1SSMmtbkcH8HRue8p+WJ4ejK5y66
 xy6v4iGJotRLbuDg4wSn9k2qzXkGA4rIZYoAxvssAiFdDLCEDmHiNOOmDvRkj3+b5Q
 hRKFz0p2sCLIxI15NbL3AgHedM7sB7xr44VUd3Dk4JkDy+sK7oxhhPWQOXvvdh1uI7
 NWj2QGrjwYA25voya1A7f85duJ8ImhJrP08cyR36+KgjDsVh2xclzolmeqlFiv2q2e
 TVhP3tlcGRXPg==
Message-ID: <sashiko-outbox-278822@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 60/70] arm64: dts: qcom: msm8996: scale the CPU rail
 through the CPR3
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-60-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-60-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:41:38 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] arm64: dts: qcom: overlapping QFPROM bits for
  cpr_hmss_qoff3_pwrcl_redun
- [Medium] arm64: dts: qcom: missing qcom,saw-slave s9/s10 nodes on
  IFC6640 and MTP
- [Medium] arm64: dts: qcom: maxcpus=3D2 blocks apcc_cpr voting on Sony
  Xperia Tone
- [Medium] arm64: dts: qcom: apcc_cpr failure breaks CBF and cpufreq
  probe on msm8996
- [Low] arm64: dts: qcom: duplicate unit-addresses on msm8996 qfprom
  cells
--

commit 785045ab2d1ad6eefb9a41a179a0b6bdd49588c7
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

arm64: dts: qcom: msm8996: scale the CPU rail through the CPR3

This commit adds the MSM8996 CPU CPR3 controller, its QFPROM fuses, the
cluster LDOs, and the CPU and CBF OPP and power-domain wiring, while keeping
them disabled on MSM8996Pro.  It also wires VDD_APCC (PM8994 S11) across the
MSM8996 and APQ8096 board devicetrees.

> diff --git a/arch/arm64/boot/dts/qcom/apq8096-ifc6640.dts b/arch/arm64/bo=
ot/dts/qcom/apq8096-ifc6640.dts
> index 970177a3d8eb6..a40984d26f9a5 100644
> --- a/arch/arm64/boot/dts/qcom/apq8096-ifc6640.dts
> +++ b/arch/arm64/boot/dts/qcom/apq8096-ifc6640.dts

[ ... ]

> @@ -132,6 +144,22 @@ cd-pins {
>  	};
>  };
> =20
> +&pm8994_spmi_regulators {
> +	qcom,saw-reg =3D <&saw3>;
> +	vdd_s11-supply =3D <&vph_pwr>;
> +
> +	vdd_apcc: s11 {
> +		qcom,saw-leader;
> +		regulator-name =3D "VDD_APCC";

[Severity: Medium]
Should s9 and s10 also be declared with qcom,saw-slave here and in
msm8996-mtp.dts?

In qcom_spmi_regulator_probe(), PM8994 gang-slave phases are skipped only
when their DT child nodes carry qcom,saw-slave.  Without those nodes, s9
and s10 are probed and registered as standalone SPMI regulators instead of
being skipped as SAW-controlled slave phases of s11.

[ ... ]

> diff --git a/arch/arm64/boot/dts/qcom/msm8996-sony-xperia-tone.dtsi b/arc=
h/arm64/boot/dts/qcom/msm8996-sony-xperia-tone.dtsi
> index 0a78f45034ceb..dcd9afb53568b 100644
> --- a/arch/arm64/boot/dts/qcom/msm8996-sony-xperia-tone.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8996-sony-xperia-tone.dtsi
> @@ -187,6 +187,10 @@ &hsusb_phy1 {
>  	status =3D "okay";
>  };
> =20
> +&apcc_cpr {
> +	vdd-supply =3D <&pm8994_s11>;
> +};

[Severity: Medium]
Will apcc_cpr ever scale VDD_APCC below the boot voltage or run aging
calibration on Sony Xperia Tone boards while chosen keeps bootargs =3D
"maxcpus=3D2"?

With maxcpus=3D2, cpu2 and cpu3 remain offline so cpufreq_add_dev() never
onlines cluster 1 and domain 1 never votes.  In cpr3_cpu_update(),
cpr3_cpu_all_voted() then stays false, pinning the floor at drv->boot_uV,
keeping closed-loop CPR disabled at or below boot_uV, and preventing
cpr3_cpu_aging_ready() from ever returning true.

[ ... ]

> diff --git a/arch/arm64/boot/dts/qcom/msm8996.dtsi b/arch/arm64/boot/dts/=
qcom/msm8996.dtsi
> index 161056122fc94..23aedd4f237d1 100644
> --- a/arch/arm64/boot/dts/qcom/msm8996.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8996.dtsi

[ ... ]

> @@ -816,6 +869,316 @@ cpr_gfx_offset_voltage4: gfx-offset-voltage4@207 {
>  				reg =3D <0x207 0x1>;
>  				bits =3D <2 4>;
>  			};
> +
> +			cpr_hmss_fuse_revision: hmss-fuse-revision@13e {
> +				reg =3D <0x13e 0x1>;
> +				bits =3D <3 3>;
> +			};
> +
> +			cpr_hmss_partial_binning: hmss-partial-binning@13e {
> +				reg =3D <0x13e 0x2>;
> +				bits =3D <7 5>;
> +			};

[Severity: Low]
Will these byte-only unit-addresses trigger dtc
unique_unit_address_if_enabled warnings on W=3D1 DTB builds?

Fifteen newly added qfprom cells share unit-addresses with existing or
sibling cells (@13e, @24f, @221, @218, @215, @214, @20a, @207, @206, @265,
@264, @263, @257, @256, and @255).  Appending the ,bit suffix permitted by
nvmem-deprecated-cells.yaml (such as @13e,3 and @13e,7) avoids the warning.

[ ... ]

> +			cpr_hmss_qoff3_pwrcl_redun: hmss-qoff3-pwrcl-redun@221 {
> +				reg =3D <0x221 0x2>;
> +				bits =3D <3 8>;
> +			};

[Severity: Medium]
Is reg =3D <0x221 0x2> with bits =3D <3 8> the right fuse location for
cpr_hmss_qoff3_pwrcl_redun?

That range (0x221[7:3] and 0x222[2:0]) overlaps both cpr_hmss_qoff3_pwrcl
(0x220[7:6] and 0x221[5:0]) and cpr_hmss_aging_quot_diff (0x221[7:6] and
0x222[3:0]), whereas all other pwrcl_redun cells sit contiguously at
0x263..0x26f.  Since cpr3_cpu_probe() reads both
cpr0_quotient_offset3_redun and cpr_aging_quot_diff on redundant-fused
parts (cpr_redundant =3D=3D 1), this corrupts the SVS quotient offset and
closed-loop target quotients for thread 0 (power cluster and CBF).

[ ... ]

> @@ -3934,6 +4595,127 @@ cbf: clock-controller@9a11000 {
>  			clocks =3D <&rpmcc RPM_SMD_XO_A_CLK_SRC>, <&apcs_glb>;
>  			#clock-cells =3D <0>;
>  			#interconnect-cells =3D <1>;
> +			power-domains =3D <&apcc_cpr 2>;
> +			nvmem-cells =3D <&speedbin_efuse>;
> +			operating-points-v2 =3D <&cbf_opp_table>;

[Severity: Medium]
Can wiring power-domains to apcc_cpr here and on cpu0..cpu3 break CBF and
cpufreq probe on older MSM8996 silicon?

In cpr3_cpu_check_soc_version(), msm8996_cpu_desc rejects silicon older
than v3.0 with -ENODEV before registering the apcc_cpr genpd provider (and
the same happens if CONFIG_QCOM_CPR3_CPU is disabled).  Without a provider,
platform_probe() fails dev_pm_domain_attach() for cbf after the deferred
probe timeout, and the presence of power-domain-names on cpu0..cpu3 causes
qcom_cpufreq_probe() to fail attaching despite pd_optional, leaving both
CBF and CPU frequency scaling unavailable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D60
