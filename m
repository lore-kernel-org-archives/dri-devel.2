Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2B05606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:08:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AsSpYEy/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4493410EA6F;
	Mon,  7 Dec 2026 19:08:07 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 35C3F10EA6F
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 19:08:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CD91543B74;
 Mon,  7 Dec 2026 19:08:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FFEB1F0093B;
 Mon,  7 Dec 2026 19:08:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796670480;
 bh=B+10zirDQp0GUlrXNOBQ51ulzQ+8dwh6Ys/J8n4YE14=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=AsSpYEy/2ryBvo9oyAx909InntnnWhMS/CcqgyyKkygFVrDbqUkXquCVyW2nXL3y0
 5mpLrLTHpb0cgnZoY6GNBofkFQUkbTp58SOTBUEHwsG97/s+W2Mb0ISVy+fh7owQ3u
 6lAedBu/fh3cCLCk0Bkhkb2YF+0rShtAKWaq/2e8FegMvlQMAmDnJn60b9/leTzaFz
 cOp+ZvA1lEbnNhKciW8LwMV9EFO5Oi8m1f7gjdvMiE8HmpHXz3BFy/uCp7/mIReCZw
 bwiQ1sYbB3I1WQSgwyXrrcI082RYJlv71QFPPSAa3NFoM0ejELoSnlZChIXb5rjF8+
 zCFNhOj9Z5YhQ==
Date: Mon, 7 Dec 2026 13:07:58 -0600
From: Rob Herring <robh@kernel.org>
To: Jernej Skrabec <jernej.skrabec@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 mripard@kernel.org, maarten.lankhorst@linux.intel.com,
 tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
 p.zabel@pengutronix.de, krzk+dt@kernel.org, conor+dt@kernel.org,
 Andre Przywara <andre.przywara@arm.com>,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 02/11] dt-bindings: display: Add H616 display engine
 compatibles
Message-ID: <20261207190758.GA2470288-robh@kernel.org>
References: <20261126214433.3562326-1-jernej.skrabec@gmail.com>
 <20261126214433.3562326-3-jernej.skrabec@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126214433.3562326-3-jernej.skrabec@gmail.com>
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

On Thu, Nov 26, 2026 at 10:44:24PM +0100, Jernej Skrabec wrote:
> Allwinner H616 contains a display engine 3.3. It features two mixers and
> four TCONs (2x LCD, 2x TV). Supported outputs are LCD, LVDS, HDMI and
> CVBS.
> 
> Signed-off-by: Jernej Skrabec <jernej.skrabec@gmail.com>
> ---
>  .../bus/allwinner,sun50i-a64-de2.yaml         | 20 ++++++++++-
>  .../allwinner,sun4i-a10-display-engine.yaml   |  4 ++-
>  .../display/allwinner,sun4i-a10-tcon.yaml     |  7 ++++
>  .../display/allwinner,sun8i-a83t-dw-hdmi.yaml |  4 +++
>  .../allwinner,sun8i-a83t-hdmi-phy.yaml        |  1 +
>  .../display/allwinner,sun8i-r40-tcon-top.yaml | 33 +++++++++++++++++++
>  6 files changed, 67 insertions(+), 2 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/bus/allwinner,sun50i-a64-de2.yaml b/Documentation/devicetree/bindings/bus/allwinner,sun50i-a64-de2.yaml
> index 232252e8825e..18ec57448edd 100644
> --- a/Documentation/devicetree/bindings/bus/allwinner,sun50i-a64-de2.yaml
> +++ b/Documentation/devicetree/bindings/bus/allwinner,sun50i-a64-de2.yaml
> @@ -26,6 +26,9 @@ properties:
>        - items:
>            - const: allwinner,sun50i-h6-de3
>            - const: allwinner,sun50i-a64-de2
> +      - items:
> +          - const: allwinner,sun50i-h616-de33
> +          - const: allwinner,sun50i-a64-de2
>  
>    reg:
>      maxItems: 1
> @@ -49,11 +52,26 @@ patternProperties:
>      additionalProperties: true
>      properties:
>        reg:
> -        maxItems: 1
> +        minItems: 1
> +        maxItems: 2

This should just be dropped because the schema for the node should 
define how many items.

>      required:
>        - reg

This actually needs 'compatible' as required so we can be sure a schema 
is applied for it (or we get an undocumented compatible warning).

>  
> +allOf:
> +  - if:
> +      not:
> +        properties:
> +          compatible:
> +            contains:
> +              const: allwinner,sun50i-h616-de33
> +    then:
> +      patternProperties:
> +        "@[0-9a-f]+$":
> +          properties:
> +            reg:
> +              maxItems: 1

And then this if/then isn't needed.

Rob
