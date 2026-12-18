Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8092606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EwGUVFy+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 23A3F10F2CE;
	Fri, 18 Dec 2026 23:41:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 737D0113BAC
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:41:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5C4864572D;
 Fri, 18 Dec 2026 23:41:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E52391F000E4;
 Fri, 18 Dec 2026 23:41:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797637300;
 bh=we8l8CqZ7TjrNdWvZ5+0VxnHNdEiPm8q8Yjeyf8WKpk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=EwGUVFy+Tlljiw3j38JE3D7GZ4LhrB53d96H6K2qYLlSCGYkmLYMsJCWuoVLuii6G
 I5qBdspvDj2frjJrGSq8E7pQtT3SKnTDVwZvAy6pgzpnS2QMCnvfBX62JkjNV3Hbs6
 Ko1iWeHXDUQmhNJMRlZQNxfprmF+/32V0GGBZ06c5BT6uPJcIgXGt4gNoOw5DtS903
 NmbxlwlzShfw2LYhzFLeTL/Hskt0vp/20Magv8tJS+0q1ywtEMlU56d1mFEY3845HS
 EWah3am0eml+4Wh3k5lkng1a7tHhv9i9tpp6kikipERkW/YPcnoCAX6eV1FDvLVOHt
 lhv4Tz8C3tECw==
Message-ID: <sashiko-outbox-278823@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 63/70] arm64: dts: qcom: msm8998: Configure CPRh
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-63-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-63-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:41:39 +0000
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
- [High] arm64: dts: qcom: msm8998 speed bin 3 OPP masks mismatch cprh.c
  Fmax
- [Medium] pmdomain: qcom: cprh: leak cdata devres buffer on
  cprh_corner_init() errors
- [Low] arm64: dts: qcom: duplicate unit-addresses on msm8998 qfprom
  cells
- [Low] arm64: dts: qcom: inaccurate opp-shared on msm8998
  cprh_opp_table
- [Low] arm64: dts: qcom: oversized 8-byte reg size on msm8998 speedbin
  cell
--

commit 4a5327964b68148330b205f3fecb662f4327f7d4
Author: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.or=
g>

arm64: dts: qcom: msm8998: Configure CPRh

This commit adds the CPRh power controller, QFPROM fuse cells, and
per-cluster CPU OPP tables to the MSM8998 device tree.

> diff --git a/arch/arm64/boot/dts/qcom/msm8998.dtsi b/arch/arm64/boot/dts/=
qcom/msm8998.dtsi
> index bd8b69e323e12..42be63704f19d 100644
> --- a/arch/arm64/boot/dts/qcom/msm8998.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8998.dtsi

[ ... ]

