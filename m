Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCE04606A329
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 18:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GroWVSwI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 121B110EF65;
	Thu, 17 Dec 2026 18:05:47 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E1F0B10EF65
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 18:05:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1D55D6184A;
 Thu, 17 Dec 2026 18:05:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 840071F000D9;
 Thu, 17 Dec 2026 18:05:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797530739;
 bh=9Z7Zis2Ts4CH//1OAx2wdcGSplw13uLstzOtii0fdgM=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=GroWVSwIPgaU8r58E3WQoj4VohnAEiTNQy18CnXbBCsCcGDPntBHRY2b8p5wozMsJ
 LzeEPVNwPyYzvY5BX86/aHaC6I8jJ1pMAF17xnF7EqKRBXtE8182ce1qUnPI6G/R3S
 nRm79RMxwf/VjICn5SQ4q6pGQ+S4QdCPZCza6cm0KA1nSv0w5mMnEXA9BTRUr8Cm6C
 U1qvB6hfCd/nnpGo3C9Itqst9adPKGY2++bKinukhftYKVhqySkMtFFW0uCVAgK5X+
 jJED3d9L7fSe1O1sN1lNtrjUzK1SZMwViYvfn858+QOMoCQ5v4UI+gmXpwoKnsHSuD
 RGwGvjB+Tdo7Q==
Date: Thu, 17 Dec 2026 12:05:33 -0600
From: Rob Herring <robh@kernel.org>
To: Karunika Choo <karunika.choo@arm.com>
Cc: dri-devel@lists.freedesktop.org, nd@arm.com,
 Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>,
 Liviu Dudau <liviu.dudau@arm.com>, linux-kernel@vger.kernel.org,
 Akash Goel <akash.goel@arm.com>, Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org
Subject: Re: [PATCH v3 01/17] dt-bindings: gpu: panthor: Add v15
 virtualization driver schemas
