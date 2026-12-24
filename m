Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA9A606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 09:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L2XBXdvE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EEB1010FDF1;
	Thu, 24 Dec 2026 09:02:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 60CD310FDCF
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 09:02:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1188E44D82;
 Thu, 24 Dec 2026 09:02:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22CED1F000D9;
 Thu, 24 Dec 2026 09:02:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798102964;
 bh=DAzyU2w9jc0LHO8AY8ZzGhTTrxY3IfpmTpifLutjCRU=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=L2XBXdvEK/jqKAPgGcbtO+rls8MWwIsA7Iwxk6DaCChK0dONTRTlPcRNg5aanJq1b
 9zracnGrEinv3A7cNqFSCOlqm4xLtO3lbgM/KhwMRtK3XnAHnssPNXbJKWcRHRQ2Jh
 G9n5hx+feQ80g09hOz3O748EOF5bt6Rs9ohWVsO+fEtYKAPsJ4OkM4VUhKAO8qgt7o
 x2EawRI0DdxzTREhwvxhygC/9iou8ZQ5/tBb2d8vzGOj/o2Ks7YTdjyZ+Pwesc84kl
 w4kn95w0vhVldya2M8JSjxNtYiraG8zVA3urIkiY5IXp5vb7RVLNfnsaKX+HuSGLuG
 ekpmQjXxAjjVA==
Date: Thu, 24 Dec 2026 10:02:41 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Wenjie Qiao <wenjie.qiao@amlogic.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, 
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org
Subject: Re: [PATCH 3/3] dt-bindings: display: add Amlogic IVCS HDMI TX [3/3]
Message-ID: <20261224-inescapable-cobra-of-philosophy-197753@quoll>
References: <20261223-ivcs-bridge-v1-0-fafd18e39de8@amlogic.com>
 <20261223-ivcs-bridge-v1-3-fafd18e39de8@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261223-ivcs-bridge-v1-3-fafd18e39de8@amlogic.com>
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 07:52:26AM +0000, Wenjie Qiao wrote:
> Add the DT binding schema for the Amlogic IVCS HDMI transmitter found on
> the T7C, S7D and A9 SoCs.
> 
> The transmitter is composed of a TOP control block that handles interrupts
> and the HPD signal, and a CORE block that generates the TMDS output.
> Pixel data arrives from the VENC block in 4:4:4 format, and the TMDS
> signal is driven by an external HDMI PHY.
> 

All your commit subjects have some trialing stuff. Please clean up the
code before posting.

> The HPD and DDC pins are muxed through a pinctrl state named "default".
> 
> Signed-off-by: Wenjie Qiao <wenjie.qiao@amlogic.com>
> ---
>  .../bindings/display/amlogic,ivcs-hdmi-tx.yaml     | 98 ++++++++++++++++++++++
>  1 file changed, 98 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/display/amlogic,ivcs-hdmi-tx.yaml b/Documentation/devicetree/bindings/display/amlogic,ivcs-hdmi-tx.yaml
> new file mode 100644
> index 000000000000..70b3906f5f86
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/amlogic,ivcs-hdmi-tx.yaml
> @@ -0,0 +1,98 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +# Copyright 2026 Amlogic, Inc.
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/display/amlogic,ivcs-hdmi-tx.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Amlogic IVCS HDMI TX Controller
> +
> +maintainers:
> +  - Wenjie Qiao <wenjie.qiao@amlogic.com>
> +
> +description: |
> +  The Amlogic IVCS HDMI transmitter is the HDMI 2.x TX encoder embedded in
> +  the Amlogic T7C, S7D and A9 SoCs. It is composed of
> +  - A TOP control block handling the interrupts and the HPD signal
> +  - The HDMI controller CORE block generating the TMDS signal
> +
> +   ___________________________________
> +  |            HDMI TOP               |<= HPD
> +  |___________________________________|
> +  |                  |                |
> +  |    HDMI TX Core  | VPU interface  |<= VENC pixel stream
> +  |                  |________________|
> +  |___________________________________|<=> DDC
> +                    |
> +             External HDMI PHY  => TMDS
> +
> +  Pixel data arrives in "4:4:4" format from the VENC block and the VPU
> +  interface block feeds it to the HDMI TX core. The TMDS output is driven
> +  by the external HDMI PHY connected through the "hdmi" PHY.
> +
> +  The HPD and DDC pins are muxed with a pinctrl state named
> +  "default".
> +
> +  The HDMI audio output is exposed as a sound DAI connected through the
> +  port@2 graph port to the SoC audio controller.
> +
> +properties:
> +  compatible:
> +    enum:
> +      - amlogic,a9-hdmi-tx
> +
> +  reg:
> +    maxItems: 2
> +
> +  reg-names:
> +    items:
> +      - const: top
> +      - const: core
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  pinctrl-names:
> +    const: default
> +
> +  pinctrl-0:
> +    minItems: 1
> +    maxItems: 2

Why?

> +    description:
> +      HPD and DDC pin groups for the HDMI transmitter
> +
> +  "#address-cells":
> +    const: 1
> +
> +  "#size-cells":
> +    const: 0

This is some random schema :/

Best regards,
Krzysztof

