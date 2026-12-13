Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B9D1606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 08:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q4bSLlwV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7DF1210E363;
	Sun, 13 Dec 2026 08:49:28 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A638110E363
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 08:49:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DA657618C7;
 Sun, 13 Dec 2026 08:49:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 556771F01562;
 Sun, 13 Dec 2026 08:49:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797151760;
 bh=ct7BgRpOM+bgrJ1VPU4xE/UriSpeWVOXhK2mcfA3H5M=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Q4bSLlwV5f2wVY3Q9hpN6R+mZMdGhqmgKE9sAQTaOHSSXuzSk6ag95zF9HQ6J0HkJ
 P3+JfY2eezbVPZsP10qYVya03poQLq1umRb5UIX9ktY1l7y8AhOEf+O02qiw8RUrMs
 zwdxpWBbH6zFzpmOYnBowH3BnD2HyLOFejtIy2++v/fQEDZr80j8v79pGEV3Fwj37Q
 VWpR4SPNCWMmsGNDmOkv70vSpDjC4tmFLo8gKBNc15VnAtMZAE42vp4vMbezOw7Izg
 CwfNDt2dwD50YkUCsTEpJ37XXl0kpkPbV4Ly2Sj60Iw+X26YJL/4sdDMQCEd9Z1k5I
 VSOgbe2OEo5pA==
Message-ID: <sashiko-outbox-266480@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/7] dt-bindings: media: Add the MediaTek MT6983 video
 decoder engines
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261213-aries-vcp-v1-2-29d691be3039@yahoo.com>
References: <20261213-aries-vcp-v1-0-29d691be3039@yahoo.com>
 <20261213-aries-vcp-v1-2-29d691be3039@yahoo.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 08:49:19 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Low] dt-bindings: interrupts ordered before clocks in properties and
  required
- [Low] dt-bindings: standalone mediatek,mt6983-vdec schema omits
  examples section
- [Low] dt-bindings: allOf else branch fails to forbid mediatek,larb on
  vdec-lat
- [Low] dt-bindings: drop redundant maxItems: 1 assigned-clocks
  properties
- [Low] dt-bindings: split divergent vdec-core and vdec-lat into
  separate schemas
--

commit 5359d89c2205ed43673421f3323a7fde26fc94aa
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

dt-bindings: media: Add the MediaTek MT6983 video decoder engines

This commit adds a Device Tree binding schema for the MediaTek MT6983 video
decoder core and latency engines.

> diff --git a/Documentation/devicetree/bindings/media/mediatek,mt6983-vdec=
.yaml b/Documentation/devicetree/bindings/media/mediatek,mt6983-vdec.yaml
> new file mode 100644
> index 0000000000000..b421a24b65fd2
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/mediatek,mt6983-vdec.yaml
> @@ -0,0 +1,102 @@

[ ... ]

> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    minItems: 3
> +    maxItems: 3

[Severity: Low]
Should clocks be ordered before interrupts here, and in the required list
below?  DT binding convention places clocks before interrupts and
power-domains after interrupts.

> +
> +  assigned-clocks:
> +    maxItems: 1
> +
> +  assigned-clock-parents:
> +    maxItems: 1

[Severity: Low]
Can assigned-clocks and assigned-clock-parents be dropped from properties?
Generic dtschema clock/clock.yaml already permits them on any node with
clocks, and capping them at maxItems: 1 artificially prevents assigning more
than one of the three engine clocks.

[ ... ]

> +  mediatek,larb:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description: SMI local arbiter that supplies the decoder core.

[Severity: Low]
Does the else branch for mediatek,mt6983-vdec-lat need mediatek,larb: false?
Because mediatek,larb is declared in top-level properties,
additionalProperties: false does not reject this core-only property on
vdec-lat nodes.

[ ... ]

> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          const: mediatek,mt6983-vdec-core
> +    then:
> +      required:
> +        - mediatek,larb
> +      properties:
> +        reg:
> +          maxItems: 1
> +        reg-names:
> +          maxItems: 1
> +        clocks:
> +          items:
> +            - description: Decoder clock
> +            - description: Active decoder clock
> +            - description: Core engine clock
> +        iommus:
> +          minItems: 11
> +    else:
> +      properties:
> +        reg:
> +          minItems: 2
> +        reg-names:
> +          minItems: 2
> +        clocks:
> +          items:
> +            - description: Decoder clock
> +            - description: Latency subsystem clock
> +            - description: Latency engine clock
> +        iommus:
> +          maxItems: 9

[Severity: Low]
Would it be cleaner to split mediatek,mt6983-vdec-core and
mediatek,mt6983-vdec-lat into separate schema files?  Five of the seven
hardware properties (reg, reg-names, clocks, iommus, and mediatek,larb)
differ between the two engines, forcing imprecise top-level ranges such as
9 to 11 iommus (when 10 is invalid for both) and a large allOf override
block.

> +
> +additionalProperties: false

[Severity: Low]
Should this standalone binding include an examples section?  Without one,
dt_binding_check does not validate any concrete DTS node against this schema
or its allOf conditionals.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-vcp-=
v1-0-29d691be3039@yahoo.com?part=3D2
