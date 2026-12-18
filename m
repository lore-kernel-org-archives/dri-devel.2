Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72578606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EOGsKkas
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E102910F10B;
	Fri, 18 Dec 2026 11:40:23 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 41FEF113606
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:40:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D986641272;
 Fri, 18 Dec 2026 11:40:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7835C1F000D9;
 Fri, 18 Dec 2026 11:40:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797594017;
 bh=/VXnGoybCceAJ49cp8bbCvTGUj7Jz+VrULNeVjiTWZ4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=EOGsKkasWLXrWO5spvZdnk41Gl/TNS+brPPUm96NZbtEIKJOa4bNmhZStmKYd/mnZ
 ZbnJ3uEFMxlpXv7vZNg4iw89jjhc+FdQD2+x2wSoaME7+nC3/uykQrTuRBPQTn8/hA
 2YYDAnAUiMhDGaTRo4f0F40LOJm9JE/G6g07C/E3ARSPu/cBBJJBiBF/C+/EFijRKv
 gZB8fEW+rV18hFEq5wd2UZIUzG2KZiIBG1J0RzjpqmIpakYGAkyf01s4Eq9IaVj7tK
 UYhsiVzz3JTABNMugiYPEp7pK1zgX/VNzfMT/lUqHAAaysdVppJW1A2hav+hmgemSP
 4H3w02cJLfpmA==
Message-ID: <sashiko-outbox-277472@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/5] dt-bindings: gpu: Add CIX Sky1 Mali support
To: "Cunyuan Liu" <cunyuan.liu@cixtech.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261218113245.3008548-4-cunyuan.liu@cixtech.com>
References: <20261218113245.3008548-1-cunyuan.liu@cixtech.com>
 <20261218113245.3008548-4-cunyuan.liu@cixtech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 11:40:17 +0000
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: gpu: non-canonical property order in CIX Sky1
  example
--

commit ce8e37d7f8502dce7905fb2006dfdd7860aa07c8
Author: Cunyuan Liu <cunyuan.liu@cixtech.com>

dt-bindings: gpu: Add CIX Sky1 Mali support

This commit adds the cix,sky1-mali compatible string, a resets property,
Sky1 resource constraints, and an example node to the ARM Mali Valhall CSF
binding.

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
> +        resets =3D <&s5_syscon SKY1_GPU_RESET_N>;
> +        power-domains =3D <&smc_devpd 21>;
> +    };

[Severity: Low]
Should clocks and clock-names be listed before interrupts and
interrupt-names here?  DT binding examples follow the canonical property
order (compatible, reg, clocks, clock-names, interrupts, interrupt-names,
power-domains), as in the adjacent mediatek,mt8196-mali example.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218113245.3008=
548-1-cunyuan.liu@cixtech.com?part=3D3
