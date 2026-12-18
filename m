Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2366606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:25:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Itl96UxX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 455E7113B81;
	Fri, 18 Dec 2026 23:24:57 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 40D52113B81
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:24:51 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BA1F961369;
 Fri, 18 Dec 2026 23:24:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E92E1F000D9;
 Fri, 18 Dec 2026 23:24:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797636290;
 bh=0IV92FMjEAtsgyyl7CHvflji2+IlBMDQ4uXE4F31si0=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=Itl96UxXh5UUCadeTS36X3FUUfrnWeo7WYxv6TqD/hMLDAmr7t7xiIE5oYpVx5gsX
 S/yGXUb6sJ16BVnYHcC0r259XjBbPuhtjq15oI2n4hhd+QHaVJPCpYe01AXdK1nXEc
 UDirUaE52fbW4n9k9q7aO0lq5gM87L5JOKm90NPMjT8xddNmhzPJzs35swIpuwWqaM
 OUO5E4p+CTIuUmFA6Tz4Z7jn7TQ08JKiUAMNlZL5DDhig1hO87jp665b0pkstywJiM
 eW/+iHnm4vXJKiFKbwvZXHe3K/cM7Jx3TDni8+HTzqZ6vApeTc1UkEXhVZpHVA3sWC
 ho8tqtwhrms7Q==
Message-ID: <sashiko-outbox-278769@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 15/70] dt-bindings: soc: qcom: cpr3: add the CPRh
 controllers
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-15-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-15-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:24:49 +0000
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Low] dt-bindings: soc: qcom: cpr3: list clocks before interrupts in
  properties
- [Low] dt-bindings: soc: qcom: cpr3: constrain nvmem-cells count per
  compatible
- [Low] dt-bindings: soc: qcom: cpr3: disallow non-CPRh props or split
  CPRh schema
- [Low] dt-bindings: soc: qcom: cpr3: remove unused irq.h include from
  examples
- [Low] dt-bindings: soc: qcom: cpr3: remove stray leading zero in
  example reg
--

commit abaaac48f7c09549434d81adee3f3f400a07e77c
Author: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.or=
g>

dt-bindings: soc: qcom: cpr3: add the CPRh controllers

This commit adds a Device Tree binding schema for the Qualcomm CPR-Hardened
(CPRh) controllers on MSM8998, SDM630, and SDM660, along with their per-SoC
eFuse nvmem cell lists and an MSM8998 example.

> diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml b/=
Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
> new file mode 100644
> index 0000000000000..cc26bddd0b01b
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
> @@ -0,0 +1,375 @@

[ ... ]

> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: CPR reference clock

[Severity: Low]
Should clocks be listed before interrupts here?  The canonical DT binding
property order puts clocks ahead of interrupts.

> +
> +  vdd-supply:
> +    description: Autonomous Phase Control (APC) or other power supply

[Severity: Low]
Should interrupts and vdd-supply be disallowed for the CPRh compatibles, or
should CPRh live in its own binding schema?

CPRh runs the voltage closed loop in hardware and does not use interrupts or
a software-controlled vdd-supply, so leaving both allowed lets invalid CPRh
nodes pass validation.  Splitting CPRh into a separate schema would also
avoid piling per-compatible allOf conditionals into one file.

[ ... ]

> +  nvmem-cells:
> +    description: Cells containing the fuse corners and revision data
> +    minItems: 6
> +    maxItems: 40
> +
> +  nvmem-cell-names:
> +    minItems: 6
> +    maxItems: 40

[Severity: Low]
Should each per-SoC allOf branch also constrain the nvmem-cells count to
match nvmem-cell-names?

The shared nvmem-consumer.yaml schema does not enforce equal array lengths
between nvmem-cells and nvmem-cell-names, so a node with missing or extra
eFuse cell entries would still pass dtbs_check.  The top-level minItems of 6
also does not match any compatible here (32, 34, and 40 cells).

[ ... ]

> +    #include <dt-bindings/clock/qcom,gcc-msm8998.h>
> +    #include <dt-bindings/interrupt-controller/irq.h>

[Severity: Low]
This isn't a bug, but dt-bindings/interrupt-controller/irq.h is unused in
the example and can be dropped.

[ ... ]

> +    apc_cprh: power-controller@179c8000 {
> +        compatible =3D "qcom,msm8998-cprh";
> +        reg =3D <0x0179c8000 0x4000>, <0x0179c4000 0x4000>;

[Severity: Low]
Both reg base addresses have a stray leading zero (9 hex digits instead of
8), unlike the power-controller@179c8000 unit address; they should be
0x179c8000 and 0x179c4000.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D15
