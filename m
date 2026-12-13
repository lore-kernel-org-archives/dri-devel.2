Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27BC1606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 08:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O1O4Dh+8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B3F710E17B;
	Sun, 13 Dec 2026 08:47:53 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 81D5710E17B
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 08:47:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id AE95F60613;
 Sun, 13 Dec 2026 08:47:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9601E1F00936;
 Sun, 13 Dec 2026 08:47:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797151665;
 bh=VuWuIDt90MP1bIWU4XzmspDyL80POXG18SXawWxJezk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=O1O4Dh+8gMwlIUjUzxB2CageB7KeM81HMSMPQ+wRvA77FuMES8eIBEKI7H6K/zjNj
 13y/e4krP5U4rMmm0nqOAcmh7gHU2EoFkh1eG1BpTtdnMTcfd56GdBCE2iXV/0W6Qt
 4JZNKwdtt/XTpMBcnlQSFotF6Rcoh/mB0z2HN18NEs4J1icV9vy6skksn9JIRNqRw+
 zep/1F/0pPibc0i96sbh6ReSrfrThw3+bcrzxvQGrEelC5MDqRpSv9Q6/EE1uIKURW
 DPAXCOj9imO+nLKVP0NmqVhjTWsk2XsB9SnzoXouAoY6XnOiWlSuzxxCif8gggc9b0
 QpDFjNyupAc5Q==
Message-ID: <sashiko-outbox-266473@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/7] dt-bindings: media: Add the MediaTek MT6983 video
 encoder engines
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261213-aries-vcp-v1-3-29d691be3039@yahoo.com>
References: <20261213-aries-vcp-v1-0-29d691be3039@yahoo.com>
 <20261213-aries-vcp-v1-3-29d691be3039@yahoo.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 08:47:44 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] dt-bindings: media: interrupts ordered before clocks in MT6983
  VENC schema
- [Low] dt-bindings: media: filename and $id mismatch single compatible
  string
--

commit 8128c0ea6fbe267d5d21a7c3911c24689335e817
Author: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

dt-bindings: media: Add the MediaTek MT6983 video encoder engines

This commit adds a Device Tree binding schema for the MediaTek MT6983
video encoder engines.

> diff --git a/Documentation/devicetree/bindings/media/mediatek,mt6983-venc=
.yaml b/Documentation/devicetree/bindings/media/mediatek,mt6983-venc.yaml
> new file mode 100644
> index 0000000000000..f7922f67e82ed
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/mediatek,mt6983-venc.yaml
> @@ -0,0 +1,74 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/media/mediatek,mt6983-venc.yaml#

[ ... ]

> +properties:
> +  compatible:
> +    const: mediatek,mt6983-venc-engine

[Severity: Low]
Should the filename and $id match the single compatible string
mediatek,mt6983-venc-engine?

Per Documentation/devicetree/bindings/writing-bindings.rst, a binding
with a single compatible should be named after it (vendor,device.yaml),
so this would be mediatek,mt6983-venc-engine.yaml unless the compatible
is mediatek,mt6983-venc.

[ ... ]

> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: Encoder engine clock
> +      - description: Bus bridge clock
> +      - description: Bus bridge SRAM clock
> +
> +  clock-names:
> +    items:
> +      - const: venc
> +      - const: gals
> +      - const: gals-sram

[Severity: Low]
Should clocks and clock-names be ordered before interrupts here?

The canonical property order in DT bindings places clocks and
clock-names ahead of interrupts (and power-domains after interrupts).
The required list and the video-codec@17020000 example node also list
interrupts before clocks and clock-names.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-vcp-=
v1-0-29d691be3039@yahoo.com?part=3D3
