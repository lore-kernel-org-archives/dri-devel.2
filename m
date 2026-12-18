Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7191C606A33B
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:24:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NqILzv6d
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE10C1136C3;
	Fri, 18 Dec 2026 13:24:38 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 00A591136D6
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:24:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 957DF43903;
 Fri, 18 Dec 2026 13:24:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 417861F000DB;
 Fri, 18 Dec 2026 13:24:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797600272;
 bh=qbwLwxh9PCNxcR3qOkt+/bj1h7C21C5SsfQbDg2x/1A=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=NqILzv6dO9e4OYXqY0g21XWbzvDsApe3inmrcr2r/T0eI8GHLv9sTRXJSotof3wSt
 xcYcCYRC8G6d4XfbV8Szp1RpGi3+Sa5/3oWlQ0Gl5GVAJE0DV6VhMAJWJEFUX0mjL0
 OwCuQiV3JslayrnQ/7MOEh04jwaXck1H3TgZ1X45URvlcIwq5yVp9EO+F8azMD4/gS
 rP+H7q3LKEFtCYSGvm9AiMBqA9UzcJrQf4vD3B09QgPP/0k5Tr6n+lc5jfscaPxe1s
 s1DRg/mWZ8EuVVv6dxDwQzN9vJVA0F0EqjhBnObWNjSPExpVGFvKxOCtRHLRrQMNNa
 7BNPqs8IqrBPg==
Message-ID: <sashiko-outbox-277767@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 04/10] dt-bindings: display/msm: Document Nord MDSS
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261218-nord-drv-dt-v7-4-4c8863a69d98@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
 <20261218-nord-drv-dt-v7-4-4c8863a69d98@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 13:24:29 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: display/msm: non-canonical property order in Nord
  MDSS example
--

commit c17deb5e0569414b723c9dfdefc02c27d0b7b1d8
Author: Mahadevan P <mahadevan.p@oss.qualcomm.com>

dt-bindings: display/msm: Document Nord MDSS

This commit adds a Device Tree binding schema for the Qualcomm Nord MDSS 12=
.1
display subsystem, covering the MDSS wrapper, DPU, and two DisplayPort
controllers.

> diff --git a/Documentation/devicetree/bindings/display/msm/qcom,nord-mdss=
.yaml b/Documentation/devicetree/bindings/display/msm/qcom,nord-mdss.yaml
> new file mode 100644
> index 0000000000000..db4379008c58a
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/msm/qcom,nord-mdss.yaml
> @@ -0,0 +1,409 @@

[ ... ]

> +    display-subsystem@ae00000 {
> +        compatible =3D "qcom,nord-mdss";
> +        reg =3D <0x0ae00000 0x1000>;
> +        reg-names =3D "mdss";

[ ... ]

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
> +
> +            assigned-clocks =3D <&dispcc0 MDSS_DISP_CC_MDSS_VSYNC_CLK>;
> +            assigned-clock-rates =3D <19200000>;
> +
> +            operating-points-v2 =3D <&mdp_opp_table>;
> +            power-domains =3D <&rpmhpd RPMHPD_MMCX>;

[Severity: Low]
Should interrupt-parent and interrupts in display-controller@ae01000 move
after clocks and clock-names (and assigned-clocks/assigned-clock-rates),
before power-domains?  Canonical DT property ordering puts interrupts after
clocks, matching the parent node and the sibling displayport-controller
nodes.

In display-subsystem@ae00000, ranges should also move immediately after reg
and reg-names per Documentation/devicetree/bindings/dts-coding-style.rst and
scripts/dtc/dt-check-style.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-nord-drv-d=
t-v7-0-4c8863a69d98@oss.qualcomm.com?part=3D4
