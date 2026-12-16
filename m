Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B93C60A2601
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:07:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g6p1NPOC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F63C10E9E0;
	Wed, 16 Dec 2026 16:07:13 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 05EE610E9C4
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 16:07:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2FB2562C66;
 Wed, 16 Dec 2026 16:07:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A690A1F01574;
 Wed, 16 Dec 2026 16:07:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797437225;
 bh=n27R95x5fdpWvhF++OGmvHSjwZdk99ptm3EwJI00awo=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=g6p1NPOCzf0PoOFO91Lvps5Ar5pMU/JH5Rlvd10vMymjR6fR0FiiKWwiGJ7v/fmpu
 ylwAYa7Kj7ZuA1uAqxVMAfVF+5RKeJepg9My1857v/g9onZUDotaym9fhDt4l9grx4
 NIao9K2A6tExwrJie4FU4wbmwKUuXLs3504HG3H/DqDt+yGwb/4eULjLfcjxBIj0qN
 1GWt6F7paw6nlCwRGsSlLowv/PtBE1jlIGP+s8GL6uciL90okaBoVk6D+2CAwzgKgw
 XB1U7YLYtTNLx/kBsHprbAIv06NfYu6CuRWGFhbK6mV0qbPsBr8toIZ7RVuSOFbTcc
 umSAyp7G791Wg==
Message-ID: <sashiko-outbox-273414@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 12/13] dt-bindings: display: tegra: Document 8-bit
 CPU parallel interface
To: "Svyatoslav Ryhel" <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216154956.405944-13-clamor95@gmail.com>
References: <20261216154956.405944-1-clamor95@gmail.com>
 <20261216154956.405944-13-clamor95@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 16:07:05 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: display: tegra: standalone dbi example is never
  validated
- [Low] dt-bindings: display: tegra: unused bridge_input label in dbi
  example
--

commit 4f9d4883e8f45957a561a5260adc5c2c622d4500
Author: Svyatoslav Ryhel <clamor95@gmail.com>

dt-bindings: display: tegra: Document 8-bit CPU parallel interface

This commit adds a DT binding schema for the Tegra20/30 display controller
MIPI DBI Type B interface and references it as a child node in the Tegra
display controller binding.

> diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra=
20-dbi.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra2=
0-dbi.yaml
> new file mode 100644
> index 0000000000000..fff34e58756f2
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dbi.=
yaml
> @@ -0,0 +1,97 @@

[ ... ]

> +examples:
> +  - |
> +    #include <dt-bindings/gpio/gpio.h>
> +
> +    dbi {
> +        nvidia,interface =3D <0>;

[Severity: Low]
Is this standalone dbi example ever validated by dt_binding_check?

Because nvidia,tegra20-dbi.yaml has no compatible, $nodename, or select
property, dtschema defaults to select: false and only applies it via $ref.
The only $ref is in nvidia,tegra20-dc.yaml, whose example omits dbi, so
neither schema validates this bare dbi node and errors can go unnoticed.

Moving this dbi node into the example in nvidia,tegra20-dc.yaml would
ensure dt_binding_check exercises the schema.

[ ... ]

> +            port@0 {
> +                reg =3D <0>;
> +
> +                bridge_input: endpoint {
> +                    remote-endpoint =3D <&dpi_output>;
> +                };
> +            };

[Severity: Low]
Can the unused bridge_input label be dropped here?  It is never referenced
in this example, which violates the guidance in writing-schema.rst and
fails scripts/dtc/dt-check-style in strict mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216154956.4059=
44-1-clamor95@gmail.com?part=3D12