> @@ -318,6 +344,491 @@ scm {
>  		};
>  	};
> =20
> +	cprh_opp_table: opp-table-cprh {
> +		compatible =3D "operating-points-v2";
> +		opp-shared;

[Severity: Low]
Should opp-shared be omitted from cprh_opp_table?

opp-v2-base.yaml defines opp-shared for devices that switch DVFS state
together, whereas apc_cprh exposes two independent controllers with
separate voltage rails.  Setting it causes _managed_opp() to merge both
genpd devices onto one struct opp_table, unlike qcom,cpr3.yaml.

[ ... ]

> +		opp-2457600000 {
> +			opp-hz =3D /bits/ 64 <2457600000>;
> +			required-opps =3D <&cprh_opp30>;
> +			opp-supported-hw =3D <0x1>;
> +		};
> +
> +		opp-2419200000 {
> +			opp-hz =3D /bits/ 64 <2419200000>;
> +			required-opps =3D <&cprh_opp29>;
> +			opp-supported-hw =3D <0x1>;
> +		};
> +
> +		opp-2361600000 {
> +			opp-hz =3D /bits/ 64 <2361600000>;
> +			required-opps =3D <&cprh_opp30>;
> +			opp-supported-hw =3D <0xc>;
> +		};
> +
> +		opp-2342400000 {
> +			opp-hz =3D /bits/ 64 <2342400000>;
> +			required-opps =3D <&cprh_opp29>;
> +			opp-supported-hw =3D <0xc>;
> +		};
> +
> +		opp-2342400000-1 {
> +			opp-hz =3D /bits/ 64 <2342400000>;
> +			required-opps =3D <&cprh_opp28>;
> +			opp-supported-hw =3D <0x1>;
> +		};
> +
> +		opp-2323200000 {
> +			opp-hz =3D /bits/ 64 <2323200000>;
> +			required-opps =3D <&cprh_opp28>;
> +			opp-supported-hw =3D <0xc>;
> +		};

[Severity: High]
Do the opp-supported-hw masks for speed bin 3 in cpu4_opp_table mismatch
the Fmax table in drivers/pmdomain/qcom/cprh.c?

drivers/pmdomain/qcom/cprh.c:msm8998_gold_speed_bins[] {
	{ .bins =3D BIT(0), .fmax_khz =3D { 806400, 1132800, 1728000, 2496000 } },
	{ .bins =3D BIT(1), .fmax_khz =3D { 806400, 1132800, 1728000, 2208000 } },
	{ .bins =3D BIT(2), .fmax_khz =3D { 806400, 1132800, 1728000, 2361600 } },
	{ .bins =3D BIT(3), .fmax_khz =3D { 806400, 1132800, 1728000, 2457600 } },
}

Because qcom_osm_set_supported_hw() filters cpu4_opp_table with
BIT(speed_bin), a speed bin 3 part drops opp-2342400000-1, opp-2419200000,
and opp-2457600000 (0x1) and picks the 2323.2/2342.4/2361.6 MHz entries
(0xc) instead.

This caps the performance cluster at 2361.6 MHz instead of 2457.6 MHz, and
cprh_corner_init() linearly interpolates fuse corner 3 open-loop voltages
and target quotients against the 2457.6 MHz endpoint, under-volting levels
21 through 30 and risking CPU instability.

Should opp-2342400000-1, opp-2419200000, and opp-2457600000 use <0x9> and
opp-2323200000, opp-2342400000, and opp-2361600000 use <0x4> (or should
msm8998_gold_speed_bins be updated if bin 3 really caps at 2361.6 MHz)?

[ ... ]

> @@ -853,10 +1364,188 @@ qfprom: qfprom@784000 {
>  			#address-cells =3D <1>;
>  			#size-cells =3D <1>;
> =20
> +			cpr_efuse_speedbin: speedbin@133 {
> +				reg =3D <0x133 0x8>;
> +				bits =3D <5 3>;
> +			};

[Severity: Low]
Should cpr_efuse_speedbin use reg =3D <0x133 0x1> instead of <0x133 0x8>?

With bits =3D <5 3>, the cell fits entirely within byte 0x133; an 8-byte
length claims seven unrelated bytes across the 64-bit QFPROM row boundary
at 0x138.  The equivalent speedbin@133 cell in msm8996.dtsi uses 0x1.

[ ... ]

> +			/* CPR Ring Oscillator: Power Cluster */
> +			cpr_ro_sel3_pwrcl: rosel3-pwrcl@218 {
> +				reg =3D <0x218 0x1>;
> +				bits =3D <0 4>;
> +			};
> +
> +			cpr_ro_sel2_pwrcl: rosel2-pwrcl@218 {
> +				reg =3D <0x218 0x1>;
> +				bits =3D <4 4>;
> +			};

[Severity: Low]
Will these duplicate unit-addresses under qfprom@784000 trigger dtc
unique_unit_address_if_enabled warnings under make W=3D1 dtbs?

This patch introduces seven colliding pairs (@218, @219, @21a, @227, @22a,
@22b, and qoff1-perfcl-msb@23a colliding with hstx-trim@23a).  Appending
the bit offset as permitted by nvmem-deprecated-cells.yaml (for example
@218,0 and @218,4) keeps the unit-addresses unique.

[ ... ]

> @@ -3356,6 +4045,91 @@ frame@17928000 {
>  			};
>  		};
> =20
> +		apc_cprh: power-controller@179c8000 {
> +			compatible =3D "qcom,msm8998-cprh";

[Severity: Medium]
Can cprh_corner_init() leak the temporary cdata buffer when this node
instantiates drivers/pmdomain/qcom/cprh.c (added in commit "pmdomain:
qcom: Add a driver for CPR-Hardened")?

When qcom_cpufreq_osm_setup_cluster() calls cprh_init_corners() ->
cprh_corner_init(), cdata is allocated with devm_kcalloc(drv->dev, ...)
and only freed with devm_kfree() on the success path.

Any early error return leaves cdata attached to drv->dev, and because
cprh_driver sets suppress_bind_attrs =3D true with no remove callback, it is
never reclaimed and accumulates if consumer probing retries.  Using
kcalloc() with __free(kfree), like quot_low and quot_high, avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D63
