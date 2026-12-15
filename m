Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C44606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 17:53:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dDI/jETg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB3FF10E2E1;
	Tue, 15 Dec 2026 17:53:01 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E37CD10E1E1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:52:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 046B2600CF;
 Tue, 15 Dec 2026 17:52:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63D5D1F00936;
 Tue, 15 Dec 2026 17:52:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797357174;
 bh=BtWAsZzvCi+R0P7w4Zjed2pYwGH1BC6yubsExzfwVOg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dDI/jETgualbBUJQypGdrThLwwABSv51laUoQ9RRTRfQfq/B9vDfxnJu9qqz3fxBr
 Dhl9MbfZe2jl7wwMP4PFdrH/iXrQ69k0RlTLZhQnb77xfMORiIgLNwAEyDgQHmfens
 xbs+mFFD0oy7zhXja/v6PQ/cGztfhU8c5Ev8knaFp6vK1iulEJWRWxVY/dk06UmeGg
 HEAz/fqaS5AVezNzLXDRLLD8Cxv/gYueraRDN5V/b2uH2hUdCKLXI+6JSNpTJeOrrZ
 Vtz1RHl0QC2OD8trFHUlBJa4Kh7O54zHrXhwwVC7S3dis52AcHh6HMmZDlB8suGl8R
 +ebyUtsTBgv7g==
Message-ID: <sashiko-outbox-271186@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 01/12] dt-bindings: iio: adc: add stm32mp2 mdf filter
To: "Olivier Moysan" <olivier.moysan@foss.st.com>
Cc: devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-sound@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261215-upstream_mdf_v2-v3-1-62589170d6fd@foss.st.com>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
 <20261215-upstream_mdf_v2-v3-1-62589170d6fd@foss.st.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 17:52:52 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [Medium] dt-bindings: iio: adc: clock-output-names breaks positional
  CCK clock IDs
- [Medium] dt-bindings: st,hpf-filter-cutoff-bp has 100x unit and
  formula scaling error
- [Medium] dt-bindings: iio: stm32mp25-mdf: inverted io-backends and
  required st,sitf
- [Medium] dt-bindings: stm32mp25-mdf uses role-based compatibles and
  synthetic DAI node
- [Low] dt-bindings: iio: adc: top-level reg omits items descriptions
- [Low] dt-bindings: iio: adc: non-canonical property order in required
  and examples
- [Low] dt-bindings: iio: adc: sitf/filter use decimal regex and
  instance reg text
- [Low] dt-bindings: iio: adc: st,sync uses unconstrained phandle-array
  in allOf
- [Low] dt-bindings: iio: adc: st,sitf sets unreachable default on
  required cell
- [Low] dt-bindings: mdf-dai io-channels lacks maxItems and has inverted
  description
- [Low] dt-bindings: stm32mp25-mdf example uses 4-cell hpdma specifiers
  instead of 3
--

commit 88642ef5a463146d1363a3a0e0264f6c1988ad71
Author: Olivier Moysan <olivier.moysan@foss.st.com>

dt-bindings: iio: adc: add stm32mp2 mdf filter

This commit adds the Device Tree binding schema and clock ID header for
the STM32MP2 Multi-function Digital Filter (MDF) ADC.

> diff --git a/Documentation/devicetree/bindings/iio/adc/st,stm32mp25-mdf.y=
aml b/Documentation/devicetree/bindings/iio/adc/st,stm32mp25-mdf.yaml
> new file mode 100644
> index 0000000000000..3e1575ba5bc2f
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/iio/adc/st,stm32mp25-mdf.yaml
> @@ -0,0 +1,343 @@

[ ... ]

> +  reg:
> +    minItems: 1
> +    maxItems: 2

[Severity: Low]
Should reg list items with a description for each of the two register
regions?  The example provides two distinct ranges, so without an items
list their roles and required order are undocumented (keeping minItems: 1
if the second region is optional).

