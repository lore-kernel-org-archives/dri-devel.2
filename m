Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63315606A335
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:31:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eufF6E6+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B952F10E4FA;
	Wed, 30 Dec 2026 06:31:04 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0DC6410E274
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:30:56 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E88B840AFC;
 Wed, 30 Dec 2026 06:30:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65FC51F000D9;
 Wed, 30 Dec 2026 06:30:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798612255;
 bh=yAXkVVw957DGNmr3HWdMDOZwnUYDbfQJ9Ha6SbXx72E=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=eufF6E6+DuIEyGkHTFkd6V+7MO5fFqSugaFrJaGwP9lHG4voQGq/uHbZitfeznv9G
 SjYZVQ+j0bqLfYfqhV/DxaSYFezLLzdmxukDliANau5HYpzNEQJeHPqF6gTiKp21yP
 ZiJyVPYrlCnIjEGGz7RulqXnQYP83PZwGQ8PFezNb0nwB/5USDMKAGR6WRdTCS2AW4
 Wmk3M1C/5i7/pOK9tRHO62QLtNBFEXmlkupVPcERhF9WMdA6M8NP/NFUsn7MoJOF43
 1C8B9VBeD9JAZJXQ/fWrOxCkE8+5JPc7LPosp/3hCrHGpSv9qOwxx0ukI0J2DbQWmJ
 vA+XIsON8nvOg==
Message-ID: <sashiko-outbox-292355@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 03/25] dt-bindings: display: msm: Add Qualcomm DCP
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-3-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
 <20261230-jshekhar-dcp-v4-v5-3-a036104d5bbf@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 06:30:55 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [Medium] dt-bindings: display: msm: qcom,dcp.yaml globally claims
  virtio,device34
- [Medium] dt-bindings: display: msm: qcom,dcp.yaml hardcodes
  unallocated VirtIO ID 52
- [Medium] dt-bindings: display: msm: qcom,dcp-power.yaml lacks
  SoC-specific compatible
- [Medium] dt-bindings: display: msm: qcom,dcp-power.yaml omits required
  ranges property
- [Medium] dt-bindings: display: msm: qcom,dcp.yaml cannot override
  parent dma-coherent
- [Medium] dt-bindings: display: msm: MMIO virtio child nested under
  synthetic dcp-power
- [Medium] dt-bindings: display: msm: couple VirtIO-MMIO host with DCP
  display schema
- [Low] dt-bindings: display: msm: schema property keywords incomplete
  in DCP bindings
- [Low] dt-bindings: display: msm: required address/size-cells cause dtc
  warnings
- [Low] dt-bindings: display: msm: unbounded port regex in qcom,dcp.yaml
  dsi ports
- [Low] dt-bindings: display: msm: inconsistent panel vs bridge OF-graph
  in qcom,dcp
- [Low] dt-bindings: display: msm: non-canonical property ordering in
  DCP schemas
- [Low] dt-bindings: display: msm: commit message omits new
  qcom,dcp-power.yaml ABI
--

commit f7e0259e019a315724745188a4c5f0850c5b6f3f
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

dt-bindings: display: msm: Add Qualcomm DCP

This commit adds Device Tree binding schemas for the Qualcomm Display
Co-Processor (DCP) host interface and VirtIO display function.

> Add a binding for the Qualcomm DCP VirtIO display function.
> Document the framebuffer IOMMU context, DCP INTF output graph, DSI host
> indices, and connections to the external display chain.

[Severity: Low]
Does the commit message omit the second binding added by this patch?  The
diff also introduces qcom,dcp-power.yaml and its new qcom,dcp-power
compatible ABI, which are not mentioned in the commit description.

> diff --git a/Documentation/devicetree/bindings/display/msm/qcom,dcp-power=
.yaml b/Documentation/devicetree/bindings/display/msm/qcom,dcp-power.yaml
> new file mode 100644
> index 0000000000000..4d827d39c711c
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/msm/qcom,dcp-power.yaml
> @@ -0,0 +1,96 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: qcom,dcp-power

