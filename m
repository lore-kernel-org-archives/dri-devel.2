Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 001CD606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 20:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+aHc2uT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5647610ED9E;
	Tue, 15 Dec 2026 20:50:36 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3672810ED9E
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 20:50:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E447D40518;
 Tue, 15 Dec 2026 20:50:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7146B1F01564;
 Tue, 15 Dec 2026 20:50:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797367829;
 bh=RqAKfmodZJdaWqXxQBJK8SRZueFBsmLbmjAklRDMkik=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=a+aHc2uTCIPEsdqP2XtHa5tEypft5+iEoFDcO1scgDKPBMn6f4FIsBDPO/dz9Upzi
 YbJ828cOywDlqt4p5UMsRWNCFS9O1sE6nKMJiZxxAJ9PGaJ2FArAoR0EtQBHwRIjaL
 9WudY1NrsA7qF8O3ZHwe1lEYvwkgpWRUdM3rfl6taWDdxtqE9QDkOVlHiAJaElJ6YS
 KtuSsDLlI10l8DdlB/mitL1iUiOkOjFKFV+fFN8c5C8VVD+3QQK/5RkDHHj1j2pHRV
 pA0pqjhX6ZZOa8oo/tNLlGnAPnBhy90KQQ85sC6AdwXjK3bJdcGmYxpVnFT3vdOI+K
 6+BKKFwuNDBSg==
Date: Tue, 15 Dec 2026 14:50:28 -0600
From: Rob Herring <robh@kernel.org>
To: Luka Panio <lukapanio@gmail.com>
Cc: lee@kernel.org, danielt@kernel.org, jingoohan1@gmail.com,
 pavel@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 deller@gmx.de, griffin@kroah.com, junjie.cao@linux.dev,
 mitltlatltl@gmail.com, andreas@kemnade.info,
 dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org,
 devicetree@vger.kernel.org, linux-fbdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/6] dt-bindings: leds: backlight: Add Awinic AW99703
 backlight
Message-ID: <20261215205028.GA2963397-robh@kernel.org>
References: <20261205005118.884885-1-lukapanio@gmail.com>
 <20261205005118.884885-3-lukapanio@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205005118.884885-3-lukapanio@gmail.com>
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 01:51:14AM +0100, Luka Panio wrote:
> The Awinic AW99703 is a 3-channel WLED driver with an integrated boost
> converter and 11-bit brightness control over I2C, optionally combined
> with a PWM input.
> 
> Signed-off-by: Luka Panio <lukapanio@gmail.com>
> ---
>  .../leds/backlight/awinic,aw99703.yaml        | 118 ++++++++++++++++++
>  MAINTAINERS                                   |   2 +
>  2 files changed, 120 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
> 
> diff --git a/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
> new file mode 100644
> index 000000000000..a08da356542c
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
> @@ -0,0 +1,118 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/leds/backlight/awinic,aw99703.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Awinic AW99703 3-channel WLED Backlight Driver
> +
> +maintainers:
> +  - Luka Panio <lukapanio@gmail.com>
> +
> +description:
> +  The AW99703 is a 3-channel WLED driver with an integrated boost converter
> +  and 11-bit brightness control over I2C, optionally combined with a PWM
> +  input.
> +
> +allOf:
> +  - $ref: common.yaml#
> +
> +properties:
> +  compatible:
> +    const: awinic,aw99703
> +
> +  reg:
> +    maxItems: 1
> +
> +  enable-gpios:
> +    description: GPIO connected to the HWEN pin.
> +    maxItems: 1
> +
> +  vin-supply:
> +    description: Regulator supplying the VIN pin.
> +
> +  label:
> +    description:
> +      Name of the backlight device, e.g. to tell several AW99703 on one board
> +      apart.

Based on the name you used below, shouldn't there be a link from the 
panel to this node and that will tell you which device is which.

> +
> +  led-sources:
> +    description: |
> +      LED strings connected to the device:
> +        0 - LED1
> +        1 - LED2
> +        2 - LED3
> +    minItems: 1
> +    maxItems: 3

       uniqueItems: true

> +    items:
> +      maximum: 2
> +    default: [0, 1, 2]
> +
> +  led-max-microamp:
> +    description:
> +      Full-scale current of each enabled LED string. All strings share the
> +      same setting.
> +    minimum: 4800
> +    maximum: 29600
> +    multipleOf: 800
> +    default: 20000
> +
> +  awinic,ovp-microvolt:
> +    description: Boost over-voltage protection threshold.
> +    enum: [17500000, 24000000, 31000000, 38000000, 41500000]
> +    default: 38000000
> +
> +  awinic,ocp-microamp:
> +    description: Boost over-current protection threshold.
> +    enum: [900000, 1800000, 2700000, 3400000]
> +    default: 2700000
> +
> +  awinic,sw-freq-hz:
> +    description: Boost switching frequency.
> +    enum: [500000, 1000000]
> +    default: 1000000
> +
> +  awinic,inductor-nanohenry:
> +    description: Value of the boost inductor fitted on the board.
> +    $ref: /schemas/types.yaml#/definitions/uint32
> +    enum: [4700, 10000]
> +    default: 4700
> +
> +  awinic,pwm-input:
> +    description:
> +      The PWM input pin is connected and its duty cycle is combined with the
> +      brightness set over I2C.
> +    type: boolean
> +
> +  default-brightness:
> +    maximum: 2047
> +
> +  max-brightness:
> +    maximum: 2047
> +
> +required:
> +  - compatible
> +  - reg
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/gpio/gpio.h>
> +
> +    i2c {
> +        #address-cells = <1>;
> +        #size-cells = <0>;
> +
> +        backlight@36 {
> +            compatible = "awinic,aw99703";
> +            reg = <0x36>;
> +            enable-gpios = <&gpio 7 GPIO_ACTIVE_HIGH>;
> +            vin-supply = <&vreg_bl>;
> +            label = "lcd-backlight";
> +            led-sources = <0 1>;
> +            led-max-microamp = <20000>;
> +            awinic,ocp-microamp = <3400000>;
> +            awinic,inductor-nanohenry = <10000>;
> +        };
> +    };
> diff --git a/MAINTAINERS b/MAINTAINERS
> index bb36b126e531..e46fc60bc623 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -4605,7 +4605,9 @@ F:	sound/hda/codecs/side-codecs/aw88399*
>  
>  AWINIC AW99706 WLED BACKLIGHT DRIVER
>  M:	Junjie Cao <junjie.cao@linux.dev>
> +R:	Luka Panio <lukapanio@gmail.com>
>  S:	Maintained
> +F:	Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
>  F:	Documentation/devicetree/bindings/leds/backlight/awinic,aw99706.yaml
>  F:	drivers/video/backlight/aw99706.c
>  
> -- 
> 2.55.0
> 
