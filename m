Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0B16606A68A
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUo6Hpu/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 41A5C1138B9;
	Fri, 18 Dec 2026 16:43:00 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D969F1138B9
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 16:42:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B85E0457E8;
 Fri, 18 Dec 2026 16:42:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C5811F000DB;
 Fri, 18 Dec 2026 16:42:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797612173;
 bh=gPyD1q2d6ygoGEvgXIIRzUxsgiRscLP1sNzDindN/QE=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DUo6Hpu/cOBVxdl0pE8K5lJyGbINCiX6fWfEBBY4BFeFF0c/0dRyMwciOCYZq32Gu
 /VvqnbHeKz1FmENnjxpTFH3P7/usXmaao+QqAiTRhKDzcTLpQd6ZOzfGccp9I/BSDm
 yOtwtmI+C9WNtHvaJul3qocEPrMMyBjDDzbxGjkiwLGMYhCzcfdYmrf025hSer/GiD
 Ro5MUC8y6ebBlyPQbVl5vW2RbBb/DtUqHn1sQaVl+c4vuwiFEKHJg9dpSWOdbOKeJz
 pJx0u2+VfgP3t1iXOyW5bcHAWz34JmDQx3x6qWgOQ0zykZEEXR8xyz00nO+ETQwKSA
 j0g3Gu3FqqYWQ==
Message-ID: <sashiko-outbox-278195@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 12/13] dt-bindings: display: tegra: Document 8-bit
 CPU parallel interface
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218162507.144870-13-clamor95@gmail.com>
References: <20261218162507.144870-1-clamor95@gmail.com>
 <20261218162507.144870-13-clamor95@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 16:42:53 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: display: tegra: standalone dbi example is never
  validated
- [Low] dt-bindings: display: tegra: dbi description misidentifies
  parallel bus as SPI
--

commit 62ecd14a09e89ad8e1c91f11625fefcb415e0000
Author: Svyatoslav Ryhel <clamor95@gmail.com>

dt-bindings: display: tegra: Document 8-bit CPU parallel interface

This commit adds a DT binding schema for the Tegra20/30 display controller
MIPI DBI Type B interface and references it as a child node from the Tegra
display controller binding.

> diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra=
20-dbi.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra2=
0-dbi.yaml
> new file mode 100644
> index 0000000000000..e657c9eb3b744
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.=
yaml

[ ... ]

> +description: The display controller in Tegra20/30 SoCs features an
> +  8-bit SPI interface that closely resembles the MIPI DBI Type B
> +  protocol and is referred to as '8-bit CPU'. Each display controller
> +  provides two such interfaces, which can be used to send MIPI DCS
> +  commands to initialize and control the panel while image data is
> +  transmitted via 16/18/24-line RGB.

[Severity: Low]
Should this say "8-bit parallel interface" instead of "8-bit SPI
interface"?  MIPI DBI Type B is an Intel 8080-type parallel bus (SPI is
Type C), and Tegra DC separates parallel LCD mode (INIT_SEQUENCE_MODE_PLCD)
from serial SPI mode (INIT_SEQUENCE_MODE_SPI) in drivers/gpu/drm/tegra/dc.h.

[ ... ]

> +examples:
> +  - |
> +    #include <dt-bindings/gpio/gpio.h>
> +
> +    dbi {
> +        nvidia,interface =3D <0>;

[Severity: Low]
Does dt_binding_check ever validate this dbi example against
nvidia,tegra20-dbi.yaml?

Because the schema has no compatible, $nodename, or select, dtschema treats
it as select: false and only applies it via $ref from
nvidia,tegra20-dc.yaml.  With a bare dbi node here and no dbi child in the
dc example, schema or example regressions in dbi go undetected.

Wrapping this example in a nvidia,tegra20-dc parent node (or moving it into
the nvidia,tegra20-dc.yaml example) would ensure dt_binding_check exercises
the binding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218162507.1448=
70-1-clamor95@gmail.com?part=3D12
