Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BD82606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:17:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dGfgiRlh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C12A710F2DF;
	Thu, 24 Dec 2026 06:17:45 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 990C610F233
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:17:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C924E60F2F;
 Thu, 24 Dec 2026 06:17:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A6F01F000DA;
 Thu, 24 Dec 2026 06:17:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798093058;
 bh=bU9PwTcFKHYmDEldcCxiRB+8wmOnTSWqQ4h/+56Q4i0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dGfgiRlhXHMvzBsJSuqV3vwLFkbjYzSKVvDdefER8EpXdvWztu7doAAa+gwqxviu+
 pw/d9hLDRpqI+nVjBNl/iIZHgPFfi9k+YR028dScal3JFiVKS6TZu+RR49yqg1R7uE
 gncqMxagV3uPAn3W8ubO3UhEiRIJbBGhBLFW84ofup655/+n1IHzvy3hnsTAf1TLiE
 3nZ9tUBPCoHfHTgU9606y6N5qwzb/PqYFtJ8gbqRxPJre9DSvaLxYr754rk8GPiJwc
 rA72u5JPoZXtPUdEWVeBj2TIyAYJvUcWRTYpekwwVsD1q20NkWV8MJNaJBWs2X8o8p
 pPMGBuCYZY9xg==
Message-ID: <sashiko-outbox-286924@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 03/25] dt-bindings: display: msm: Add Qualcomm DCP
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-3-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-3-cc623f1deaa0@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 06:17:36 +0000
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 16 potential
issues to consider:
- [Medium] dt-bindings: display: msm: qcom,dcp.yaml hardcodes
  unallocated VirtIO ID 52
- [Medium] dt-bindings: display: msm: qcom,dcp-power.yaml lacks
  SoC-specific compatible
- [Medium] dt-bindings: display: msm: qcom,dcp.yaml claims shared
  virtio,device34 globally
- [Medium] dt-bindings: display: msm: MMIO virtio child nested under
  synthetic dcp-power
- [Medium] dt-bindings: display: msm: qcom,dcp-power.yaml omits required
  ranges property
- [Medium] dt-bindings: display: msm: iommu-ranges type conflict breaks
  dt_binding_check
- [Medium] dt-bindings: display: msm: qcom,dcp.yaml globally claims
  virtio,device34
- [Medium] dt-bindings: display: msm: couple VirtIO-MMIO host with DCP
  display schema
- [Low] dt-bindings: display: msm: commit message omits new
  qcom,dcp-power.yaml ABI
- [Low] dt-bindings: display: msm: qcom,dcp-power.yaml requires single
  interrupt-names
- [Low] dt-bindings: display: msm: qcom,dcp-power.yaml requires
  interrupts-extended
- [Low] dt-bindings: display: msm: virtio subschema omits
  unevaluatedProperties: false
- [Low] dt-bindings: display: msm: inconsistent panel vs bridge OF-graph
  in qcom,dcp.yaml
- [Low] dt-bindings: display: msm: required address/size-cells trigger
  dtc W=3D1 warnings
- [Low] dt-bindings: display: msm: unbounded port regex in qcom,dcp.yaml
  dsi ports
- [Low] dt-bindings: display: msm: non-canonical property ordering in
  DCP schemas
--

commit fdf26bc957c3d0e7a25a248e22a8e8850f26dced
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

> dt-bindings: display: msm: Add Qualcomm DCP
>
> Add a binding for the Qualcomm DCP VirtIO display function.
> Document the framebuffer IOMMU context, DCP INTF output graph, DSI host
> indices, and connections to the external display chain. Firmware-owned
> display resources and internal paths are discovered at runtime.
>
> Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

[Severity: Low]
Should the commit message also describe qcom,dcp-power.yaml?  The diff adds
that second binding with the qcom,dcp-power compatible, power-domain
provider, IPCC mailbox/interrupt properties, and nested virtio-mmio child
node, none of which are mentioned here.

> diff --git a/Documentation/devicetree/bindings/display/msm/qcom,dcp-power=
.yaml b/Documentation/devicetree/bindings/display/msm/qcom,dcp-power.yaml
> new file mode 100644
> index 0000000000000..7ece3c5b92b4c
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/msm/qcom,dcp-power.yaml

[ ... ]

> +description: |
> +  The Qualcomm Display Co-Processor (DCP) is a firmware-controlled displ=
ay
> +  subsystem. Its host interface consists of a VirtIO-MMIO device and an =
IPCC
> +  channel used for power notifications. The VirtIO-MMIO device is descri=
bed
> +  as a child in the DCP address space and references the DCP power domai=
n.