Message-ID: <20261217180533.GA343408-robh@kernel.org>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
 <20261209161518.3540772-2-karunika.choo@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209161518.3540772-2-karunika.choo@arm.com>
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 04:14:53PM +0000, Karunika Choo wrote:
> Mali 5th-Gen AM GPUs expose privileged register blocks outside the job
> submission window. Add a system binding for AM_SYSTEM and for AM_ASSIGN
> (on partition-capable GPUs). Add an arbitration binding that identifies
> the PARTITION_CONTROL and RESOURCE_GROUP register ranges and interrupts
> by hardware index.
> 
> Add a separate binding to describe GPU resource assignments.
> 
> - Static assignment of partition controls, slices, and access windows to
>   resource groups, as well as the AXI bus for each resource group.
> - Initial assignment of access windows and slices to partitions.
> 
> The system node references resource group configurations through
> arm,resource-assignments, and the arbitration node references partition
> configurations through arm,partition-assignments. Each entry pairs a
> phandle with the global resource-group or partition-control ID.
> 
> Signed-off-by: Karunika Choo <karunika.choo@arm.com>
> ---
> v3:
> - Squash the AM_SYSTEM and arbitration binding patches.
> - Require the Zena CSS compatible followed by the generic Mali
>   compatible on system and arbitration nodes.
> - Move resource-group and partition configurations into a separate
>   arm,mali-gen5-am-assignments binding. Each arm,resource-assignments
>   or arm,partition-assignments entry pairs a configuration phandle with
>   a global resource-group or partition-control ID, respectively.
> - Document that a partition's slices and access windows must belong to
>   its resource group. Each nonzero partition slice mask must be
>   contiguous. A zero or omitted slice mask leaves that partition
>   inactive at boot.
> - Document that the AM_SYSTEM and GPU nodes must describe the same DMA
>   coherency, either explicitly or through their DMA parents.
> - Require matching reg and reg-names counts on the system node. Clarify
>   that arbitration reg-names and interrupt-names must contain the same
>   names, but may list them in different orders.
> - Limit #address-cells and #size-cells on system and arbitration nodes
>   to one or two. Correct the GIC interrupt specifiers in the examples.
> - Add a partitioned GPU example showing the system, arbitration and GPU
>   nodes together.
> 
> v2:
> - Add an optional AM_ASSIGN register range and require it when the
>   assignments node is present.
> - Describe resource-group assignments for AXI buses, partition controls,
>   slices and access windows. Add a four-resource-group example.
> - Allow gpu-arbitration children under the system node and describe
>   #address-cells, #size-cells and ranges.
> - Drop the panthor-system node-name restriction and remove gpu-supply
>   from the system schema and example.
> - Use named register and interrupt arrays for arbitration resources,
>   with pc0 through pc3 and rg0 through rg3 on partition-capable GPUs.
> - Add partition child nodes for initial access-window and slice masks.
>   Add a partition-capable arbitration example.
> - Reference arm,mali-gen5-am.yaml for GPU child nodes and move the
>   MAINTAINERS update to the GPU binding patch.
> 
>  .../gpu/arm,mali-gen5-am-arbitration.yaml     | 167 +++++++++++++
>  .../gpu/arm,mali-gen5-am-assignments.yaml     | 152 ++++++++++++
>  .../bindings/gpu/arm,mali-gen5-am-system.yaml | 229 ++++++++++++++++++
>  3 files changed, 548 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-arbitration.yaml
>  create mode 100644 Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-assignments.yaml
>  create mode 100644 Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-system.yaml
> 
> diff --git a/Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-arbitration.yaml b/Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-arbitration.yaml
> new file mode 100644
> index 0000000000000..c827197fe0d2f
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-arbitration.yaml
> @@ -0,0 +1,167 @@
> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
> +# Copyright 2026 ARM Limited. All rights reserved.
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/gpu/arm,mali-gen5-am-arbitration.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: ARM Mali 5th-Gen GPU Arbitration Device
> +
> +maintainers:
> +  - Liviu Dudau <liviu.dudau@arm.com>
> +  - Boris Brezillon <boris.brezillon@collabora.com>
> +
> +description:
> +  The arbitration device manages GPU partition-control and resource-group
> +  blocks. Register and interrupt names pcN and rgN identify their hardware
> +  indices. reg-names and interrupt-names must contain the same set of names
> +  but the order may differ.
> +
> +properties:
> +  compatible:
> +    items:
> +      - enum:
> +          - arm,zena-css-mali-arbitration
> +      - const: arm,mali-gen5-am-arbitration
> +
> +  reg:
> +    minItems: 2
> +    maxItems: 8
> +
> +  reg-names:
> +    minItems: 2
> +    maxItems: 8
> +    items:
> +      enum: [pc0, pc1, pc2, pc3, rg0, rg1, rg2, rg3]
> +    allOf:
> +      - contains:
> +          enum: [pc0, pc1, pc2, pc3]
> +      - contains:
> +          enum: [rg0, rg1, rg2, rg3]
> +
> +  interrupts:
> +    minItems: 2
> +    maxItems: 8
> +
> +  interrupt-names:
> +    minItems: 2
> +    maxItems: 8
> +    items:
> +      enum: [pc0, pc1, pc2, pc3, rg0, rg1, rg2, rg3]
> +    allOf:
> +      - contains:
> +          enum: [pc0, pc1, pc2, pc3]
> +      - contains:
> +          enum: [rg0, rg1, rg2, rg3]
> +
> +  arm,partition-assignments:
> +    $ref: /schemas/types.yaml#/definitions/phandle-array
> +    minItems: 1
> +    maxItems: 4
> +    description:
> +      Initial partition assignments. Partition-control IDs must be unique.
> +    items:
> +      items:
> +        - description:
> +            Phandle to an initial partition assignment configuration child of a
> +            "arm,mali-gen5-am-assignments" compatible node.
> +        - description: Global partition-control ID.
> +          minimum: 0
> +          maximum: 3
> +
> +  "#address-cells":
> +    enum: [1, 2]
> +
> +  "#size-cells":
> +    enum: [1, 2]
> +
> +  ranges: true
> +
> +patternProperties:
> +  "^gpu@[0-9a-f]+$":
> +    $ref: arm,mali-gen5-am.yaml#
> +
> +required:
> +  - compatible
> +  - reg
> +  - reg-names
> +  - interrupts
> +  - interrupt-names
> +
> +allOf:
> +  - if:
> +      not:
> +        patternProperties:
> +          "^gpu@[0-9a-f]+$": false
> +    then:
> +      required:
> +        - "#address-cells"
> +        - "#size-cells"
> +        - ranges
> +
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +
> +    gpu-arbitration@50000 {
> +        #address-cells = <1>;
> +        #size-cells = <1>;
> +
> +        compatible = "arm,zena-css-mali-arbitration",
> +                     "arm,mali-gen5-am-arbitration";
> +        reg = <0x50000 0x10000>,
> +              <0xc0000 0x10000>;
> +        reg-names = "pc0", "rg0";
> +        interrupts = <GIC_SPI 17 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 17 IRQ_TYPE_LEVEL_HIGH>;
> +        interrupt-names = "pc0", "rg0";
> +        arm,partition-assignments = <&pc0 0>;
> +        ranges;
> +
> +        gpu@100000 {
> +            compatible = "arm,zena-css-mali", "arm,mali-gen5-am";
> +            reg = <0x100000 0x480000>;
> +            interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>,
> +                         <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>,
> +                         <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>;
> +            interrupt-names = "job", "mmu", "gpu";
> +            clocks = <&gpu_clk>;
> +        };
> +    };
> +  - |
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +
> +    gpu-arbitration@40000 {
> +        compatible = "arm,zena-css-mali-arbitration",
> +                     "arm,mali-gen5-am-arbitration";
> +        reg = <0x40000 0x10000>,
> +              <0x50000 0x10000>,
> +              <0xc0000 0x10000>;
> +        reg-names = "pc0", "pc1", "rg0";
> +        interrupts = <GIC_SPI 16 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 17 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 20 IRQ_TYPE_LEVEL_HIGH>;
> +        interrupt-names = "pc0", "pc1", "rg0";
> +        arm,partition-assignments = <&pc0 0>, <&pc1 1>;
> +    };
> +
> +    gpu-arbitration@60000 {
> +        compatible = "arm,zena-css-mali-arbitration",
> +                     "arm,mali-gen5-am-arbitration";
> +        reg = <0x60000 0x10000>,
> +              <0x70000 0x10000>,
> +              <0xd0000 0x10000>;
> +        reg-names = "pc2", "pc3", "rg1";
> +        interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 19 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 97 IRQ_TYPE_LEVEL_HIGH>;
> +        interrupt-names = "pc2", "pc3", "rg1";
> +        arm,partition-assignments = <&pc2 2>, <&pc3 3>;

Do reg-names, interrupt-names, and arm,partition-assignments always 
match (i.e. same pcN)? If so, that's a lot of redundant information.

> +    };

