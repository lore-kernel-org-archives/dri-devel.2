Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D7AC606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NT9izdDL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C6C210E37B;
	Wed, 23 Dec 2026 12:10:47 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EAE4910E37B
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:10:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 93F2D42D6B;
 Wed, 23 Dec 2026 12:10:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C4ED1F000DA;
 Wed, 23 Dec 2026 12:10:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798027841;
 bh=CPqGl8VZ8PBbfcR7EDONRkocYWIf6RRyEeeHedo+8oI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=NT9izdDL4ITmtnWHy4z/YKZqTs+W6Ks1YaiYgJnnXxIxpBYmURSeH/sd6vQ7s5CxZ
 lzd8jdk/UFMqu1cwgCK+EsQMglrp1V+rizuX8OBjUp8zi88AXcQz6EZCvFLwsCq2+v
 vxoqmm/26yQ3W2GqK9SFMR01dxPaMEWN+PeOiikKEwX0/t9v3cRYZ3nsf5wZkm/ksZ
 M3tw3yxrDoqOo5Es/hMmIKT+Fqe2lJP9dMinVfYg+6KLFgg1FkK+myW8/KH+x0LD+k
 KMoc1EoQllhAV5fmxzYYjPsvhPrD5XXxdbg+IssACd/TLKUaMntCaRDfG82ZekYI3E
 293S//bLch+bQ==
Message-ID: <sashiko-outbox-286061@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 03/13] dt-bindings: display: renesas,rzg2l-du: Add
 support for RZ/G3E SoC
To: "Tommaso Merciai" <tommaso.merciai.xr@bp.renesas.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org, wsa+renesas@sang-engineering.com
In-Reply-To: <0060e9d872a2e12bd18c7eb2f0c9d6d24225cb2b.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
References: <cover.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
 <0060e9d872a2e12bd18c7eb2f0c9d6d24225cb2b.1798024270.git.tommaso.merciai.xr@bp.renesas.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 12:10:40 +0000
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,NORMAL_HTTP_TO_IP,NUMERIC_HTTP_ADDR,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: display: renesas,r9a09g047-du allows invalid
  port@1/port@2 mixes
--

commit af6ffae650c9db068641163d2f8236f0570bdfdf
Author: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

dt-bindings: display: renesas,rzg2l-du: Add support for RZ/G3E SoC

This commit adds the renesas,r9a09g047-du compatible string and port
definitions for the RZ/G3E SoC Display Unit, while forbidding port@3 on
existing SoCs.

> diff --git a/Documentation/devicetree/bindings/display/renesas,rzg2l-du.y=
aml b/Documentation/devicetree/bindings/display/renesas,rzg2l-du.yaml
> index 5c9b15a09deed..14315b2898e13 100644
> --- a/Documentation/devicetree/bindings/display/renesas,rzg2l-du.yaml
> +++ b/Documentation/devicetree/bindings/display/renesas,rzg2l-du.yaml

[ ... ]

> @@ -146,11 +149,33 @@ allOf:

[ ... ]

> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: renesas,r9a09g047-du
> +    then:
> +      properties:
> +        ports:
> +          properties:
> +            port@0:
> +              description: DSI
> +            port@1:
> +              description: DPAD
> +            port@2:
> +              description: LVDS 0
> +            port@3:
> +              description: LVDS 1
> +
> +          required:
> +            - port@0
> +            - port@3

[Severity: Low]
Should port@1 and port@2 be mutually exclusive for renesas,r9a09g047-du?

LCDC0 has port@0 (DSI), port@2 (LVDS 0), and port@3 (LVDS 1), whereas
LCDC1 has port@0 (DSI), port@1 (DPAD), and port@3 (LVDS 1).  Leaving
port@1 and port@2 optional lets dt_binding_check accept both a 4-port
node and a 2-port node that match neither LCDC instance.

It also leaves undocumented that LCDC1's single-channel LVDS uses port@3
rather than port@2.  A oneOf under ports requiring port@1 with
port@2: false, or port@2 with port@1: false, would enforce both hardware
topologies and clarify the per-instance mapping.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798024270.gi=
t.tommaso.merciai.xr@bp.renesas.com?part=3D3