[Severity: Medium]
As reported by Dmitry Baryshkov on v1 [1], should the virtio-mmio MMIO
device be nested under a reg-less dcp-power node instead of living under
soc@0?  dcp-power has no MMIO register aperture and is not a hardware bus;
in dcp_power_probe(), the parent-child nesting exists only to control Linux
driver probe ordering, which conflicts with writing-bindings.rst.

> +properties:
> +  compatible:
> +    const: qcom,dcp-power

[Severity: Medium]
As reported by Krzysztof Kozlowski on v2 [2], shouldn't qcom,dcp-power use
a SoC-specific compatible (optionally with a fallback) as required by
writing-bindings.rst?  Using only a generic compatible prevents future
SoC-specific power-sequencing or IPCC quirks from being distinguished on
already-deployed DTBs.

[ ... ]

> +  interrupts-extended:
> +    maxItems: 1
> +    description: IPCC interrupt used for power-notification acknowledgem=
ents.

[Severity: Low]
Can this declare interrupts instead of interrupts-extended (and require
interrupts below)?  With additionalProperties: false, requiring
interrupts-extended rejects valid devicetrees that specify a single
interrupt via interrupt-parent and interrupts, whereas declaring interrupts
allows dtschema to accept both forms.

> +  interrupt-names:
> +    const: dcp-power-rx

[Severity: Low]
As reported by Dmitry Baryshkov on v1 [3], is interrupt-names needed when
there is only a single interrupt?  writing-bindings.rst recommends omitting
*-names for single-entry lists and using indices instead.

> +patternProperties:
> +  '^virtio@[0-9a-f]+$':
> +    type: object
> +    allOf:
> +      - $ref: /schemas/virtio/mmio.yaml#
> +    properties:
> +      power-domains:
> +        maxItems: 1
> +
> +      display-subsystem:
> +        $ref: /schemas/display/msm/qcom,dcp.yaml#
> +
> +    required:
> +      - power-domains
> +      - iommus
> +      - iommu-ranges
> +      - dma-coherent
> +      - display-subsystem

[Severity: Low]
Is unevaluatedProperties: false missing from the ^virtio@[0-9a-f]+$ object
subschema?  writing-schema.rst requires nested object nodes referencing
another schema to specify unevaluatedProperties: false.

[Severity: Medium]
As reported by Rob Herring (Arm) on v2 [4], does referencing
/schemas/virtio/mmio.yaml# with iommu-ranges break make dt_binding_check?
Commit "dt-bindings: virtio: mmio: add optional power-domains and
iommu-ranges" defines iommu-ranges as uint32-array, which conflicts with
dtschema's /schemas/iommu/iommu.yaml uint32-matrix definition and causes
dt-validate to fail on the example.

In addition, drivers/iommu/ does not implement iommu-ranges yet, and the
external dependency is not noted in the patch series.

