Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBFF6606A32D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 10:09:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B0TDf8MU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2FCC710F915;
	Tue,  8 Dec 2026 10:09:03 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4CD9B10F900
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 10:08:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2CDB3608F7;
 Tue,  8 Dec 2026 10:08:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 960251F00936;
 Tue,  8 Dec 2026 10:08:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796724535;
 bh=d/pOW7knZAOz82mpnpWiE25PgL80UyUazJG8l4aiwlc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=B0TDf8MU1AN3eYQiSR2sAL4j9smupBBrbLMFieUvcaCw9X3eZ21gG8aAtJOXkdCld
 bmGw2xY2awLlfqoXJ8aHHIB86DVtroiyRZmkHpAcSYMHPNpzc0I7vquSCAPUHhFngA
 B0fz//MEcsnPqqh4lIXff6EBrxugBU8N31SiIMYl4W8utDRcyEP6QVbnye6+tdju3n
 V+Q3tgqRes2QyGHjdUCN8N64xQBvVcU9g9/BGogUUy0imoQhGgVK3gUZm+mdSLP+WR
 ex3ecQNUUTET0RPyj4r7mzGRioiytgYDGZKJ7qkCDouEu6DRn8pOQQf5t5FAPkaf7k
 mUsAszSjd1oxw==
Message-ID: <sashiko-outbox-256140@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 4/6] dt-bindings: gpu: Add CIX Sky1 Mali support
To: "Cunyuan Liu" <cunyuan.liu@cixtech.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261208095858.1370000-2-cunyuan.liu@cixtech.com>
References: <20261208094420.1363742-1-cunyuan.liu@cixtech.com>
 <20261208095858.1370000-2-cunyuan.liu@cixtech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 10:08:55 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: gpu: non-canonical property order in CIX Sky1
  example
--

commit af3fcd2d374ae28c9076fe2c12ea747e7117517d
Author: Cunyuan Liu <cunyuan.liu@cixtech.com>

dt-bindings: gpu: Add CIX Sky1 Mali support

This commit adds the CIX Sky1 Mali CSF GPU compatible, resource
constraints, and example node to the Arm Mali Valhall CSF DT binding.

> diff --git a/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.y=
aml b/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml
> index 8eccd4338a2b2..a93acc6d91ec8 100644
> --- a/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml
> +++ b/Documentation/devicetree/bindings/gpu/arm,mali-valhall-csf.yaml

[ ... ]

> @@ -196,4 +228,23 @@ examples:
>          power-domains =3D <&gpufreq>;
>      };
> =20
> +  - |
> +    #include <dt-bindings/clock/cix,sky1.h>
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/reset/cix,sky1-s5-system-control.h>
> +
> +    gpu@15010000 {
> +        compatible =3D "cix,sky1-mali", "arm,mali-valhall-csf";
> +        reg =3D <0x15010000 0x480000>;
> +        interrupts =3D <GIC_SPI 237 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 238 IRQ_TYPE_LEVEL_HIGH>,
> +                     <GIC_SPI 239 IRQ_TYPE_LEVEL_HIGH>;
> +        interrupt-names =3D "job", "mmu", "gpu";
> +        clocks =3D <&scmi_clk CLK_TREE_GPU_CLK_CORE>,
> +                 <&scmi_clk CLK_TREE_GPU_CLK_STACKS>;
> +        clock-names =3D "core", "stacks";

[Severity: Low]
Should clocks and clock-names be placed before interrupts and
interrupt-names here?  Canonical DT binding property order puts clocks
before interrupts, matching the preceding mediatek,mt8196-mali example.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208094420.1363=
742-1-cunyuan.liu@cixtech.com?part=3D4