These examples are incomplete on their own, so please drop. Just one (or 
more) complete example (so the system one).

> +
> +...
> diff --git a/Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-assignments.yaml b/Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-assignments.yaml
> new file mode 100644
> index 0000000000000..6eafdc98b4185
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-assignments.yaml
> @@ -0,0 +1,152 @@
> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
> +# Copyright 2026 ARM Limited. All rights reserved.
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/gpu/arm,mali-gen5-am-assignments.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: ARM Mali 5th-Gen GPU HW Resource Assignments
> +
> +maintainers:
> +  - Liviu Dudau <liviu.dudau@arm.com>
> +  - Boris Brezillon <boris.brezillon@collabora.com>
> +
> +properties:
> +  compatible:
> +    const: arm,mali-gen5-am-assignments
> +
> +patternProperties:
> +  "^resource-group-[0-9]+$":
> +    type: object
> +
> +    description:
> +      Resource-group assignment configuration. The target resource-group ID
> +      is supplied by the referencing arm,resource-assignments property.
> +
> +    properties:
> +      arm,axi-bus:
> +        $ref: /schemas/types.yaml#/definitions/uint32
> +        maximum: 1
> +        default: 0
> +        description:
> +          Static resource-group to AXI bus assignment. Valid field values are 0
> +          for AXI_A and 1 for AXI_B.
> +
> +      arm,partition-mask:
> +        $ref: /schemas/types.yaml#/definitions/uint32
> +        maximum: 0xf
> +        default: 0
> +        description:
> +          Static partition-control to resource-group assignment. Bit N selects
> +          partition control ID N. Mask must be disjoint across resource groups.
> +          Unassigned partitions will be assigned to resource group 0 by default.
> +
> +      arm,slice-mask:
> +        $ref: /schemas/types.yaml#/definitions/uint32
> +        maximum: 0xff
> +        default: 0
> +        description:
> +          Static slice to resource-group assignment. Bit N selects slice ID N.
> +          Mask must be disjoint across resource groups. Unassigned slices will
> +          be assigned to resource group 0 by default.
> +
> +      arm,access-window-mask:
> +        $ref: /schemas/types.yaml#/definitions/uint32
> +        maximum: 0xffff
> +        default: 0
> +        description:
> +          Static access-window to resource-group assignment.  Bit N selects
> +          access window ID N. Masks must be disjoint across resource groups.
> +          Unassigned access-windows will be assigned to resource group 0 by
> +          default.
> +
> +    additionalProperties: false
> +
> +  "^partition-[0-9]+$":
> +    type: object
> +
> +    description:
> +      Partition assignment configuration. The target partition ID is supplied by
> +      the referencing arm,partition-assignments property. Access windows and
> +      slices assigned to a partition must belong to the same resource group as
> +      that partition.
> +
> +    properties:
> +      arm,access-window-mask:
> +        $ref: /schemas/types.yaml#/definitions/uint32
> +        maximum: 0xffff
> +        default: 0
> +        description:
> +          Initial access window assignment mask. Bit N selects global
> +          access window ID N. Masks must be disjoint across partitions.
> +          If omitted on partitioning-capable GPUs, no access windows are
> +          assigned by default. Non-partitioning GPUs will have all AWs
> +          assigned to pc0 if value is 0 or not defined.
> +
> +      arm,slice-mask:
> +        $ref: /schemas/types.yaml#/definitions/uint32
> +        maximum: 0xff
> +        default: 0
> +        description:
> +          Initial slice assignment mask. Bit N selects global slice ID N.
> +          The set bits in each nonzero mask must be contiguous. Masks for
> +          different partitions must be disjoint. A zero or omitted mask leaves
> +          this partition inactive at boot. Only partition-capable GPUs support
> +          this property.
> +
> +    additionalProperties: false
> +
> +required:
> +  - compatible
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    gpu-assignments {
> +        compatible = "arm,mali-gen5-am-assignments";
> +
> +        partition-0 {
> +            arm,access-window-mask = <0xf>;
> +        };
> +    };
> +  - |
> +    gpu-assignments {
> +        compatible = "arm,mali-gen5-am-assignments";
> +
> +        resource-group-0 {
> +            arm,axi-bus = <0>;
> +            arm,partition-mask = <0x3>;
> +            arm,slice-mask = <0x3>;
> +            arm,access-window-mask = <0xff>;

Looks to me like this is just the OR of partition-0 and partition-1 
arm,access-window-mask, so it is redundant. Same for arm,slice-mask.

> +        };
> +
> +        resource-group-1 {
> +            arm,axi-bus = <0>;
> +            arm,partition-mask = <0xc>;
> +            arm,slice-mask = <0xc>;
> +            arm,access-window-mask = <0xff00>;
> +        };
> +
> +        partition-0 {
> +            arm,access-window-mask = <0xf>;
> +            arm,slice-mask = <0x1>;
> +        };
> +
> +        partition-1 {
> +            arm,access-window-mask = <0xf0>;
> +            arm,slice-mask = <0x2>;
> +        };
> +
> +        partition-2 {
> +            arm,access-window-mask = <0xf00>;
> +            arm,slice-mask = <0x4>;
> +        };
> +
> +        partition-3 {
> +            arm,access-window-mask = <0xf000>;
> +            arm,slice-mask = <0x8>;
> +        };
> +    };
> +
> +...
> diff --git a/Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-system.yaml b/Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-system.yaml
> new file mode 100644
> index 0000000000000..69e4e71aa2062
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-system.yaml
> @@ -0,0 +1,229 @@
> +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
> +# Copyright 2026 ARM Limited. All rights reserved.
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/gpu/arm,mali-gen5-am-system.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: ARM Mali 5th-Gen GPU System Device
> +
> +maintainers:
> +  - Liviu Dudau <liviu.dudau@arm.com>
> +  - Boris Brezillon <boris.brezillon@collabora.com>
> +
> +description:
> +  The AM_SYSTEM and GPU nodes must describe the same DMA coherency. On coherent
> +  systems, specify dma-coherent on both nodes unless they already inherit
> +  coherency from their DMA parents.
> +
> +properties:
> +  compatible:
> +    items:
> +      - enum:
> +          - arm,zena-css-mali-system
> +      - const: arm,mali-gen5-am-system
> +
> +  reg:
> +    minItems: 1
> +    maxItems: 2
> +    description:
> +      The "system" register region contains GPU system control registers.
> +      Partition-capable GPUs additionally require the "assign" register
> +      region for hardware resource assignment.

