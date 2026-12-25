Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6074B606A336
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 17:47:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jmiw5OCs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A6A6B10E132;
	Fri, 25 Dec 2026 17:47:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C6B210E132;
 Fri, 25 Dec 2026 17:47:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1A77D442A8;
 Fri, 25 Dec 2026 17:47:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FC7E1F000DA;
 Fri, 25 Dec 2026 17:47:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798220835;
 bh=7PHDW6Ga85RiuwdtWeyznMRC1EnBnGaiJk8oxEKQ9jY=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=Jmiw5OCsMdd7Lfb+s/GjEVFPB2itm4rb50KdgUmGViMBBsCyN1dDFKaRNGEZiNmmA
 ae+qSwNyuFRYJ7duMjYoflu8FsfxlUU+ta0negnoKDvIz+wcKcikrUXKKlT0sMYQax
 ykRktcKK8WCynU1BeYmEMplvRVf3E2XO1dyof20oyFU5kERM4YpX2BXHclPH3OV0aB
 dn1eunC2wBloh5NxCOwUjcQoj37f0+KTOJ60+Ayy2Oo84yd7xOc648HfyQ6FKsYkjn
 hs83ufDhtqhAlZCY+KyjCsd2ZCZOE6ZbMZ+WrtmFIzSPtXPRtESuL9WsHbPyPCEtA+
 qWj5VWtlwyouA==
Date: Fri, 25 Dec 2026 18:47:12 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>, 
 Jon Hunter <jonathanh@nvidia.com>, Romain Gantois <romain.gantois@bootlin.com>,
 Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>, 
 Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>,
 Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>, 
 Yassine Oudjana <y.oudjana@protonmail.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, mfd@lists.linux.dev, linux-clk@vger.kernel.org
Subject: Re: [PATCH v16 16/70] dt-bindings: soc: qcom: cpr3: add the GFX CPR
 controllers
Message-ID: <20261225-hallowed-coua-of-force-cda7f3@quoll>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-16-34de6f321794@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261219-cpr3-gfx-v16-16-34de6f321794@oss.qualcomm.com>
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 19, 2026 at 01:11:42AM +0200, Dmitry Baryshkov wrote:
> Besides the CPU CPRh, MSM8996, MSM8996Pro, MSM8998, SDM630 and SDM660
> have a CPR controller for the GPU, which the binding cannot describe:
> it has a single register region and its own clocks and fuse layout.
> 

There is some Sashiko feedback...

> - MSM8996 and MSM8996Pro use a CPR3 controller with core, iface and
>   bus clocks. They fuse the speed bin, the fusing revision, four
>   initial voltages, the initial aging sensor difference and closed-loop
>   offsets for the SVS and Turbo fuse corners.
> - MSM8998 uses a CPR4 controller with a single clock. It has no speed
>   bin, but fuses a limitation, a force-highest-corner flag and
>   closed-loop offsets for every fuse corner.
> - On SDM630 and SDM660 the GPU has no rail of its own and runs from
>   VDD_CX through a head switch. The controller is described with CX as
>   its power domain and no vdd supply, plus the TCSR holding the GFX
>   memory accelerator selector. It fuses six fuse corners, offsets for
>   the top three, and per-corner LDO enable and LDO closed-loop enable
>   bits, since the vendor kernel closes the loop only while the GPU runs
>   from its LDO. The SDM660 controller is the SDM630 one.
> 
> The MSM8996, MSM8996Pro and MSM8998 controllers set the GFX rail
> voltage and run the closed loop, so they require the vdd supply and
> the interrupt, as well as the memory accelerator selector.
> 
> Each GFX controller provides a single power domain, so it takes no
> power domain specifier.
> 
> The TCSR holding the GFX memory accelerator selector is referenced
> as acc-syscon, as in qcom,cpr.yaml.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/soc/qcom/qcom,cpr3.yaml    | 171 ++++++++++++++++++++-
>  1 file changed, 164 insertions(+), 7 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
> index cc26bddd0b01..0c5462898a12 100644
> --- a/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
> +++ b/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
> @@ -19,12 +19,21 @@ maintainers:
>  
>  properties:
>    compatible:
> -    enum:
> -      - qcom,msm8998-cprh
> -      - qcom,sdm630-cprh
> -      - qcom,sdm660-cprh
> +    oneOf:
> +      - enum:
> +          - qcom,msm8996-cpr3-gfx
> +          - qcom,msm8996pro-cpr3-gfx
> +          - qcom,msm8998-cpr4-gfx
> +          - qcom,sdm630-cpr4-gfx
> +          - qcom,msm8998-cprh
> +          - qcom,sdm630-cprh
> +          - qcom,sdm660-cprh
> +      - items:
> +          - const: qcom,sdm660-cpr4-gfx
> +          - const: qcom,sdm630-cpr4-gfx
>  
>    reg:
> +    minItems: 1
>      items:
>        - description: Register space of the CPR controller0
>        - description: Register space of the CPR controller1
> @@ -33,14 +42,22 @@ properties:
>      maxItems: 1
>  
>    clocks:
> -    items:
> -      - description: CPR reference clock
> +    minItems: 1
> +    maxItems: 3
> +
> +  clock-names:
> +    minItems: 1
> +    maxItems: 3
>  
>    vdd-supply:
>      description: Autonomous Phase Control (APC) or other power supply
>  
>    '#power-domain-cells':
> -    const: 1

