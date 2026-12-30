Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B84F606A682
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 06:31:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iwGq0M+i
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A833810E620;
	Wed, 30 Dec 2026 06:30:57 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C496710E274
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 06:30:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B97CA611A1;
 Wed, 30 Dec 2026 06:30:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A8C71F000D9;
 Wed, 30 Dec 2026 06:30:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798612249;
 bh=Ol/v+/KTsEw/QngRT0yUN2BYQltJSKHV7Hd1mHSLHuU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=iwGq0M+i52YEk0m2YktPNPT0blkocrIp6pxQPwAyvY9sWaCGFRil5Vd5vgYKRzSt3
 BNwyW9WRT6rM2tKe9bruam/FdNIs9OfeZyg7k5BMIcUTWvhA4x5vSM5qOFA5GtU+SN
 R/fCWQPdpJCKS1Aj7DyFsDoOOzU9zBEn8+6aizSV+jM19i+7UHytL8EwQzYGrCm3DT
 Wxw2b0CrOQK7ghSC64tm8/zhjXoCJwd2HB1WTVsV6H62Hm3NzKX7tsMls+uUP35EDT
 c/FA5OSdfKZTx9gXKZ8HsW0TFYQlpRzVZ+g5EWcR1huMpSMgDGjqCGwU7Ne1+mKC5L
 egy1bnIBeTGFw==
Message-ID: <sashiko-outbox-292354@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 02/25] dt-bindings: virtio: mmio: add iommu-ranges
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-2-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
 <20261230-jshekhar-dcp-v4-v5-2-a036104d5bbf@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 06:30:48 +0000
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

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] dt-bindings: virtio: unprefixed iommu-ranges defined
  privately in mmio.yaml
- [Medium] dt-bindings: virtio: invalid parent-bus cells and translation
  in iommu-ranges
- [Low] dt-bindings: virtio: missing dependentRequired linking
  iommu-ranges to iommus
- [Low] dt-bindings: virtio: mmio: missing inner items bounds on
  iommu-ranges
--

commit c32e7d1edd838b0662d60b3e894adcd226c72775
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

dt-bindings: virtio: mmio: add iommu-ranges

This commit adds an iommu-ranges property to the virtio,mmio DT binding
to document usable I/O virtual address ranges for devices behind an
IOMMU.

> diff --git a/Documentation/devicetree/bindings/virtio/mmio.yaml b/Documen=
tation/devicetree/bindings/virtio/mmio.yaml
> index 0aa8433f0a5eb..3ecc2ba99cfd0 100644
> --- a/Documentation/devicetree/bindings/virtio/mmio.yaml
> +++ b/Documentation/devicetree/bindings/virtio/mmio.yaml
> @@ -33,6 +33,14 @@ properties:
>      description: Required for devices making accesses thru an IOMMU.
>      maxItems: 1
>=20
> +  iommu-ranges:

[Severity: Medium]
Should iommu-ranges be defined as an unprefixed property privately inside
virtio/mmio.yaml?

Usable IOVA ranges for a device behind an IOMMU are a generic IOMMU master
concept, not specific to virtio,mmio.  Defining an unprefixed iommu-ranges
locally risks an ABI collision with any future common IOMMU schema.

Per Documentation/devicetree/bindings/writing-bindings.rst, common
properties belong in a shared binding and device-specific ones need a
vendor prefix.  Existing mechanisms like memory-region with iommu-addresses
(parsed by of_iommu_get_resv_regions()) already express IOVA constraints.

> +    $ref: /schemas/types.yaml#/definitions/uint32-matrix

[Severity: Low]
Does this bare uint32-matrix reference need inner items bounds on
iommu-ranges?

Each entry encodes an address and a size, so every valid tuple has at least
two cells.  Without an inner items constraint such as minItems: 2 (and an
upper maxItems bound), dtbs_check accepts malformed single-cell entries
that omit the size.

> +    description: |
> +      Usable I/O virtual address ranges for the device. Each range is
> +      encoded as an address followed by a size, using the parent bus's
> +      #address-cells and #size-cells values. The address is translated
> +      through the device tree bus hierarchy.

[Severity: Medium]
Can iommu-ranges use the parent MMIO bus's #address-cells/#size-cells and
bus-hierarchy translation for IOVAs?

Bus-hierarchy translation is ambiguous between MMIO ranges and dma-ranges,
and neither fits IOVAs.  Parent MMIO ranges only map CPU registers, so
of_translate_address() fails with OF_BAD_ADDR or adds an MMIO offset, while
iommu/iommu.txt specifies that parent dma-ranges are ignored with iommus.

Tying cell widths to the parent MMIO bus also prevents encoding 64-bit
IOVAs when a virtio,mmio node sits on a 1-cell MMIO bus, such as
iofpga-bus@300000000 in arch/arm64/boot/dts/arm/foundation-v8.dtsi.

[Severity: Low]
Should this schema add a dependentRequired rule requiring iommus whenever
iommu-ranges is present?

This binding covers plain virtio,mmio devices, IOMMU masters, and
virtio-iommu providers with #iommu-cells.  Without dependentRequired
linking iommu-ranges to iommus (and excluding #iommu-cells nodes),
dtbs_check accepts iommu-ranges on nodes that are not behind an IOMMU.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-jshekhar-d=
cp-v4-v5-0-a036104d5bbf@oss.qualcomm.com?part=3D2
