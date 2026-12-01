Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF02606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 20:28:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZYbmrFcE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 07ADF10FCF7;
	Tue,  1 Dec 2026 20:28:01 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A961F10FCF7
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 20:27:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 168A461364;
 Tue,  1 Dec 2026 20:27:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7348C1F00893;
 Tue,  1 Dec 2026 20:27:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796156874;
 bh=NFUTR9pq76qcZvRby2NGMOP1Kw+P/A9AJ4MuMEMBAKI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ZYbmrFcEfBkMEpJ3IQtZxWmxwtVsuKjcRzQRn+4iYttvfww7pBmdJ3sLBYW2k/lcb
 c2IuVlXuNnnNVX0wcobtmv/9fgSXtu0DOzns8s+6y68+BzJZjLgpProkIc3xnn5FiN
 m8mUtGv6wvyjtnWfY0JPTPiyIKFnYTjJEVsrP8L4/D7WohoGr3cACcL3qz0uJS7T2g
 efMXe0rub+3vRzPRFgSFqFGJqHvpXOfJiFQyyFQ8bIOgh/Fo7+NcKku7aaklSmVQKL
 VlesfUZeQ9dzuyOyLvJFJLOXR02+G0i7r3zt2apJc9UVMvcTTXkJ1YedfoDHP1ALX/
 duoNMlZP+2cUg==
Message-ID: <sashiko-outbox-244202@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 02/13] dt-bindings: soc: amlogic:
 meson-gx-hhi-sysctrl: Add #phy-cells
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org,
 linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org,
 vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-2-5ccdf57a6cf5@aliel.fr>
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-2-5ccdf57a6cf5@aliel.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 20:27:54 +0000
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: soc: amlogic: missing phy constraint for gxbb and
  gxl compatibles
--

commit ea6ad9b4381c3ce81b3b9f7c71af326d4010fd03
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

dt-bindings: soc: amlogic: meson-gx-hhi-sysctrl: Add #phy-cells

This commit adds the #phy-cells property and SoC-specific HHI system
controller compatibles for GXBB, GXL, and G12A so the system controller
can act as the HDMI TX PHY provider.

> diff --git a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-=
gx-hhi-sysctrl.yaml b/Documentation/devicetree/bindings/soc/amlogic/amlogic=
,meson-gx-hhi-sysctrl.yaml
> index 285edac4c0821..f277e22a98ffe 100644
> --- a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-=
sysctrl.yaml
> +++ b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-hhi-=
sysctrl.yaml

[ ... ]

> @@ -80,12 +93,14 @@ allOf:
> =20
>          power-controller: false
>          phy: false
> +        "#phy-cells": false
> =20
>    - if:
>        properties:
>          compatible:
>            contains:
>              enum:
> +              - amlogic,meson-g12a-hhi-sysctrl
>                - amlogic,meson-gx-hhi-sysctrl
>      then:
>        properties:

[Severity: Low]
Should amlogic,meson-gxbb-hhi-sysctrl and amlogic,meson-gxl-hhi-sysctrl
also constrain the phy child node in allOf?

Top-level properties defines phy as a bare type: object, and every other
compatible either constrains it to a PHY schema or sets phy: false.
Leaving the new GXBB and GXL compatibles out of both rules allows
arbitrary unvalidated phy child nodes under those system controllers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-meson-drm-=
create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr?part=3D2
