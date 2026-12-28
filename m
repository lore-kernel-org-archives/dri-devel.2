Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DD7C606A689
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 14:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PrG0i8Mk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 93FC310E627;
	Mon, 28 Dec 2026 14:38:15 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3158810E545;
 Mon, 28 Dec 2026 14:37:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DA12241790;
 Mon, 28 Dec 2026 14:37:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E72C1F000D9;
 Mon, 28 Dec 2026 14:37:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798468658;
 bh=wgr7SHDp+4byBF79PCwfRlBGdJvu1DlRKfU6fqUGRxs=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=PrG0i8Mkr3NBVVpFKFTc6Oa5XoJmWUPSg8oYsLlh4Y1190UpmdGC/VDNEuWvyT/03
 gtfsrVOUR0SFYsHlEtDSakBkcLC2ii41ZKdXNJunHfVXb+27JIw/FRCE1DVyxCNXKT
 JBsmFfTMmBsu4eOCLfftgvrTGSG0Bd51qgnZSoobwHfL4Q6EzeYP0ZmspPDuPO9s1X
 TIXWjRdPXDAZOvc2Wvd3F354JVwRf+3H7JXd9s91QYZElgcNv61TttDzJrtd/cP+5I
 r+BLO6AL3N/5164kDjn3eLeG2Qkst+QQg5ubFGVUEjAIRGvJmRn2dgnGpFFZIPSYwF
 taL9iwAswfLxw==
Date: Mon, 28 Dec 2026 08:37:37 -0600
From: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/9] dt-bindings: display/msm: hdmi: Add Eliza HDMI TX
Message-ID: <20261228143737.GA3947611-robh@kernel.org>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
 <20261221-drm-msm-hdmi-eliza-v3-1-cc003c7f5175@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-1-cc003c7f5175@oss.qualcomm.com>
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 03:03:26PM +0100, Krzysztof Kozlowski wrote:
> Qualcomm Eliza SoC comes with HDMI IP block, built on top of one
> previously present in MSM8998.  There are just a few differences in
> hardware, mostly about handling clock reparenting, but more notable the
> old binding looked incomplete, thus devices could not be considered
> compatible.  The QFPROM MMIO space is not really part of HDMI, thus do
> not include it in the new device support.
> 
> Document also VDD IO supply, which is providing power to external 5V
> elements, like HPD pull ups.  This is not a suuply for internal HDMI
> elements, thus it is valid for older variants as well.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/display/msm/hdmi.yaml      |  67 ++++++++++++-
>  .../bindings/display/msm/qcom,eliza-mdss.yaml      | 109 ++++++++++++++++++++-
>  2 files changed, 171 insertions(+), 5 deletions(-)

[...]

> diff --git a/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml
> index bd4ba91a171f..df2e8143fc1b 100644
> --- a/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml
> +++ b/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml
> @@ -63,13 +63,22 @@ patternProperties:
>          contains:
>            const: qcom,eliza-dsi-ctrl
>  
> +  "^hdmi@[0-9a-f]+$":
> +    type: object
> +    additionalProperties: true

blank line

> +    properties:
> +      compatible:
> +        const: qcom,eliza-hdmi-tx
> +

required: [ compatible ]


>    "^phy@[0-9a-f]+$":
>      type: object
>      additionalProperties: true

blank line

>      properties:
>        compatible:
>          contains:
> -          const: qcom,eliza-dsi-phy-4nm
> +          enum:
> +            - qcom,eliza-dsi-phy-4nm
> +            - qcom,eliza-hdmi-phy
