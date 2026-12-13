Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC92D606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 20:46:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JH14970t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1F9A610F273;
	Sun, 13 Dec 2026 20:46:16 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A4A3A10F27F
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 20:46:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2719C618A1;
 Sun, 13 Dec 2026 20:46:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94B6C1F01563;
 Sun, 13 Dec 2026 20:45:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797194759;
 bh=uByDft4V5TpU5lU5CN/nvXXI7tvaHs0H1mYXDMmsNYI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=JH14970tXujqAafqWm+E5JFYoD4kixyQ2PNe434bHmQ2+nFu+/RjgIpMm6ihIB5Mn
 3C8k3Ai72q8FUnsbGArWjvTCgjuLxqrUqx+zLpq4NkxJLErpCWqlB09KIAfjaL+0y7
 P+fBPcKuQ1kKSttn0ux2ZXlM3uUydtP/HlRR5MTOp3Pou3ZnQI8QcGmTPwyAGa+VYw
 /rhb+575iArdoCbKXFiOFBti5rYinWvawagxu9dmjOka5bTcXyxK51PtnhXYhyhkOI
 y+jCO3wX5V9MXqbxh1k7u9Z+ig5JfVfhLCTf4nIOq8/5ZXB3IfXMH86V96F3//wHlk
 8fsYSDjKyDv9g==
Message-ID: <sashiko-outbox-267241@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dt-bindings: display/msm: dsi-controller: allow runtime
 reparenting
To: "Yong Zhang" <zy349931@163.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261213203345.26526-1-zy349931@163.com>
References: <20261213203345.26526-1-zy349931@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 20:45:59 +0000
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
- [Medium] dt-bindings: display/msm: requiring 10 clocks breaks ABI and
  dt checks
- [Low] dt-bindings: display/msm: commit message contradicts msm DSI
  driver
- [Low] dt-bindings: display/msm: stale assigned-clocks description in
  schema
--

commit 85c94bacd7f01ea1ac7f3fee8a58dda6332c74df
Author: Yong Zhang <zy349931@163.com>

dt-bindings: display/msm: dsi-controller: allow runtime reparenting

This commit moves the sar2130p, sm8550, and sm8650 DSI controller
compatibles in dsi-controller-main.yaml out of the six-clock branch into a
new ten-clock branch that no longer requires assigned-clocks and
assigned-clock-parents.

> The DSI hosts on sm8550, sm8650 and sar2130p take the PHY PLL clocks and
> the DISPCC byte and pixel source clocks now, and reparent the source
> clocks themselves after the PHY has been enabled.

[Severity: Low]
Is this description accurate for the current msm DSI driver?

In drivers/gpu/drm/msm/dsi/dsi_cfg.c, MSM_DSI_6G_VER_MINOR_V2_7_0 (sm8550
and sar2130p) and MSM_DSI_6G_VER_MINOR_V2_8_0 (sm8650) still use
msm_dsi_6g_v2_host_ops rather than msm_dsi_6g_v2_9_host_ops.

Its dsi_clk_init_6g_v2() never requests byte_src, pixel_src, dsi_pll_byte,
or dsi_pll_pixel, and its rate callback never calls clk_set_parent().  A
DTB that drops assigned-clocks and assigned-clock-parents will leave the
DISPCC source clocks unparented on this kernel and older ones.

> diff --git a/Documentation/devicetree/bindings/display/msm/dsi-controller=
-main.yaml b/Documentation/devicetree/bindings/display/msm/dsi-controller-m=
ain.yaml
> index e01569eb35d3b..c2ec16f007f05 100644
> --- a/Documentation/devicetree/bindings/display/msm/dsi-controller-main.y=
aml
> +++ b/Documentation/devicetree/bindings/display/msm/dsi-controller-main.y=
aml
> @@ -350,7 +350,6 @@ allOf:
>                - qcom,milos-dsi-ctrl
>                - qcom,msm8998-dsi-ctrl
>                - qcom,sa8775p-dsi-ctrl
> -              - qcom,sar2130p-dsi-ctrl
>                - qcom,sc7180-dsi-ctrl
>                - qcom,sc7280-dsi-ctrl
>                - qcom,sc8180x-dsi-ctrl
> @@ -366,8 +365,6 @@ allOf:
>                - qcom,sm8250-dsi-ctrl
>                - qcom,sm8350-dsi-ctrl
>                - qcom,sm8450-dsi-ctrl
> -              - qcom,sm8550-dsi-ctrl
> -              - qcom,sm8650-dsi-ctrl
>      then:
>        properties:
>          clocks:
> @@ -385,6 +382,32 @@ allOf:
>          - assigned-clocks
>          - assigned-clock-parents
> =20
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - qcom,sar2130p-dsi-ctrl
> +              - qcom,sm8550-dsi-ctrl
> +              - qcom,sm8650-dsi-ctrl
> +    then:
> +      properties:
> +        clocks:
> +          minItems: 10
> +          maxItems: 10

[Severity: Medium]
Does unconditionally requiring 10 clocks break DT ABI backward
compatibility for sar2130p, sm8550, and sm8650?

Existing DTBs and in-tree DTSIs (sm8550.dtsi, sm8650.dtsi, sar2130p.dtsi)
provide six clocks, as do the example DSI nodes in qcom,sm8550-mdss.yaml,
qcom,sm8650-mdss.yaml, and qcom,sar2130p-mdss.yaml.  Tightening minItems to
10 breaks both make dt_binding_check and make dtbs_check.

Using oneOf in this then block to accept either the legacy six-clock form
(requiring assigned-clocks and assigned-clock-parents) or the ten-clock
form would preserve compatibility.

> +        clock-names:
> +          items:
> +            - const: byte
> +            - const: byte_intf
> +            - const: pixel
> +            - const: core
> +            - const: iface
> +            - const: bus
> +            - const: dsi_pll_pixel
> +            - const: dsi_pll_byte
> +            - const: byte_src
> +            - const: pixel_src

[Severity: Low]
Should properties.assigned-clocks.description in dsi-controller-main.yaml
also be updated?  It still says "For DSI on SM8650 and older", which
contradicts moving sar2130p, sm8550, and sm8650 out of the
assigned-clocks-requiring branch.

In addition, this ten-clock branch does not disallow assigned-clock-parents
when using runtime reparenting, which would reparent the DISPCC source
clocks to the disabled PHY PLL at probe time.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213203345.2652=
6-1-zy349931@163.com?part=3D1
