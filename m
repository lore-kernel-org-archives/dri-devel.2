Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC0D606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 06:11:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fcbC0tH+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4893510EA54;
	Thu, 24 Dec 2026 06:11:18 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D868A10EA54
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 06:11:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A76A742352;
 Thu, 24 Dec 2026 06:11:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 247531F000D9;
 Thu, 24 Dec 2026 06:11:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798092671;
 bh=BzZobO8KDWcPf46msmr4LrCIzfmbugTnc8ve8V/djnI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=fcbC0tH+9gOy/yrs6GuDPTSYD26zqvkFO5elgeF32qfS0Hch9ji6uelQf7oYtiCKH
 br75ADoq0HiIzra1bEZEMZ2zxqQU9MsLDp2TeJxWscnsAKVN7atxiTd27v38dlKo3m
 PH6UbkrQYn22+SAeMN405cChVOckZuxerpiX9KE7BkKnmgE5Log6v0oZp16x/hSExf
 3vDNGWVg3qaDmdqj/S0lvz6wzjZE56Q4bZvzqYFTboTlfWi+zw0QsgjBt1kOJF7Kc7
 o+WPn0d4IMXQc6BnpjsUf6PYXXkbd1wh5maiZN7FFK9ZqwxZk7bNJZNZFKuIYQcnbH
 gfxcDdVyuUhDA==
Message-ID: <sashiko-outbox-286918@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 02/25] dt-bindings: virtio: mmio: add optional
 power-domains and iommu-ranges
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-2-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-2-cc623f1deaa0@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 06:11:10 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] dt-bindings: virtio: private unprefixed iommu-ranges with no
  kernel consumer
- [Medium] dt-bindings: virtio: contradictory bus translation and cells
  in iommu-ranges
- [Medium] dt-bindings: virtio: iommu-ranges uses uint32-array and omits
  iommus dependency
- [Low] dt-bindings: virtio: redundant ref and missing maxItems: 1 on
  power-domains
--

commit f134924e36fcb155817ed775db362ebf489acc85
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

dt-bindings: virtio: mmio: add optional power-domains and iommu-ranges

This commit adds optional iommu-ranges and power-domains properties to the
VirtIO-MMIO devicetree binding schema.

> diff --git a/Documentation/devicetree/bindings/virtio/mmio.yaml b/Documen=
tation/devicetree/bindings/virtio/mmio.yaml
> index 0aa8433f0a5eb..f71c8487a50ca 100644
> --- a/Documentation/devicetree/bindings/virtio/mmio.yaml
> +++ b/Documentation/devicetree/bindings/virtio/mmio.yaml
> @@ -33,6 +33,19 @@ properties:
>      description: Required for devices making accesses thru an IOMMU.
>      maxItems: 1
> =20
> +  iommu-ranges:

[Severity: Medium]
Should an unprefixed iommu-ranges property be defined privately inside
virtio/mmio.yaml when nothing in the kernel consumes it?

Usable IOVA range constraints are a generic IOMMU master concern rather
than something specific to VirtIO-MMIO.  Defining iommu-ranges locally
risks a DT ABI conflict if a common IOMMU binding later standardizes the
name with different semantics.

For per-device IOVA regions, the kernel already supports reserved-memory
with iommu-addresses in of_iommu_get_resv_regions()
(drivers/iommu/of_iommu.c) and #iommu-cells DMA windows in
Documentation/devicetree/bindings/iommu/iommu.txt.

> +    $ref: /schemas/types.yaml#/definitions/uint32-array

[Severity: Medium]
Will uint32-array cause dtbs_check to reject multi-range iommu-ranges
properties?

Under Documentation/devicetree/bindings/dts-coding-style.rst, each
multi-cell <address size> tuple goes in its own angle brackets, which
requires uint32-matrix (as used by other *-ranges bindings like
mbi-ranges in arm,gic-v3.yaml).

The schema also omits a dependency requiring iommus whenever iommu-ranges
is present, which lets nodes without iommus (including virtio-iommu
providers with #iommu-cells) pass validation with iommu-ranges set.

> +    description: |
> +      Usable I/O virtual address ranges for the device. Each range is
> +      encoded as an address followed by a size, using the parent bus's
> +      #address-cells and #size-cells values. The address is translated
> +      through the device tree bus hierarchy.

[Severity: Medium]
Does translating IOVAs through the parent bus hierarchy conflict with DT
IOMMU semantics and break 64-bit IOVAs on 32-bit MMIO buses?

The description does not say whether translation uses ranges or
dma-ranges, and neither fits: parent ranges map CPU MMIO registers, while
Documentation/devicetree/bindings/iommu/iommu.txt states that parent
dma-ranges is ignored when iommus is present.

Tying cell widths to the parent MMIO bus also prevents a 64-bit
DMA-capable virtio,mmio node on a 32-bit peripheral bus (such as
virtio@130000 in arch/arm64/boot/dts/arm/foundation-v8.dtsi) from
encoding 64-bit IOVA ranges.

> +
> +  power-domains:
> +    $ref: /schemas/types.yaml#/definitions/phandle-array
> +    description:
> +      Power domain required to access the VirtIO-MMIO registers.

[Severity: Low]
Can the $ref on power-domains be dropped and maxItems: 1 added instead?

Per Documentation/devicetree/bindings/writing-schema.rst, common
properties like power-domains already inherit their type from core
dtschema and should only specify binding-specific constraints (matching
reg, interrupts, and iommus in this file).

Without maxItems: 1, a DT listing multiple power domains passes schema
validation, but genpd_dev_pm_attach() in drivers/pmdomain/core.c returns 0
without attaching or powering on any domain when the count is not 1,
leaving the VirtIO-MMIO registers unpowered.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-jshekhar-d=
cp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com?part=3D2
