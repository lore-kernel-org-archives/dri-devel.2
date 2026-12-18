Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92CDF606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:27:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5orfaoo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F3A2210F2A9;
	Fri, 18 Dec 2026 23:26:58 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D0F57113B89
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:26:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E777C61330;
 Fri, 18 Dec 2026 23:26:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53EC21F000D9;
 Fri, 18 Dec 2026 23:26:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797636404;
 bh=3DvLa3fLoh716nwJvbTWGQAQ003Ad+l5v9Rlr/Oef+o=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=N5orfaooaEx4wM2uT2rWa+LgLwNudz1ax9M+W39TAyiN7Z6A9FEMVSOfitquuLA2h
 ckLsPJy2M0z2R19hwU71x8uAhggtDIqWvfcMfVBmCEr5wBPo0a5cgyQL0u4iJ8AcxX
 +coVgeKV4ny5r/vH47C4MFNMUF5FfCP/9WZXX/rPxZkHvq+8uUEPZeE+8qO6aFyEOf
 Nl9U6PcZyIcAJzKoHAjquXw6bz5zxSe7jJ9ftrfDFU8B3nVvUJBTNVXMgaKudc9L7R
 zk+gQPmKfW6/SSlq+nvk8gpPYdoZ7/+fCTEQVc47cpkDOO2YJsc8AzMWE/nqLM11Ne
 vOvqr4Vs31bJQ==
Message-ID: <sashiko-outbox-278777@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v16 02/70] dt-bindings: display: msm: gpu: describe the
 A5xx GX and rail power domains
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-cpr3-gfx-v16-2-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-2-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 23:26:43 +0000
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
- [Low] dt-bindings: gpu.yaml nested if/then omits power-domain-names
  minItems
--

commit 549173104e11c0d122ad9470eb45d9ddcf14fdf1
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

dt-bindings: display: msm: gpu: describe the A5xx GX and rail power domains

This commit updates the Adreno GPU binding to allow A508, A509, A512, A530
and A540 nodes to list up to three power domains (gx, cpr, mx) and requires
power-domain-names when more than one domain is specified.

> diff --git a/Documentation/devicetree/bindings/display/msm/gpu.yaml b/Doc=
umentation/devicetree/bindings/display/msm/gpu.yaml
> index 3c90a09febe70..4142c78d5160e 100644
> --- a/Documentation/devicetree/bindings/display/msm/gpu.yaml
> +++ b/Documentation/devicetree/bindings/display/msm/gpu.yaml

[ ... ]

> @@ -297,6 +302,40 @@ allOf:
>              - const: core
>                description: GPU Core clock
>=20
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            pattern: '^qcom,adreno-5(08|09|12|30|40)\.[0-9]+$'
> +    then:
> +      properties:
> +        power-domains:
> +          minItems: 1
> +          items:
> +            - description: GX power domain
> +            - description: CPR performance domain of the GPU rail
> +            - description: MX performance domain
> +        power-domain-names:
> +          minItems: 1
> +          items:
> +            - const: gx
> +            - const: cpr
> +            - const: mx
> +      if:
> +        properties:
> +          power-domains:
> +            minItems: 2
> +        required:
> +          - power-domains
> +      then:
> +        required:
> +          - power-domain-names

[Severity: Low]
Should this nested then branch also raise minItems on power-domain-names?

Because power-domain-names keeps minItems: 1 and dtschema validates array
lengths independently, a node with three power-domains entries and only
power-domain-names =3D "gx" still passes validation.  Any unnamed performan=
ce
domains beyond the length of power-domain-names would then be silently skip=
ped
by a driver that looks them up by name.

Pairing matching minItems constraints for two and three domains (for example
via separate conditionals or oneOf) would reject truncated name lists.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-cpr3-gfx-v=
16-0-34de6f321794@oss.qualcomm.com?part=3D2
