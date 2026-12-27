Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 804D1606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 13:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Svhg3fZz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A99A810E510;
	Sun, 27 Dec 2026 13:10:23 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7B60C10E510
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 13:10:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4238D40DA8;
 Sun, 27 Dec 2026 13:10:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D951C1F000D9;
 Sun, 27 Dec 2026 13:10:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798377017;
 bh=ogA4J/ySB76MozXislA0TTjxNQkjRsQv9wK36jvfvwM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Svhg3fZzmlbKdzoArH+HXFhsNm6xlH2UoT9xYbBZ0SCRObcNVtC3M3LsI0jjXXZrS
 ty3AFRdomthCbX724jRr2rnTFX7H1A4CdDQb5rf+3JC3q7bpg0Rdoz7PDvvnqAfOqd
 ziZogR46t15rbz8WzDDRArNRyC83k/7NDSXnvPCATNFHVF91gKkML0zSTUrdy9e9CW
 cXzLI65SToqkNFXSA78zBuG7AgRBEyvY1UQuuIAjJhR/Y36oRE95sa4HfCKUAQSEfA
 6874PZIQaz+khVGwpFTl+UC5VcjnVXi/ZcCj//PPEA3/LbFJ6m9cDmdlnS2N24eykz
 pa6bqVgeD0lLA==
Message-ID: <sashiko-outbox-289585@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] arm64: dts: qcom: Add HP OmniBook 5 16
To: "Rahul Pon" <theflyingrahul@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261227125433.396-5-theflyingrahul@gmail.com>
References: <20261227125433.396-1-theflyingrahul@gmail.com>
 <20261227125433.396-5-theflyingrahul@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 13:10:16 +0000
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,NORMAL_HTTP_TO_IP,NUMERIC_HTTP_ADDR,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] arm64: dts: qcom: nine PMIC LDOs forced always-on with
  undocumented rails
- [Medium] arm64: dts: qcom: usb_2_qmpphy inherits Type-C switches on
  USB-A port
- [Medium] arm64: dts: qcom: usb_2_hsphy omits eUSB2 repeater phys
  reference
- [Low] arm64: dts: qcom: copied ThinkPad and Zenbook TLMM
  gpio-reserved-ranges
--

commit 5e1eb3179ae8e5c6ce457da89d228c4c133a2cce
Author: Rahul Pon <theflyingrahul@gmail.com>

arm64: dts: qcom: Add HP OmniBook 5 16

This commit adds a devicetree for the HP OmniBook 5 Laptop 16-bf1xxx based
on the Qualcomm Snapdragon X2 Elite (Mahua) SoC and registers it in the
Qualcomm arm64 dts Makefile.

> diff --git a/arch/arm64/boot/dts/qcom/mahua-hp-omnibook-5-bf1xxx.dts b/ar=
ch/arm64/boot/dts/qcom/mahua-hp-omnibook-5-bf1xxx.dts
> new file mode 100644
> index 0000000000000..cd178bdd91856
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/mahua-hp-omnibook-5-bf1xxx.dts

[ ... ]