> +
> +  clocks:
> +    maxItems: 1
> +
> +  "#clock-cells":
> +    const: 1
> +    description: |
> +      Clock ID from dt-bindings/clock/st,stm32mp25-mdf.h. CCK0 and CCK1 =
can
> +      operate as MDF clock inputs or outputs. CLK_SITFn identifies the i=
nternal
> +      serial clock mux for SITFn, which can select CCK0 or CCK1. The res=
et
> +      parent is CCK0.
> +
> +  clock-output-names:
> +    description: |
> +      CCK0 and CCK1 are optional output clocks, which share the same clo=
ck frequency,
> +      but can be gated independently to save power.
> +    minItems: 1
> +    uniqueItems: true
> +    items:
> +      - enum: [cck0, cck1]
> +      - const: cck1

[Severity: Medium]
Does repurposing clock-output-names as an output-enable selector break
positional clock ID lookup?

STM32_MDF_CCK0 is 0 and STM32_MDF_CCK1 is 1, and of_clk_get_parent_name()
in drivers/clk/clk.c indexes clock-output-names by clkspec.args[0] when
clock-indices is absent.  Enabling only CCK1 with clock-output-names =3D
"cck1" places "cck1" at index 0 (STM32_MDF_CCK0) and leaves STM32_MDF_CCK1
unresolved.

Fixed names "cck0" and "cck1" also collide across multiple MDF instances,
and clocks has maxItems: 1 with no way to describe external CCK0/CCK1
input clocks mentioned under #clock-cells.  A dedicated vendor property
should be used to configure CCK output direction instead.

[ ... ]

> +required:
> +  - compatible
> +  - reg
> +  - ranges
> +  - clocks
> +  - "#address-cells"
> +  - "#size-cells"

[Severity: Low]
Should required: and the examples follow the canonical property order
(compatible, reg, clocks, interrupts)?  Here ranges appears between reg
and clocks; in the example, mdf1 places ranges before reg and
#address-cells/#size-cells before clocks, and both filter0 and filter@104
place #io-channel-cells between reg and interrupts.

[ ... ]

> +patternProperties:
> +  "^sitf@[0-9]+$":
> +    type: object
> +    description: |
> +      Serial interface configuration, managed by the MDF core. Pin contr=
ol
> +      states for the serial interface pins belong to the MDF parent node.
> +
> +    properties:
> +      reg:
> +        description: Specify the SITF serial interface instance
> +        maxItems: 1

[Severity: Low]
Should ^sitf@[0-9]+$ and ^filter@[0-9]+$ use [0-9a-f]+ for hexadecimal
MMIO unit addresses, and describe reg as a register offset and size rather
than an instance index?  With #size-cells =3D 1 and ranges, reg encodes an
MMIO range (such as <0x300 0x4> and <0x84 0x70>), and decimal-only regexes
would reject hex offsets containing a-f.

[ ... ]

> +  "^filter@[0-9]+$":
> +    type: object
> +    description: Digital filter path child node
> +
> +    properties:
> +      compatible:
> +        enum:
> +          - st,stm32mp25-mdf-dmic
> +          - st,stm32mp25-mdf-adc

[Severity: Medium]
As reported by Conor Dooley on v2 [1], do st,stm32mp25-mdf-dmic and
st,stm32mp25-mdf-adc describe different Linux use cases for the exact same
filter hardware rather than different hardware?  The binding also retains
the synthetic mdf-dai child node (with compatible st,stm32mp25-mdf-dai and
io-channels pointing back to its own parent filter0 node) purely to probe
a Linux platform driver.

In addition, #size-cells =3D 1 and ranges still require raw MMIO offsets and
sizes instead of logical instance numbers with #size-cells =3D 0, and the
mixed audio/analog example sharing sitf5 remains unsplit.

[ ... ]

> +      st,hpf-filter-cutoff-bp:
> +        description: |
> +          High Pass Filter (HPF) cut-off frequency expressed as a fracti=
on of the PCM sampling rate.
> +          Cut-off frequency =3D st,hpf-filter-cutoff-bp x Fpcm / 10000.
> +          If this property is not defined the HPF is disabled.
> +        enum: [625, 1250, 2500, 9500]

[Severity: Medium]
Is st,hpf-filter-cutoff-bp off by a factor of 100?

Dividing 9500 by 10000 gives a cut-off frequency of 0.95 * Fpcm, which
exceeds the 0.5 * Fpcm Nyquist limit.  The hardware HPF cut-off ratios are
0.000625 to 0.0095 * Fpcm (parts per million, not basis points), so using
the -bp suffix and / 10000 bakes a 100x scaling error into the DT ABI.

