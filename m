Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A97F8606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 22:49:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtoqVIxx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1BF1010EB64;
	Sun, 13 Dec 2026 22:49:19 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C254A10EB64
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 22:49:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9362144174;
 Sun, 13 Dec 2026 22:49:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 953EF1F00936;
 Sun, 13 Dec 2026 22:49:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797202152;
 bh=gRk2TnxKVLnQO1mZd5opIJY6G5T74xVR/xxV5DkCMKE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=HtoqVIxxj1Pfn/tBcwsf28x4Wx99dhpOJu/z5i30jz4T8fh+f0ZhZerScflmP1VbH
 UiWurvdfDvhAgQlo1HrA5n4R5LdNOcFhBuaQGyZd8E/vInRx9wUMlOwutNvCS5FKx/
 g2GAoIzwBD47fBHaf/tSJ+JfztBGM092Rzk8pS9xUzkBI5vpUyhk3pUMO/WWxSNQjw
 ZcYLY/8i3yeO3IH/vRto+Xdj4F2+TQ7Iaa/LQqsSLEn3kb6qKIft+psPU2neCavwwv
 NYpcpJj/HOLWS74iJtsu6eaKWzZ/a861iPQduQZ555PiyKBoFLM3NDCoENwL6MMBTD
 iE0dP4MowvjjA==
Message-ID: <sashiko-outbox-267377@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/3] arm64: dts: qcom: reparent the DSI link clocks
 at runtime
To: "Yong Zhang" <zy349931@163.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213223643.15250-3-zy349931@163.com>
References: <20261213223643.15250-1-zy349931@163.com>
 <20261213223643.15250-3-zy349931@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:49:09 +0000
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

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: qcom: runtime DSI reparenting ordered before
  dispcc-sm8550 clk fix
- [Medium] arm64: dts: qcom: DSI clock updates violate
  dsi-controller-main.yaml schema
- [Medium] arm64: dts: qcom: dropping assigned-clock-parents breaks DT
  ABI compatibility
--

commit d466eb7313c834629dd6a427705e5947ba939088
Author: Yong Zhang <zy349931@163.com>

arm64: dts: qcom: reparent the DSI link clocks at runtime

This commit drops assigned-clocks and assigned-clock-parents from the DSI
nodes of sar2130p, sm8550, sm8650, and sm8650-ayaneo-pocket-s2, and passes
the DSI PHY PLL and DISPCC RCG source clocks to the DSI host for runtime
reparenting.

