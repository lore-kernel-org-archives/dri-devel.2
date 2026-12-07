Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F9BD606A32D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 15:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lPRSdQYg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C94A710E5CD;
	Mon,  7 Dec 2026 15:37:58 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3A18910F417
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 15:37:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9969A62291;
 Mon,  7 Dec 2026 15:37:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 198071F00936;
 Mon,  7 Dec 2026 15:37:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796657871;
 bh=4BmUQUgTjjsZWRkFAI6Zg3Hl1Iid38M6x4PFksEEebo=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=lPRSdQYgH3BK15lDoC0smjbwaOvJFNjhTjPVxHj8RgPwLU6KwjhvQniPmm398X5Vj
 1tDX3Rfa3Zua8QVMi/+E6pzfCY+T/KhQKWL+51rc2gwCNh1LZ02u3jxBpBWyZqXEFE
 0gfsEtEexramRvxcQVUOsYNxNwFRSy/GSrozfs6tiZ8W1sun4afjwfGjntY8jEBlil
 9J6L3ueojymDuTtteJ643MKUJFEyrCTJogXb1lp32qooZdBKkXQpOcrPnTDVU/v/+I
 6iD55FBC7poDKWO7cO6vM+wjjx83OUH6YPRlq1XwraPVTPwuS+Ox82KrgFlAWta6qe
 Wt3rp/N0p4bhw==
Date: Mon, 7 Dec 2026 09:37:49 -0600
From: Rob Herring <robh@kernel.org>
To: Svyatoslav Ryhel <clamor95@gmail.com>
Cc: Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>,
 Sowjanya Komatineni <skomatineni@nvidia.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Mikko Perttunen <mperttunen@nvidia.com>,
 Hans Verkuil <hverkuil+cisco@kernel.org>,
 linux-media@vger.kernel.org, linux-tegra@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH v2 4/7] dt-bindings: display: tegra: Document Tegra114 CSI
Message-ID: <20261207153749.GA474919-robh@kernel.org>
References: <20261125112613.237333-1-clamor95@gmail.com>
 <20261125112613.237333-5-clamor95@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125112613.237333-5-clamor95@gmail.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 01:26:10PM +0200, Svyatoslav Ryhel wrote:
> Add a separate compatible string for the Tegra114 CSI, as it has a
> different programming model, uses three additional clocks, and does not
> contain MIPI calibration logic.
> 
> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> ---
>  .../display/tegra/nvidia,tegra20-csi.yaml     | 37 ++++++++++++++++---
>  1 file changed, 32 insertions(+), 5 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-csi.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-csi.yaml
> index a1aea9590769f..6296f3ab1d0ce 100644
> --- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-csi.yaml
> +++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-csi.yaml
> @@ -14,6 +14,7 @@ properties:
>      enum:
>        - nvidia,tegra20-csi
>        - nvidia,tegra30-csi
> +      - nvidia,tegra114-csi
>  
>    reg:
>      maxItems: 1
> @@ -24,12 +25,12 @@ properties:
>        - description: module clock
>        - description: PAD A clock
>        - description: PAD B clock
> +      - description: A/B lanes clock
> +      - description: C/D lanes clock
> +      - description: E lane clock
>  
>    clock-names:
> -    items:
> -      - const: csi
> -      - const: csia-pad
> -      - const: csib-pad
> +    minItems: 3
>  
>    avdd-dsi-csi-supply:
>      description: DSI/CSI power supply. Must supply 1.2 V.
> @@ -121,9 +122,35 @@ allOf:
>        properties:
>          clocks:
>            minItems: 3
> +          maxItems: 3
>  
>          clock-names:
> -          minItems: 3
> +          items:
> +            - const: csi
> +            - const: csia-pad
> +            - const: csib-pad
> +
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            enum:
> +              - nvidia,tegra114-csi
> +    then:
> +      properties:
> +        "#nvidia,mipi-calibrate-cells": false
> +
> +        clocks:
> +          minItems: 6
> +
> +        clock-names:
> +          items:
> +            - const: csi
> +            - const: csia-pad
> +            - const: csib-pad
> +            - const: cilab
> +            - const: cilcd
> +            - const: cile

Keep the names defined in the top-level and just limit the number of 
entries in the if/then schemas.

Rob