[Severity: Medium]
As reported by Krzysztof Kozlowski on v2 [1], should this binding require a
SoC-specific compatible (with an optional fallback) instead of only the
generic qcom,dcp-power string?  Without a SoC-specific compatible, future
SoC quirks or signaling differences cannot be distinguished on already
deployed DTBs without breaking the DT ABI.

[ ... ]

> +patternProperties:
> +  '^virtio@[0-9a-f]+$':
> +    type: object
> +    allOf:
> +      - $ref: /schemas/virtio/mmio.yaml#
> +    properties:
> +      display-subsystem:
> +        $ref: /schemas/display/msm/qcom,dcp.yaml#
> +
> +    required:
> +      - iommus
> +      - iommu-ranges
> +      - dma-coherent
> +      - display-subsystem

[Severity: Medium]
As reported by Dmitry Baryshkov on v1 [2], why is the SoC MMIO virtio@
device nested as a child of the reg-less dcp-power node?  Placing an MMIO
peripheral under a synthetic IPCC glue node outside soc@0 solely to delay
probing until dcp_power_probe() wakes DCP violates DT hardware topology
rules.

[Severity: Medium]
As reported by Dmitry Baryshkov on v2 [3], does placing qcom,dcp-power.yaml
under display/msm/ and requiring a display-subsystem child couple the
Qualcomm IPCC/VirtIO-MMIO host wrapper to the display schema?  qcom,dcp.yaml
extends bus-independent virtio-device.yaml, and hard-coupling the two
schemas prevents the display function from operating over standalone
virtio-mmio or virtio-pci transports.

[Severity: Low]
Does the nested ^virtio@[0-9a-f]+$ subschema need unevaluatedProperties:
false since it references /schemas/virtio/mmio.yaml# via allOf?
Conversely, in qcom,dcp.yaml, the ^interface@[0-9a-f]+$ subschema has no
$ref or allOf and should use additionalProperties: false instead of
unevaluatedProperties: false.

> +required:
> +  - compatible
> +  - '#address-cells'
> +  - '#size-cells'
> +  - mboxes
> +  - interrupts

[Severity: Medium]
Should ranges be listed in required and included in the dcp-power example
node?  Without ranges on the parent dcp-power node, of_translate_one()
fails address translation for the child virtio@ reg and iommu-ranges,
causing devm_platform_ioremap_resource() in virtio_mmio_probe() to fail.

> diff --git a/Documentation/devicetree/bindings/display/msm/qcom,dcp.yaml =
b/Documentation/devicetree/bindings/display/msm/qcom,dcp.yaml
> new file mode 100644
> index 0000000000000..a67c03ac29f52
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/msm/qcom,dcp.yaml
> @@ -0,0 +1,177 @@

[ ... ]

> +properties:
> +  compatible:
> +    const: virtio,device34

[Severity: Medium]
Does omitting select cause dtschema to apply qcom,dcp.yaml globally to
every virtio,device34 node in the tree?  Because VIRTIO_ID_VENDOR (0x34) is
shared across all vendors, this enforces Qualcomm DCP's required properties
and unevaluatedProperties: false on unrelated vendor VirtIO devices.
Since qcom,dcp-power.yaml already references this schema via $ref, adding
select: false or pairing virtio,device34 with a Qualcomm/SoC-specific
compatible would avoid the conflict.

[Severity: Medium]
Should this binding hardcode virtio,device34 before device ID 52 is
formally allocated?  Commit "virtio: Add vendor-specific device ID" notes
that value 52 is only proposed for VirtIO TC allocation, so merging it into
a permanent DT binding risks ABI breakage or an ID collision if a different
ID is assigned.

[ ... ]

> +  ports:
> +    $ref: /schemas/graph.yaml#/properties/ports
> +    description: |
> +      DPU INTF output-only ports. The port number matches the firmware I=
NTF
> +      index. The corresponding interface@N child has a reg value matching
> +      the port number; its protocol-specific child describes the display
> +      interface. For a directly attached panel, the graph endpoint conne=
cts
> +      to the panel. For a DSI bridge, it connects to the input endpoint =
of the
> +      nested DSI host; the DSI host's output endpoint connects to the DSI
> +      bridge. Each INTF index is represented by one interface node, avoi=
ding
> +      duplicate reg values when different interface protocols are used.
> +      Unused INTF ports are omitted.

