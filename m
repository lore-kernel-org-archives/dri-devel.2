Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F4B1606A320
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 01:54:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=afKMPjT9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9AFE010E18A;
	Fri, 25 Dec 2026 01:54:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 49A3910E18A
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 01:54:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E82264008F;
 Fri, 25 Dec 2026 01:54:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C2821F000D9;
 Fri, 25 Dec 2026 01:54:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798163666;
 bh=knGUh1JwWYbcpXQou1T7JxzLKcZC6Xkgyo3ec8tWef8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=afKMPjT9xI88jjFR2FjmfLI9ZjD3NEXDwuU36XBgXtK7lPcnlMs/02Rk46gzWRD9J
 1/1eiYPrT7CjGpfrrcobSbphKwOdXlAkHSqKSmfaAtRLqKfDI43cZ8qg2/xBxKQ1Mi
 IrN6U8A4aunhxbVhpcLc7I3B3gpI23HQusxuStyfOSbDweBi1wGLooWIJuwdT0/oGZ
 zVvayBfO8ck7EXQBa5WAlBrktXTBsF91nxNGe54kWqlh1ddr5Sd2d05to4Q/OZQCry
 n2k/zDOw3k+wf7XXRy0GX1xdJYTQn9vUjtDKGLTwgDSBu4vUMbdQ7mT0EPMU4Sxz7k
 6aQJ3I0FWFkIg==
Message-ID: <sashiko-outbox-287835@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/6] dt-bindings: gpio: waveshare,dsi-touch-gpio: Add
 Freenove panel MCU
To: "Zhentao Lin" <173039613@qq.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <tencent_49BD7960DC94E7590A3D93B7637850EBBF0A@qq.com>
References: <tencent_DE2C9B9ED1DA7F3C68F4DDDFD630CCCAD909@qq.com>
 <tencent_49BD7960DC94E7590A3D93B7637850EBBF0A@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 01:54:26 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: gpio: bare panel model compatible used for Freenove
  MCU
--

commit 268c3c50d4f9090f2a9b16827b4fc3459783f31b
Author: Zhentao Lin <173039613@qq.com>

dt-bindings: gpio: waveshare,dsi-touch-gpio: Add Freenove panel MCU

This commit updates the Waveshare DSI touch GPIO controller binding to also
document the compatible string for the Freenove FNK0118C panel MCU.

> diff --git a/Documentation/devicetree/bindings/gpio/waveshare,dsi-touch-g=
pio.yaml b/Documentation/devicetree/bindings/gpio/waveshare,dsi-touch-gpio.=
yaml
> index 091e1fffcd476..7423094c5352c 100644
> --- a/Documentation/devicetree/bindings/gpio/waveshare,dsi-touch-gpio.yaml
> +++ b/Documentation/devicetree/bindings/gpio/waveshare,dsi-touch-gpio.yaml
> @@ -4,18 +4,21 @@
[ ... ]
>  description:
>    Waveshare DSI TOUCH panel kits contain separate GPIO controller for to=
ggling
> -  power supplies and panel / touchscreen resets.
> +  power supplies and panel / touchscreen resets. The Freenove FNK0118C p=
anel
> +  uses an MCU implementing the same register map.
> =20
>  properties:
>    compatible:
> -    const: waveshare,dsi-touch-gpio
> +    enum:
> +      - freenove,fnk0118c
> +      - waveshare,dsi-touch-gpio

[Severity: Low]
Should the compatible string for the Freenove MCU include a component suffix
(such as freenove,fnk0118c-gpio or freenove,fnk0118c-mcu) rather than the
bare panel model freenove,fnk0118c?

FNK0118C is the model for the whole DSI panel kit, which has separate
devices (panel, touchscreen, and I2C MCU).  Following writing-bindings.rst,
sub-components of a larger device should include the component role in their
compatible, as waveshare,dsi-touch-gpio does here.

Since Devicetree compatibles are ABI, claiming the bare freenove,fnk0118c
for the companion MCU misidentifies the sub-component and prevents it from
being used for the panel itself without a schema collision.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_DE2C9B9ED1D=
A7F3C68F4DDDFD630CCCAD909@qq.com?part=3D2