The partition capable GPU binding is quite different. I think it should 
be a different schema and compatible.

> +
> +  reg-names:
> +    minItems: 1
> +    items:
> +      - const: system
> +      - const: assign
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    maxItems: 1
> +
> +  dma-coherent: true
> +
> +  "#address-cells":
> +    enum: [1, 2]
> +
> +  "#size-cells":
> +    enum: [1, 2]
> +
> +  ranges: true
> +
> +  arm,resource-assignments:
> +    $ref: /schemas/types.yaml#/definitions/phandle-array
> +    minItems: 1
> +    maxItems: 4
> +    description:
> +      Resource-group assignments. Resource-group IDs must be unique.
> +    items:
> +      items:
> +        - description:
> +            Phandle to a resource-group configuration node whose parent is
> +            compatible with "arm,mali-gen5-am-assignments".
> +        - description: Global resource-group ID.
> +          minimum: 0
> +          maximum: 3
> +
> +patternProperties:
> +  "^gpu-arbitration@[a-f0-9]+$":
> +    $ref: arm,mali-gen5-am-arbitration.yaml#
> +
> +required:
> +  - compatible
> +  - reg
> +  - reg-names
> +  - interrupts
> +  - clocks
> +
> +allOf:
> +  - if:
> +      properties:
> +        reg-names:
> +          minItems: 2
> +    then:
> +      properties:
> +        reg:
> +          minItems: 2
> +    else:
> +      properties:
> +        reg:
> +          maxItems: 1
> +  - if:
> +      required:
> +        - arm,resource-assignments
> +    then:
> +      properties:
> +        reg:
> +          minItems: 2
> +        reg-names:
> +          minItems: 2
> +  - if:
> +      not:
> +        patternProperties:
> +          "^gpu-arbitration@[a-f0-9]+$": false
> +    then:
> +      required:
> +        - "#address-cells"
> +        - "#size-cells"
> +        - ranges
> +
> +additionalProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +
> +    gpu-system@68000000 {
> +        compatible = "arm,zena-css-mali-system", "arm,mali-gen5-am-system";
> +        reg = <0x68000000 0x10000>;
> +        reg-names = "system";
> +        interrupts = <GIC_SPI 546 IRQ_TYPE_LEVEL_HIGH>;
> +        clocks = <&mali_gpu_clk>;
> +        dma-coherent;
> +    };
> +
> +  - |
> +    #include <dt-bindings/interrupt-controller/irq.h>
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +
> +    / {
> +        #address-cells = <2>;
> +        #size-cells = <2>;
> +
> +        interrupt-parent = <&gic>;
> +
> +        gic: interrupt-controller {
> +            interrupt-controller;
> +            #interrupt-cells = <3>;
> +        };
> +
> +        gpu-system@650800000 {
> +            #address-cells = <2>;
> +            #size-cells = <2>;
> +
> +            compatible = "arm,zena-css-mali-system", "arm,mali-gen5-am-system";
> +            reg = <0x6 0x50800000 0x0 0x10000>,
> +                  <0x6 0x50810000 0x0 0x10000>;
> +            reg-names = "system", "assign";
> +            interrupts = <GIC_SPI 546 IRQ_TYPE_LEVEL_HIGH>;
> +            clocks = <&gpu_clk>;
> +            arm,resource-assignments = <&rg0 0>, <&rg1 1>;

Why can't these phandles just be child nodes here?

> +            ranges = <0x0 0x0 0x6 0x50800000 0x0 0x4900000>;
> +
> +            gpu-arbitration@40000 {
> +                #address-cells = <2>;
> +                #size-cells = <2>;
> +
> +                compatible = "arm,zena-css-mali-arbitration",
> +                             "arm,mali-gen5-am-arbitration";
> +                reg = <0x0 0x40000 0x0 0x10000>,
> +                      <0x0 0x50000 0x0 0x10000>,
> +                      <0x0 0x60000 0x0 0x10000>,
> +                      <0x0 0x70000 0x0 0x10000>,
> +                      <0x0 0xc0000 0x0 0x10000>,
> +                      <0x0 0xd0000 0x0 0x10000>;
> +                reg-names = "pc0", "pc1", "pc2", "pc3",
> +                            "rg0", "rg1";
> +                interrupts = <GIC_SPI 558 IRQ_TYPE_LEVEL_HIGH>,
> +                             <GIC_SPI 557 IRQ_TYPE_LEVEL_HIGH>,
> +                             <GIC_SPI 556 IRQ_TYPE_LEVEL_HIGH>,
> +                             <GIC_SPI 555 IRQ_TYPE_LEVEL_HIGH>,
> +                             <GIC_SPI 550 IRQ_TYPE_LEVEL_HIGH>,
> +                             <GIC_SPI 549 IRQ_TYPE_LEVEL_HIGH>;
> +                interrupt-names = "pc0", "pc1", "pc2", "pc3",
> +                                  "rg0", "rg1";
> +                arm,partition-assignments = <&pc0 0>,
> +                                            <&pc1 1>,
> +                                            <&pc2 2>,
> +                                            <&pc3 3>;

Why can't these phandles just be child nodes here? Or put the properties 
directly here.

Overall, this binding looks overly complicated. It looks like if you 
want different partitioning, then you have completely re-arrange the DT 
nodes. But different partitioning isn't different h/w. It would be much 
better if the partitioning could be changed with minimal DT changes. If 
partitions are assigned into VMs, then the partitioning should perhaps 
not even be in DT as it would be an OS/hypervisor decision.

Rob