> +&tlmm {
> +	gpio-reserved-ranges =3D <4 4>,	/* EC, secure I3C */
> +			       <10 2>,	/* OOB UART */
> +			       <27 1>,	/* TZ trigger on the ThinkPad T14s */
> +			       <44 4>,	/* TPM, security SPI */
> +			       <65 1>,	/* EC reset */
> +			       <90 2>,	/* TPM on the Zenbooks */
> +			       <139 1>;	/* TZ trigger on the ThinkPad T14s */

[Severity: Low]
Should GPIOs 27, 90, 91, and 139 be reserved here?  The comments attribute
them to the ThinkPad T14s and Zenbooks, contradicting the commit message
statement that the board values come from this laptop's ACPI tables.

The sibling HP Glymur devicetrees (glymur-hp-omnibook-ultra-kg0xxx.dts and
glymur-hp-elitebook-x-g2q.dts) reserve only <4 4>, <10 2>, <44 4>, and
<65 1>.  Keeping unverified ranges from other OEMs blocks Linux from
claiming those four pins if HP uses them for peripherals.

[ ... ]

> +/* USB-A, right side */
> +&usb_2 {
> +	dr_mode =3D "host";
> +	/delete-property/ usb-role-switch;
> +
> +	status =3D "okay";
> +};
> +
> +&usb_2_hsphy {
> +	status =3D "okay";
> +};

[Severity: Medium]
Does usb_2_hsphy need a phys reference to its eUSB2 repeater?  usb_2_hsphy
is a 1.2V eUSB2 PHY, and the PMIC rail comment below notes that the USB-A
port has an undescribed repeater on LDO7_B (wired to
smb2370_l_e2_eusb2_repeater in glymur-cob.dtsi).

Without phys, m31eusb2_phy_probe() leaves phy->repeater NULL, so the driver
never configures or power-manages the repeater.  This forces vreg_l7b0 to be
pinned regulator-always-on and leaves USB2 on the USB-A port unrecoverable
if the repeater resets or loses state across suspend/resume.

> +
> +&usb_2_qmpphy {
> +	status =3D "okay";
> +};

[Severity: Medium]
Should usb_2_qmpphy drop mode-switch and orientation-switch for this fixed
USB-A host port?  Because glymur.dtsi defines both properties and an empty
usb_2_qmpphy_out endpoint, qmp_combo_probe() registers unused Type-C switch
and mux devices and keeps the PHY in QMPPHY_MODE_USB3DP.

In that mode, qmp_combo_com_init() programs DP_MODE and brings the unused DP
PHY PCS block out of reset, while drm_aux_bridge_probe() fails with -ENODEV
on the unlinked output endpoint.

Per qcom,sc8280xp-qmp-usb43dp-phy.yaml, deleting mode-switch,
orientation-switch, and port@0/endpoint and defining port@0/endpoint@1 with
data-lanes configures the PHY for QMPPHY_MODE_USB3_ONLY.

[ ... ]

> +/*
> + * PMIC rails. glymur-cob.dtsi (through mahua.dtsi) declares them and gi=
ves
> + * each only the consumers Linux describes, so a rail goes off when those
> + * idle. HP's ACPI power tables vote these for devices whose nodes do not
> + * claim them: the display (LDO1_C, LDO4_C, LDO2_F_E0, LDO3_F), NVMe
> + * (LDO3_F) and the USB-A port, whose repeater is not described (LDO7_B).
> + * They stay on while the laptop runs, as HP's firmware keeps them, and
> + * LDO2_F runs at the 0.936 V HP votes, not the common grid's 0.944 V.
> + */
> +&vreg_l1c1 {
> +	regulator-always-on;
> +};
> +
> +&vreg_l1f1 {
> +	regulator-always-on;
> +};
> +
> +&vreg_l2f0 {
> +	regulator-min-microvolt =3D <936000>;
> +	regulator-max-microvolt =3D <936000>;
> +	regulator-always-on;
> +};
> +
> +&vreg_l2f1 {
> +	regulator-always-on;
> +};
> +
> +&vreg_l3f0 {
> +	regulator-always-on;
> +};
> +
> +&vreg_l4c1 {
> +	regulator-always-on;
> +};
> +
> +&vreg_l4f1 {
> +	regulator-always-on;
> +};
> +
> +&vreg_l4h0 {
> +	regulator-always-on;
> +};
> +
> +&vreg_l7b0 {
> +	regulator-always-on;
> +};

[Severity: Medium]
Do all nine of these RPMh HPM LDOs need regulator-always-on?  Pinning them
always-on prevents runtime PM from powering down unused PCIe, USB, eDP, and
TCSR analog rails while the laptop is running, increasing idle battery drain
and masking missing consumer bindings.

Four of the nine rails (vreg_l1f1, vreg_l2f1, vreg_l4f1, and vreg_l4h0) are
not even mentioned in the comment above and already have wired dynamic
consumers in mahua.dtsi and glymur-cob.dtsi, including tcsr via
qcom_clk_ref_prepare() and the PHY drivers.

Also, the commit message mentions only the 0.936 V override on LDO2_F and
does not document forcing nine PMIC LDOs always-on.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227125433.396-=
1-theflyingrahul@gmail.com?part=3D4
