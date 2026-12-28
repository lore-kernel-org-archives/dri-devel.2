Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54FE1606A682
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 12:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lGubOYU1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BBEBD10EE9A;
	Mon, 28 Dec 2026 12:56:39 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5610310EE9B
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 12:56:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0EBBA410DD;
 Mon, 28 Dec 2026 12:56:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E31161F000DA;
 Mon, 28 Dec 2026 12:56:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798462593;
 bh=/NBLCqrkdvv7M2wL1skiYYsMKHjYRlhnGlsO8pHDi0Q=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=lGubOYU1pVCD23GH2ek+OWjGZusGvja4xCTxbhcwDFK9HIDwUK/GMA1EhQxdzcgSg
 A7+RfGrkzrAgFwDx9T+fD2n8yoA6smnTU1xuqRSj2Fn0Ozg6gZNL+sWAVg0ccn17rS
 yO2YpV4FU7yOSOAwjTfRwu/eINTT6BO3YzXnpHFi7YF5psZEDwcKjIduguRp/kEZL7
 Ikt3RU/A5Yp5A5gHldz2odABS80NSMyB5ZrpIE7QUI0ifUiYCXXveJbSCax5+p2bCj
 OSx8VHM+cEutUuVs2KGJ6Y8jgKk0qCCS0RyKnTvkkduJ/tTMyjbQB1BZvVCFbu61qa
 S5jHa7Jprag3A==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 1/6] dt-bindings: phy: Add bindings for the Amlogic
 Meson CVBS DAC
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Cheng Li <cheng.li@amlogic.com>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, mani@kernel.org, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 khilman@baylibre.com, jbrunet@baylibre.com, 
 martin.blumenstingl@googlemail.com, maarten.lankhorst@linux.intel.com, 
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261228-cvbs-community-v2-1-aae2a041b48b@amlogic.com>
References: <20261228-cvbs-community-v2-0-aae2a041b48b@amlogic.com>
 <20261228-cvbs-community-v2-1-aae2a041b48b@amlogic.com>
Date: Mon, 28 Dec 2026 13:56:30 +0100
Message-Id: <179846259035.103090.4654263661909754400.b4-reply@b4>
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-28 05:11 +0000, Cheng Li wrote:
> +examples:
> +  - |
> +    video-dac@2f4 {
> +      compatible = "amlogic,meson8-cvbs-dac", "amlogic,meson-cvbs-dac";
> +      reg = <0x2f4 0x8>;
> +
> +      #phy-cells = <0>;
> +
> +      nvmem-cells = <&cvbs_trimming>;
> +      nvmem-cell-names = "cvbs_trimming";
> +    };
> +  - |

One example is enough,

> +    video-dac@2ec {
> +      compatible = "amlogic,meson-g12a-cvbs-dac", "amlogic,meson-cvbs-dac";
> +      reg = <0x2ec 0x8>;
> +
> +      #phy-cells = <0>;
> +    };
> +  - |
> +    video-dac@82c0 {
> +      compatible = "amlogic,meson-s4-cvbs-dac", "amlogic,meson-cvbs-dac";
> +      reg = <0x82c0 0x8>;
> +
> +      #phy-cells = <0>;
> +    };
> diff --git a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
> index f3a85c67ce8a8..0285ac1dad891 100644
> --- a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
> +++ b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-sysctrl.yaml
> @@ -24,9 +24,18 @@ properties:
>    reg:
>      maxItems: 1
>  
> +  "#address-cells":
> +    const: 1
> +
> +  "#size-cells":
> +    const: 1
> +
>    clock-controller:
>      type: object
>  
> +  video-dac:


You never bothered to test your code... So this is waste of our time.

> +    $ref: /schemas/phy/amlogic,meson-cvbs-dac.yaml#
> +
>    power-controller:
>      $ref: /schemas/power/amlogic,meson-ee-pwrc.yaml
>  
> 

Missing update to the example.

-- 
Krzysztof Kozlowski <krzk@kernel.org>
