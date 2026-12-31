Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42911606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 07:01:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gX2DT4xo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B38A010E238;
	Thu, 31 Dec 2026 07:01:40 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B104F10F26B
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 07:01:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id F0C1C60DAB;
 Thu, 31 Dec 2026 07:01:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A92B1F000DA;
 Thu, 31 Dec 2026 07:01:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798700493;
 bh=4BTfxxwytAQd6rLtvjxqu7+s8IX8VOw9CxAs9E+vze0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=gX2DT4xo3aZvTnSfJP88ZKUNkOuBzzX5s5uFWr0gTE0MBXSbdqW9FLPo+0r7HTl2s
 eLk3p4QAcyL/HPqlFuY9hyEp4m21bUDcFyFz9jFC9mSFlRZ2B9i07qcZ13yL3Syz3S
 CD97qh7h2DSugOH4c9jYPuyD/64D4Fb4GmBMIcAMaEIDy1X9lZGNwZdcqK3GtpJ5Bz
 s75iskWgeYmr/CfkZu824WTFbp1bNhu/b9QG9AF3wZvSuiUlwv5Zog9VyWeFLWcOUb
 rF6L6fHF40EXh6vqUwPJAskujEYzjCt8AGZV6j65NWas6R6z69YA++FAthofrhvhj2
 iApcm94x20Tng==
Message-ID: <sashiko-outbox-293655@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/5] arm64: dts: qcom: add the Radxa rCore-Q8280 module
To: "Xilin Wu" <sophon@radxa.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-b4-ps786-dts-v2-3-c78590cc480e@radxa.com>
References: <20261231-b4-ps786-dts-v2-0-c78590cc480e@radxa.com>
 <20261231-b4-ps786-dts-v2-3-c78590cc480e@radxa.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 07:01:33 +0000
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
X-Spam-Status: No, score=-11.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: shared PHY NLDO rails allow DRMS LPM with
  non-voting PHYs
- [Medium] arm64: dts: qcom: vreg_l3d lacks regulator-always-on despite
  feeding VDDPX_9
--

commit 37d97a4bbba71379271bcc8a9c5a61c152242491
Author: Songjun Li <lisongjun@radxa.com>

arm64: dts: qcom: add the Radxa rCore-Q8280 module

This commit adds the base devicetree include for the Radxa rCore-Q8280
SC8280XP system-on-module, describing its PMIC regulators, thermistors,
EEPROM, debug UART, GPU, USB/PCIe PHY supplies, and remote processors.

> diff --git a/arch/arm64/boot/dts/qcom/sc8280xp-radxa-rcore-q8280.dtsi b/a=
rch/arm64/boot/dts/qcom/sc8280xp-radxa-rcore-q8280.dtsi
> new file mode 100644
> index 0000000000000..bb4ef132f4b36
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/sc8280xp-radxa-rcore-q8280.dtsi

[ ... ]

> +		vreg_l3d: ldo3 {
> +			regulator-name =3D "vreg_l3d";
> +			regulator-min-microvolt =3D <1200000>;
> +			regulator-max-microvolt =3D <1200000>;
> +			regulator-initial-mode =3D <RPMH_REGULATOR_MODE_HPM>;
> +			/*
> +			 * Also feeds VDDPX_9. In LPM the OCP limit is only 60-90 mA
> +			 * and it trips during suspend, which resets the board.
> +			 */
> +			regulator-allowed-modes =3D <RPMH_REGULATOR_MODE_HPM>;
> +		};

[Severity: Medium]
Should vreg_l3d also have regulator-always-on?

In commit "arm64: dts: qcom: add Radxa DragonStation 6", ufs_mem_hc is the
sole DT consumer of vreg_l3d for a removable UFS module.  Because
ufshcd_parse_regulator_info() leaves always_on false for vccq, a deferred
probe or missing UFS module reaches ufshcd_disable_vreg() and disables it.

Without regulator-always-on, _regulator_disable() drops the RPMh enable vote
and powers down VDDPX_9, which can reset or hang the SoC.  Adding
regulator-always-on, as done for vreg_l9d, keeps consumers from turning the
rail off.

> +
> +		vreg_l4d: ldo4 {
> +			regulator-name =3D "vreg_l4d";
> +			regulator-min-microvolt =3D <1200000>;
> +			regulator-max-microvolt =3D <1200000>;
> +			regulator-initial-mode =3D <RPMH_REGULATOR_MODE_HPM>;
> +			regulator-allow-set-load;
> +			regulator-allowed-modes =3D <RPMH_REGULATOR_MODE_LPM
> +						   RPMH_REGULATOR_MODE_HPM>;
> +		};

[ ... ]

> +		vreg_l9d: ldo9 {
> +			regulator-name =3D "vreg_l9d";
> +			regulator-min-microvolt =3D <912000>;
> +			regulator-max-microvolt =3D <912000>;
> +			regulator-initial-mode =3D <RPMH_REGULATOR_MODE_HPM>;
> +			regulator-allow-set-load;
> +			regulator-allowed-modes =3D <RPMH_REGULATOR_MODE_LPM
> +						   RPMH_REGULATOR_MODE_HPM>;
> +			/*
> +			 * Left on by the firmware for the PCIe PHY QREF and the USB0
> +			 * PHYs. Turning it off when a deferred PCIe PHY drops the only
> +			 * vote hangs the SoC, so keep it on.
> +			 */
> +			regulator-always-on;
> +		};

[Severity: Medium]
Can enabling DRMS LPM switching on vreg_l9d, vreg_l4d, vreg_l1b, vreg_l4b,
and vreg_l8d drop active PHY rails into LPM?

These PM8350 NLDOs use pmic5_nldo with hpm_min_load_uA =3D 30000, so
rpmh_regulator_vrm_get_optimum_mode() selects LPM whenever drms_uA_update()
sums less than 30000 uA.  Neither phy-qcom-qmp-pcie.c nor
phy-qcom-snps-femto-v2.c votes regulator load, so those PHYs contribute 0 u=
A.

Meanwhile, the USB QMP PHY drivers vote 21800 uA on vdda-phy and 36000 uA on
vdda-pll.  Enabling usb_0_qmpphy triggers drms_uA_update() with 21800 uA on
vreg_l9d and switches it to LPM while up to five PCIe PHYs and usb_0_hsphy
are active; the same happens on vreg_l1b, vreg_l4b, and vreg_l8d.

On vreg_l4d, disabling the last USB QMP PHY drops the sum to 0 uA and puts
the rail in LPM while PCIe PHY PLLs are running.  Running active PHY rails =
in
LPM risks voltage droop, link instability, or an OCP trip; omitting
regulator-allow-set-load and RPMH_REGULATOR_MODE_LPM keeps them in HPM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-b4-ps786-d=
ts-v2-0-c78590cc480e@radxa.com?part=3D3
