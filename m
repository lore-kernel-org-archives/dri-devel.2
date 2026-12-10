Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1182606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 14:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBIuGWPr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D47010E8BE;
	Thu, 10 Dec 2026 14:20:29 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F5E110E8BE
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 14:20:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 14B06440AD;
 Thu, 10 Dec 2026 14:20:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEBE01F00A12;
 Thu, 10 Dec 2026 14:20:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796912422;
 bh=Wuv88Ylw0s55ad/tACREJZHYLbuKDsRlU4L/bhFP46g=;
 h=Date:From:Cc:To:In-Reply-To:References:Subject;
 b=nBIuGWPrpZBRsJQGsuOXFaMzU7F2nD2PZlSen/sg4UpZ0oMVdc9mCio4dMfk/fTQW
 iqkv8IC/idjTHaY5PTAWHUm57KT3Qbqrgn0weJTixuIRklsPmPkxMjHapdIFi2IA4Z
 uzLSeLckmFrO62DzXXmHGqY9tzI2QMNkXNHpbbddyPbh2KMZjYer5I1RC5x3WjYD1N
 UI6aNYA6oRDYDJyhMC0sHMbFmWbHKlBY9+MMshHp79lViynG4Jejz9nNiTnq/XZQLn
 zDQuHija0b4YJrHn5GrtOzzTIGnvshdyrAp4+geWNfYQ+jnWS38yt845+YoLFL5O/v
 K5P/tloDXHjGQ==
Date: Thu, 10 Dec 2026 08:20:20 -0600
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: "Rob Herring (Arm)" <robh@kernel.org>
Cc: Thomas Zimmermann <tzimmermann@suse.de>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 linux-kernel@vger.kernel.org, Chris Diamand <chris.diamand@arm.com>, 
 David Airlie <airlied@gmail.com>, Conor Dooley <conor+dt@kernel.org>, 
 nd@arm.com, Steven Price <steven.price@arm.com>, 
 Simona Vetter <simona@ffwll.ch>, Lukas Zapolskas <lukas.zapolskas@arm.com>, 
 Akash Goel <akash.goel@arm.com>, devicetree@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Liviu Dudau <liviu.dudau@arm.com>
To: Karunika Choo <karunika.choo@arm.com>
In-Reply-To: <20261209161518.3540772-2-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
 <20261209161518.3540772-2-karunika.choo@arm.com>
Message-Id: <179691238722.3053474.3872393807560705820.robh@kernel.org>
Subject: Re: [PATCH v3 01/17] dt-bindings: gpu: panthor: Add v15
 virtualization driver schemas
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


On Wed, 09 Dec 2026 16:14:53 +0000, Karunika Choo wrote:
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

My bot found errors running 'make dt_binding_check' on your patch:

yamllint warnings/errors:
./Documentation/devicetree/bindings/gpu/arm,mali-gen5-am-arbitration.yaml:102:1: [warning] too many blank lines (2 > 1) (empty-lines)

dtschema/dtc warnings/errors:

doc reference errors (make refcheckdocs):

See https://patchwork.kernel.org/project/devicetree/patch/20261209161518.3540772-2-karunika.choo@arm.com

The base for the series is generally the latest rc1. A different dependency
should be noted in *this* patch.

If you already ran 'make dt_binding_check' and didn't see the above
error(s), then make sure 'yamllint' is installed and dt-schema is up to
date:

pip3 install dtschema --upgrade

Please check and re-submit after running the above command yourself. Note
that DT_SCHEMA_FILES can be set to your schema file to speed up checking
your schema. However, it must be unset to test all examples with your schema.

