Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B48A8606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:43:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DLRpxam5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1DEF910E304;
	Tue, 15 Dec 2026 13:43:43 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A53FA10E411
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:43:37 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 76CF64063C;
 Tue, 15 Dec 2026 13:43:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A89A1F01564;
 Tue, 15 Dec 2026 13:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797342217;
 bh=FH2xIf0BOqhtHE8xoSSMXa5trAv6wuyl1aFa9cz7Bhw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=DLRpxam5uI7puwN7+ZayvPSA9oAXwgBOHVpKDAtZURRMobSmjGIlM/Bi519JmFZ63
 Z2Cx3YnVsKqGSqMx0PYu3PEHhgVTC6W5UFq9b0QsO2v+h6nT34gbtti4qwLUtPAOFI
 4kdEkyg9uNTyCoDnuvFlmwyH6xPLC1VqhcR9b9hnskXQ1uJP6nf928M6By3XAxeRIw
 1BkZyevLyKlrt3Nw4xi52YLF1+boxhosti6dV9K57BGh6/JMdbTMKk+uhCnJA+r9+T
 9zl88Z/9Ju8WsSLz9ReK7VBdJVQY9kAqttT/saEaJJzJM0FbuMKtBMzUoK1SjZB9Tr
 LCDc6m0MTlSUQ==
Message-ID: <sashiko-outbox-270703@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/17] dt-bindings: display/msm: Document A845 GPU
 and GMU
To: "Akhil P Oommen" <akhilpo@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-hawi-gpu-v2-10-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-10-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 13:43:36 +0000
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: display/msm: duplicate reg and clock schema for
  A845/A850 GMU
--

commit 9773eded65d1c4330a25ea1f64096a9713900bc1
Author: Bhaskar Reddy Valluru <bvalluru@qti.qualcomm.com>

dt-bindings: display/msm: Document A845 GPU and GMU

This commit adds the Adreno 845 GPU and GMU compatibles to the MSM
display device tree bindings, defining its register, clock, and power
domain constraints.

> diff --git a/Documentation/devicetree/bindings/display/msm/gmu.yaml b/Doc=
umentation/devicetree/bindings/display/msm/gmu.yaml
> index 12d9e959bb7d9..b0f188dc7c5bf 100644
> --- a/Documentation/devicetree/bindings/display/msm/gmu.yaml
> +++ b/Documentation/devicetree/bindings/display/msm/gmu.yaml
> @@ -402,6 +402,42 @@ allOf:
>              - const: memnoc
>              - const: hub
> =20
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: qcom,adreno-gmu-845.0
> +    then:
> +      properties:
> +        reg:
> +          items:
> +            - description: Core GMU registers
> +        reg-names:
> +          items:
> +            - const: gmu
> +        clocks:
> +          items:
> +            - description: GPU AHB clock
> +            - description: GMU clock
> +            - description: GPU CX clock
> +            - description: GMU HUB clock
> +            - description: GPU SMMU vote clock
> +            - description: GPU MXG AHB clock
> +        clock-names:
> +          items:
> +            - const: ahb
> +            - const: gmu
> +            - const: cxo
> +            - const: hub
> +            - const: smmu_vote
> +            - const: mxg_ahb
> +        power-domains:
> +          minItems: 3
> +          maxItems: 3
> +        power-domain-names:
> +          minItems: 3
> +          maxItems: 3
> +
>    - if:
>        properties:
>          compatible:

[Severity: Low]
Can the reg, reg-names, clocks, and clock-names properties be shared with
the adjacent qcom,adreno-gmu-850.1 block using a single enum conditional?

Both compatibles have identical register and clock lists and only differ
in power-domains count.  Duplicating the block risks the two definitions
drifting out of sync, and factoring shared properties into an enum matches
the existing qcom,adreno-gmu-640.1 / qcom,adreno-gmu-650.2 pattern here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-hawi-gpu-v=
2-0-25da554ab8bb@oss.qualcomm.com?part=3D10