> diff --git a/arch/arm64/boot/dts/qcom/sar2130p.dtsi b/arch/arm64/boot/dts=
/qcom/sar2130p.dtsi
> index cc4077005e666..60f99ae21b82c 100644
> --- a/arch/arm64/boot/dts/qcom/sar2130p.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sar2130p.dtsi
> @@ -2228,20 +2228,24 @@ mdss_dsi0: dsi@ae94000 {
>  					 <&dispcc DISP_CC_MDSS_PCLK0_CLK>,
>  					 <&dispcc DISP_CC_MDSS_ESC0_CLK>,
>  					 <&dispcc DISP_CC_MDSS_AHB_CLK>,
> -					 <&gcc GCC_DISP_HF_AXI_CLK>;
> +					 <&gcc GCC_DISP_HF_AXI_CLK>,
> +					 <&mdss_dsi0_phy DSI_PIXEL_PLL_CLK>,
> +					 <&mdss_dsi0_phy DSI_BYTE_PLL_CLK>,
> +					 <&dispcc DISP_CC_MDSS_BYTE0_CLK_SRC>,
> +					 <&dispcc DISP_CC_MDSS_PCLK0_CLK_SRC>;
>  				clock-names =3D "byte",
>  					      "byte_intf",
>  					      "pixel",
>  					      "core",
>  					      "iface",
> -					      "bus";
> +					      "bus",
> +					      "dsi_pll_pixel",
> +					      "dsi_pll_byte",
> +					      "byte_src",
> +					      "pixel_src";
> =20
>  				power-domains =3D <&rpmhpd RPMHPD_MMCX>;
> =20
> -				assigned-clocks =3D <&dispcc DISP_CC_MDSS_BYTE0_CLK_SRC>,
> -						  <&dispcc DISP_CC_MDSS_PCLK0_CLK_SRC>;
> -				assigned-clock-parents =3D <&mdss_dsi0_phy DSI_BYTE_PLL_CLK>,
> -							 <&mdss_dsi0_phy DSI_PIXEL_PLL_CLK>;

[Severity: Medium]
Does this violate the dsi-controller-main.yaml binding?

Documentation/devicetree/bindings/display/msm/dsi-controller-main.yaml limi=
ts
qcom,sar2130p-dsi-ctrl, qcom,sm8550-dsi-ctrl, and qcom,sm8650-dsi-ctrl to s=
ix
clocks and requires assigned-clocks and assigned-clock-parents.

Because neither this patch nor the rest of the series updates the binding or
the SoC MDSS examples, make dtbs_check will fail for every board built from
sar2130p.dtsi, sm8550.dtsi, or sm8650.dtsi.

[ ... ]

> diff --git a/arch/arm64/boot/dts/qcom/sm8550.dtsi b/arch/arm64/boot/dts/q=
com/sm8550.dtsi
> index 03f6d40edea71..0b4d3abd67b59 100644
> --- a/arch/arm64/boot/dts/qcom/sm8550.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8550.dtsi
> @@ -4294,20 +4294,24 @@ mdss_dsi0: dsi@ae94000 {
>  					 <&dispcc DISP_CC_MDSS_PCLK0_CLK>,
>  					 <&dispcc DISP_CC_MDSS_ESC0_CLK>,
>  					 <&dispcc DISP_CC_MDSS_AHB_CLK>,
> -					 <&gcc GCC_DISP_HF_AXI_CLK>;
> +					 <&gcc GCC_DISP_HF_AXI_CLK>,
> +					 <&mdss_dsi0_phy DSI_PIXEL_PLL_CLK>,
> +					 <&mdss_dsi0_phy DSI_BYTE_PLL_CLK>,
> +					 <&dispcc DISP_CC_MDSS_BYTE0_CLK_SRC>,
> +					 <&dispcc DISP_CC_MDSS_PCLK0_CLK_SRC>;
>  				clock-names =3D "byte",
>  					      "byte_intf",
>  					      "pixel",
>  					      "core",
>  					      "iface",
> -					      "bus";
> +					      "bus",
> +					      "dsi_pll_pixel",
> +					      "dsi_pll_byte",
> +					      "byte_src",
> +					      "pixel_src";

[Severity: Medium]
Can switching to runtime reparenting here break display bring-up before the
dispcc-sm8550 clock driver change is applied?

During bring-up, dsi_7nm_phy_enable() leaves the PLL in reset and
msm_dsi_host_power_on() runs dsi_link_clk_set_rate_6g() while prepare_count
is zero.  At this commit, the byte and pixel RCGs in dispcc-sm8550.c lack
CLK_OPS_PARENT_ENABLE, so __clk_set_parent_before() never enables the PLL.

As a result, clk_rcg2_set_parent() -> update_config() times out with a
warning and returns -EBUSY, aborting msm_dsi_host_power_on() on sar2130p,
sm8550, and sm8650.  The commit message also states that reparenting happens
after the PLLs are enabled, which is not yet true at this commit.

The missing flags are added later in this series by commit "clk: qcom:
dispcc-sm8550: enable byte/pixel RCG parents".  Ordering that clock patch
before this DTS change would preserve bisectability and avoid breakage if t=
he
clk and DTS trees are merged separately.

> =20
>  				power-domains =3D <&rpmhpd RPMHPD_MMCX>;
> =20
> -				assigned-clocks =3D <&dispcc DISP_CC_MDSS_BYTE0_CLK_SRC>,
> -						  <&dispcc DISP_CC_MDSS_PCLK0_CLK_SRC>;
> -				assigned-clock-parents =3D <&mdss_dsi0_phy DSI_BYTE_PLL_CLK>,
> -							 <&mdss_dsi0_phy DSI_PIXEL_PLL_CLK>;

[Severity: Medium]
Won't dropping assigned-clocks and assigned-clock-parents break DT ABI
compatibility with older kernels?

Kernels before commit "drm/msm/dsi: reparent the DISPCC link clocks at
runtime" do not parse the four new clocks or call clk_set_parent() for these
hosts.  With these updated DTBs, the DISPCC RCGs stay stuck on BI_TCXO and
display bring-up fails whenever the bootloader has not already parented the=
m.

This also affects the bonded dual-DSI slave setup in
sm8650-ayaneo-pocket-s2.dts, and the ABI break is not mentioned or justified
in the commit message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213223643.1525=
0-1-zy349931@163.com?part=3D2