Are you changing other in-flight patch? Feels like that and instead this
should be rather combined/squashed.

> +    enum: [0, 1]
> +
> +  acc-syscon:

This must have qcom, vendor prefix.

> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description: phandle to syscon for writing ACC settings
>  
>    nvmem-cells:
>      description: Cells containing the fuse corners and revision data
> @@ -72,6 +89,146 @@ required:
>  additionalProperties: false
>  
>  allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - qcom,msm8996-cpr3-gfx
> +              - qcom,msm8996pro-cpr3-gfx
> +              - qcom,msm8998-cpr4-gfx
> +              - qcom,sdm630-cpr4-gfx
> +    then:
> +      properties:
> +        '#power-domain-cells':
> +          const: 0
> +    else:
> +      properties:
> +        '#power-domain-cells':
> +          const: 1
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - qcom,msm8996-cpr3-gfx
> +              - qcom,msm8996pro-cpr3-gfx
> +              - qcom,msm8998-cpr4-gfx
> +              - qcom,sdm630-cpr4-gfx
> +    then:
> +      properties:
> +        reg:
> +          maxItems: 1
> +    else:
> +      properties:
> +        reg:
> +          minItems: 2
> +        clocks:
> +          maxItems: 1
> +        clock-names: false
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - qcom,msm8996-cpr3-gfx
> +              - qcom,msm8996pro-cpr3-gfx
> +    then:
> +      properties:
> +        clocks:
> +          items:
> +            - description: CPR core reference clock
> +            - description: interface clock
> +            - description: bus clock
> +        clock-names:
> +          items:
> +            - const: core
> +            - const: iface
> +            - const: bus
> +        nvmem-cell-names:
> +          items:
> +            - const: cpr_speed_bin
> +            - const: cpr_fuse_revision
> +            - const: cpr_limitation
> +            - const: cpr_init_voltage1
> +            - const: cpr_init_voltage2
> +            - const: cpr_init_voltage3
> +            - const: cpr_init_voltage4
> +            - const: cpr_aging_quot_diff
> +            - const: cpr_offset_voltage2
> +            - const: cpr_offset_voltage4
> +      required:
> +        - interrupts
> +        - vdd-supply
> +        - acc-syscon
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: qcom,msm8998-cpr4-gfx
> +    then:
> +      properties:
> +        clocks:
> +          items:
> +            - description: CPR core reference clock
> +        clock-names:
> +          items:
> +            - const: core
> +        nvmem-cell-names:
> +          items:
> +            - const: cpr_fuse_revision
> +            - const: cpr_limitation
> +            - const: cpr_force_highest_corner
> +            - const: cpr_init_voltage1
> +            - const: cpr_init_voltage2
> +            - const: cpr_init_voltage3
> +            - const: cpr_init_voltage4
> +            - const: cpr_offset_voltage1
> +            - const: cpr_offset_voltage2
> +            - const: cpr_offset_voltage3
> +            - const: cpr_offset_voltage4
> +      required:
> +        - interrupts
> +        - vdd-supply
> +        - acc-syscon
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: qcom,sdm630-cpr4-gfx
> +    then:
> +      properties:
> +        clocks:
> +          items:
> +            - description: CPR core reference clock
> +        clock-names:
> +          items:
> +            - const: core
> +        vdd-supply: false
> +        power-domains:
> +          description: VDD_CX, which supplies the GPU through a head switch
> +        nvmem-cell-names:
> +          items:
> +            - const: cpr_fuse_revision
> +            - const: cpr_ldo_closed_loop_enable
> +            - const: cpr_init_voltage1
> +            - const: cpr_init_voltage2
> +            - const: cpr_init_voltage3
> +            - const: cpr_init_voltage4
> +            - const: cpr_init_voltage5
> +            - const: cpr_init_voltage6
> +            - const: cpr_offset_voltage4
> +            - const: cpr_offset_voltage5
> +            - const: cpr_offset_voltage6
> +            - const: cpr_ldo_enable1
> +            - const: cpr_ldo_enable2
> +            - const: cpr_ldo_enable3
> +            - const: cpr_ldo_enable4
> +            - const: cpr_ldo_enable5
> +            - const: cpr_ldo_enable6

nvmem cells?


Best regards,
Krzysztof

