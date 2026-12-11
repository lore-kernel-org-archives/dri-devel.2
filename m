Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC065606A33A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 11:19:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hk2CdPaP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4920010E03A;
	Fri, 11 Dec 2026 11:19:11 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9AE1F10E03A
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 11:19:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BDDFD60CA0;
 Fri, 11 Dec 2026 11:19:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BA111F0093B;
 Fri, 11 Dec 2026 11:19:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796987943;
 bh=Ev5gRLOgChHAvOCVg1OYK1gDj46pBn81oyRsHiJo7lA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hk2CdPaPhnaAiqh0EP7KwgJNLdtfAV3a6Vg3Otfrc7Q4GkjNh7LHVsAKe8+w3rSKv
 dp2MoK0DFDEYOri6ijEjTZlZs6VvlcNvbS/re7UoMZuKsI4sd0oxnkXjOYSfgQBqpt
 fYRUqUbj2wZsnu++pERa0O5LsQKVCdtl71hmUzA36H2N6WKLV1qCeOWba2LUz7xIE1
 E/pXXwxCT4dscFQe6yxfdY4RQL9GqImLbzBFCGYwQVKg3CDhgNV8vK/WKS4Dt4JMAB
 KiSCrs8HKBHpnmzRaYdPFSkEaoxB1cODCg5H2LCSG3SnJrVfYQJd1VJTdyVRMbfnQH
 YZjO21ZmcB3lA==
Message-ID: <sashiko-outbox-263249@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 04/10] dt-bindings: display/msm: Document Nord MDSS
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261211-nord-drv-dt-v5-4-e33a86730caa@oss.qualcomm.com>
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
 <20261211-nord-drv-dt-v5-4-e33a86730caa@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 11:19:02 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: display/msm: non-canonical property order in Nord
  MDSS example
--

commit ed8899a33bac4cf49589fdc95ad777df561e12b8
Author: Mahadevan P <mahadevan.p@oss.qualcomm.com>

dt-bindings: display/msm: Document Nord MDSS

This commit adds a DT binding schema for the Qualcomm Nord display subsystem
(MDSS 12.1 with DPU 1499A and two DisplayPort controllers).

> diff --git a/Documentation/devicetree/bindings/display/msm/qcom,nord-mdss=
.yaml b/Documentation/devicetree/bindings/display/msm/qcom,nord-mdss.yaml
> new file mode 100644
> index 0000000000000..db4379008c58a
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/msm/qcom,nord-mdss.yaml

[ ... ]

> +    display-subsystem@ae00000 {
> +        compatible =3D "qcom,nord-mdss";
> +        reg =3D <0x0ae00000 0x1000>;
> +        reg-names =3D "mdss";
> +
> +        clocks =3D <&dispcc0 MDSS_DISP_CC_MDSS_AHB_CLK>,
> +                 <&nwgcc NW_GCC_DISP_0_HF_AXI_CLK>,
> +                 <&dispcc0 MDSS_DISP_CC_MDSS_MDP_CLK>;
> +        clock-names =3D "iface", "bus", "core";
> +
> +        iommus =3D <&apps_smmu_1 0x3e0 0x2>;
> +
> +        interconnects =3D <&mmss_noc MASTER_MDP0 QCOM_ICC_TAG_ALWAYS
> +                         &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
> +                        <&hscnoc MASTER_APPSS_PROC QCOM_ICC_TAG_ACTIVE_O=
NLY
> +                         &config_noc SLAVE_DISPLAY_CFG QCOM_ICC_TAG_ACTI=
VE_ONLY>;
> +        interconnect-names =3D "mdp0-mem", "cpu-cfg";
> +
> +        interrupts =3D <GIC_SPI 930 IRQ_TYPE_LEVEL_HIGH>;
> +        interrupt-controller;
> +        #interrupt-cells =3D <1>;
> +
> +        power-domains =3D <&dispcc0 MDSS_DISP_CC_MDSS_CORE_GDSC>;
> +        resets =3D <&dispcc0 MDSS_DISP_CC_MDSS_CORE_BCR>;
> +
> +        #address-cells =3D <1>;
> +        #size-cells =3D <1>;
> +        ranges;
> +
> +        display-controller@ae01000 {
> +            compatible =3D "qcom,nord-dpu";
> +            reg =3D <0x0ae01000 0x8f000>,
> +                  <0x0aeb0000 0x3000>;
> +            reg-names =3D "mdp", "vbif";
> +
> +            interrupt-parent =3D <&mdss>;
> +            interrupts =3D <0>;
> +
> +            clocks =3D <&nwgcc NW_GCC_DISP_0_HF_AXI_CLK>,
> +                     <&dispcc0 MDSS_DISP_CC_MDSS_AHB_CLK>,
> +                     <&dispcc0 MDSS_DISP_CC_MDSS_MDP_LUT_CLK>,
> +                     <&dispcc0 MDSS_DISP_CC_MDSS_MDP_CLK>,
> +                     <&dispcc0 MDSS_DISP_CC_MDSS_VSYNC_CLK>;
> +            clock-names =3D "nrt_bus", "iface", "lut", "core", "vsync";

[Severity: Low]
In display-controller@ae01000, should interrupt-parent and interrupts be
placed after clocks and clock-names (and before power-domains) to match the
canonical DT property order?

Similarly, in display-subsystem@ae00000, ranges is placed after standard
properties instead of immediately after reg and reg-names as expected by
Documentation/devicetree/bindings/dts-coding-style.rst and
scripts/dtc/dt-check-style.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-nord-drv-d=
t-v5-0-e33a86730caa@oss.qualcomm.com?part=3D4