[Severity: Medium]
As reported by Dmitry Baryshkov on v2 [5], should the IPCC/VirtIO-MMIO host
binding live under bindings/virtio/ without hard-requiring display-subsystem
($ref: /schemas/display/msm/qcom,dcp.yaml#)?  qcom,dcp.yaml extends
virtio-device.yaml, which is bus-independent, yet coupling the host schema
to the display function locks in the driver-level dependency where
dcp_virtio_find_vqs() calls dcp_power_set_resp_vq() and
dcp_power_get_from_vdev() reads dev_get_drvdata(dev->parent->parent),
breaking standalone virtio-mmio or virtio-pci VM passthrough.

> +required:
> +  - compatible
> +  - '#power-domain-cells'
> +  - '#address-cells'
> +  - '#size-cells'
> +  - mboxes
> +  - mbox-names
> +  - interrupts-extended
> +  - interrupt-names
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +
> +    dcp: dcp-power {
> +        compatible =3D "qcom,dcp-power";
> +        #power-domain-cells =3D <0>;
> +        #address-cells =3D <2>;
> +        #size-cells =3D <2>;
> +
> +        mboxes =3D <&ipcc 13 5>;
> +        mbox-names =3D "dcp-power-tx";
> +        interrupts-extended =3D <&ipcc 13 5 IRQ_TYPE_EDGE_RISING>;
> +        interrupt-names =3D "dcp-power-rx";
> +
> +        virtio@9be8000 {
> +            compatible =3D "virtio,mmio";
> +            reg =3D <0x0 0x09be8000 0x0 0x1000>;

[Severity: Medium]
Does omitting ranges from both required and the dcp-power example break
address translation for the child virtio@9be8000 node?  In
drivers/of/address.c, of_translate_one() fails whenever a parent node has no
ranges property, so any DT matching the required list or example cannot
translate reg or iommu-ranges.

If the parent-child topology is kept, ranges should be required and present
in the example (wrapped in a 2-cell bus node if empty ranges is used).

> diff --git a/Documentation/devicetree/bindings/display/msm/qcom,dcp.yaml =
b/Documentation/devicetree/bindings/display/msm/qcom,dcp.yaml
> new file mode 100644
> index 0000000000000..a67c03ac29f52
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/msm/qcom,dcp.yaml

[ ... ]

> +properties:
> +  compatible:
> +    const: virtio,device34

[Severity: Medium]
Should this binding hardcode virtio,device34 before OASIS VirtIO TC
formally allocates device ID 52 (0x34)?  Commit "virtio: Add
vendor-specific device ID" notes that value 52 is only proposed and must
not be merged until allocated; committing it into a DT binding risks
permanent ABI breakage or ID collision if a different ID is assigned.

[Severity: Medium]
Does matching compatible: const: virtio,device34 without a Qualcomm/SoC
compatible or a select clause claim the shared VIRTIO_ID_VENDOR compatible
globally?  Without select, dtschema will apply this schema (including
DCP-specific required iommus/ports and unevaluatedProperties: false) to
every vendor's virtio,device34 node in the tree.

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
Should panels and DSI bridges use one uniform OF-graph topology through the
DSI host ports instead of two incompatible graphs?  Here, directly attached
panels bypass dsi@0 and link display-subsystem/ports straight to the panel,
whereas bridges route through dsi@0/ports port@0 and port@1.  Existing MSM
MDSS bindings route both uniformly through the DSI host ports, and this is
a new binding with no legacy DT ABI to preserve.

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
In ^interface@[0-9a-f]+$, reg should come before #address-cells and
#size-cells to follow canonical DT property ordering and match its own
required list.  Similarly, in qcom,dcp-power.yaml, ranges should be listed
right after compatible rather than after #power-domain-cells,
#address-cells, and #size-cells.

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
Can ^port@[0-9a-f]+$ under dsi@N/ports be replaced with explicit port@0 and
port@1 properties carrying per-port descriptions?  An open regex defeats
unevaluatedProperties: false by allowing arbitrary extra port indices even
though only port@0 and port@1 are defined.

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
> +
> +unevaluatedProperties: false

[Severity: Low]
Will requiring #address-cells and #size-cells unconditionally on dsi@N and
display-subsystem trigger dtc W=3D1 avoid_unnecessary_addr_size warnings?
When dsi@N connects an external non-DSI-bus bridge (only ports, no reg
child) or display-subsystem omits interface@N (as in the qcom,dcp-power.yaml
example), dtc warns about #address-cells/#size-cells with no reg or ranges
child.  Keeping both optional matches dsi-controller.yaml and
dsi-controller-main.yaml.

[Severity: Medium]
Because virtio_device_of_init() formats every VIRTIO_ID_VENDOR device as
virtio,device34, will dtbs_check reject any unrelated vendor's
virtio,device34 node against these DCP-specific required properties and
unevaluatedProperties: false?  Since qcom,dcp-power.yaml already references
/schemas/display/msm/qcom,dcp.yaml# explicitly, adding select: false (or
requiring a Qualcomm DCP-specific compatible alongside virtio,device34)
would avoid colliding with other vendor VirtIO devices.

[1] https://lore.kernel.org/r/g72zgjedgdcwzgsnel2lc6m5n2bljh67nkco6qlxe22iz=
3kipm@vnyh4iezqmb2
[2] https://lore.kernel.org/r/20261027-camouflaged-orca-of-debate-316694@qu=
oll
[3] https://lore.kernel.org/r/hprf3vrsveovq3hwcgjrfj6uhmlxlq5u5bx4lkbswgxe4=
76qwz@pacalsdgrjx7
[4] https://lore.kernel.org/r/179304379330.2965544.11793708430519844335.rob=
h@kernel.org
[5] https://lore.kernel.org/r/55uzx3sa4jor5p7i5erhyuangyfvc3ssp5rgelagk4ysp=
ly2ip@3x46t7swwj56

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-jshekhar-d=
cp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com?part=3D3