> +
> +      st,sync:
> +        description:
> +          Synchronize to another filter.
> +          Must contain the phandle of the filter providing the synchroni=
zation.
> +        allOf:
> +          - $ref: /schemas/types.yaml#/definitions/phandle-array
> +          - maxItems: 1

[Severity: Low]
Can st,sync use $ref: /schemas/types.yaml#/definitions/phandle directly?
Wrapping phandle-array in allOf without an inner items constraint allows
arbitrary trailing specifier cells (such as <&filter0 1 2 3>) to pass
validation.

> +
> +      st,sitf:
> +        $ref: /schemas/types.yaml#/definitions/phandle-array
> +        items:
> +          - items:
> +              - description: Phandle of the serial interface connected t=
o the digital filter
> +              - description: |
> +                  The phandle's argument selects the bitstream on the fa=
lling or rising edge
> +                  of the serial interface clock:
> +                  - 0: rising edge
> +                  - 1: falling edge
> +                enum: [0, 1]
> +                default: 0
> +        description:
> +          Should be phandle/bitstream pair.

[Severity: Low]
Can the default: 0 on the second cell of st,sitf ever take effect?
List-form items without minItems: 1 requires both cells to be present, so
omitting the clock-edge cell is rejected by schema validation and default:
0 is unreachable.

[ ... ]

> +          io-channels:
> +            description:
> +              From common IIO binding. Used to pipe external sigma delta
> +              modulator or internal ADC output to MDF channel.

[Severity: Low]
Is this io-channels description inverted for mdf-dai, and should it have
maxItems: 1?  External modulators and internal ADC backends connect via
io-backends on channel@, whereas mdf-dai consumes a single parent MDF
filter IIO channel (as shown by io-channels =3D <&filter0 0> in the
example).

[ ... ]

> +    required:
> +      - compatible
> +      - reg
> +      - interrupts
> +      - dmas
> +      - dma-names
> +      - "#io-channel-cells"
> +      - "#address-cells"
> +      - "#size-cells"
> +      - st,sitf
> +
> +    patternProperties:
> +      "^channel@([0-7])$":
> +        type: object
> +        $ref: adc.yaml
> +        description: Represents the external channel which is connected =
to the MDF.
> +
> +        properties:
> +          reg:
> +            maximum: 7
> +
> +          io-backends:
> +            description:
> +              Used to pipe external sigma delta modulator or internal AD=
C backend to MDF
> +              channel.
> +            maxItems: 1

[Severity: Medium]
As reported by Conor Dooley on v2 [2], does requiring st,sitf on every
filter node and modeling external modulators or the internal STM32 ADC as
io-backends of the MDF channel conflict with the internal ADC data path?

In the IIO backend model, the analog converter/modulator is the frontend
referencing the digital capture/filter engine as its io-backends provider,
and st,stm32-adc.yaml does not provide #io-backend-cells.  In addition,
internal ADC inputs (ADCITF1/ADCITF2) bypass SITFx, so unconditionally
requiring st,sitf contradicts the internal ADC use case described here.

[ ... ]

> +      filter0: filter@84 {
> +        compatible =3D "st,stm32mp25-mdf-dmic";
> +        reg =3D <0x84 0x70>;
> +        #io-channel-cells =3D <1>;
> +        interrupts =3D <GIC_SPI 184 IRQ_TYPE_LEVEL_HIGH>;
> +        dmas =3D <&hpdma 63 0x63 0x12 0>;
> +        dma-names =3D "rx";

[Severity: Low]
Should both example filter nodes pass 3 DMA specifier cells to &hpdma
instead of 4?  Documentation/devicetree/bindings/dma/stm32/st,stm32-dma3.ya=
ml
and arch/arm64/boot/dts/st/stm32mp251.dtsi define #dma-cells =3D <3> for
hpdma.

[1] https://lore.kernel.org/r/20261123-barbecue-trickily-4ae8d9f01b3d@spud
[2] https://lore.kernel.org/r/20261119-stick-armored-64cd8e1cea62@spud

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-upstream_m=
df_v2-v3-0-62589170d6fd@foss.st.com?part=3D1