[Severity: Low]
Why does this new binding define two incompatible OF-graph paths for panels
versus bridges on the same INTF to DSI link?  Directly attached panels
bypass dsi@0 completely while bridges route through dsi@0/ports; routing
both uniformly through the DSI host ports, as existing MSM DSI bindings do,
avoids locking two asymmetric graph topologies into the DT ABI.

[ ... ]

> +patternProperties:
> +  "^interface@[0-9a-f]+$":
> +    type: object
> +    properties:
> +      "#address-cells":
> +        const: 1
> +      "#size-cells":
> +        const: 0
> +      reg:
> +        maxItems: 1
> +        description: DCP INTF index matching the output port.

[Severity: Low]
In ^interface@[0-9a-f]+$, #address-cells and #size-cells are listed before
reg in properties, which conflicts with canonical DT schema ordering and
its own required list.  Similarly, qcom,dcp-power.yaml lists #address-cells
and #size-cells before ranges instead of placing ranges right after
compatible.

[ ... ]

> +            unevaluatedProperties: false
> +            patternProperties:
> +              "^port@[0-9a-f]+$":
> +                $ref: /schemas/graph.yaml#/$defs/port-base
> +                unevaluatedProperties: false
> +                properties:
> +                  endpoint:
> +                    $ref: /schemas/graph.yaml#/$defs/endpoint-base
> +                    unevaluatedProperties: false
> +                    required:
> +                      - remote-endpoint
> +            required:
> +              - port@0
> +              - port@1

[Severity: Low]
Does the open-ended ^port@[0-9a-f]+$ pattern allow arbitrary undocumented
ports beyond port@0 and port@1 to pass unevaluatedProperties: false?
Declaring explicit port@0 and port@1 entries under properties with per-port
descriptions, as in dsi-controller-main.yaml, would enforce the fixed
two-port contract.

> +        required:
> +          - reg
> +          - "#address-cells"
> +          - "#size-cells"
> +        unevaluatedProperties: false
> +    required:
> +      - reg
> +      - "#address-cells"
> +      - "#size-cells"
> +    unevaluatedProperties: false
> +
> +required:
> +  - compatible
> +  - iommus
> +  - "#address-cells"
> +  - "#size-cells"
> +  - ports

[Severity: Low]
Do the unconditional #address-cells and #size-cells requirements on both
display-subsystem and ^dsi@[0-9a-f]+$ trigger dtc W=3D1
avoid_unnecessary_addr_size warnings?  An external I2C/SPI-controlled DSI
bridge connected via ports leaves dsi@N with no reg-bearing child, and an
interface-less display-subsystem (as in the qcom,dcp-power.yaml example)
hits the same warning; keeping these two properties optional avoids the
conflict.

> +
> +unevaluatedProperties: false

[Severity: Medium]
Can display-subsystem override the parent virtio@ node's required
dma-coherent property when its separate framebuffer SMMU context is
non-coherent?  of_dma_is_coherent() inherits dma-coherent from the parent
unless the child specifies dma-noncoherent, which unevaluatedProperties:
false rejects here, risking skipped CPU cache maintenance for MSM_BO_WC
framebuffers in dma_map_sgtable().

[1] https://lore.kernel.org/r/20261027-camouflaged-orca-of-debate-316694@qu=
oll
[2] https://lore.kernel.org/r/g72zgjedgdcwzgsnel2lc6m5n2bljh67nkco6qlxe22iz=
3kipm@vnyh4iezqmb2
[3] https://lore.kernel.org/r/55uzx3sa4jor5p7i5erhyuangyfvc3ssp5rgelagk4ysp=
ly2ip@3x46t7swwj56

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-jshekhar-d=
cp-v4-v5-0-a036104d5bbf@oss.qualcomm.com?part=3D3
