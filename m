Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 487C8606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 02:36:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WvCFGxKo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AE92210EA6F;
	Wed, 23 Dec 2026 02:36:15 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 65B1410EA6F
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 02:36:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EF1404300E;
 Wed, 23 Dec 2026 02:36:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 933E81F000D9;
 Wed, 23 Dec 2026 02:36:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797993368;
 bh=GXWvn1fe/NFFdw8Afgv97SA7oZzglNyvfAsOoCLSs/c=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=WvCFGxKotlt6ywY7AwrSXNvG9UvV1oX9BHcEcfeCZeWuQUg3TTuWRBC/QRS3QjgVF
 w/5mH32jC0GgkGtMVTpFNiXpUuAFDBwBkhXdE5t5SbiXmChYH7fNS1AhAelfPsOc6Y
 jkLmVHIluVAZT1Pfr5PkSC2vlKOAjayKeqynmRVDaiGKuDJdWMXxhAx7rLefaBJhlp
 BkCGGy4Q8lqHyEqfVBWKKilEiJM7Rl1Vs4Gr3J1aR6KWFTnxy9NtDWWMKHAmy9tXwC
 NBfSQVjCHBoVecBMfDgns/gepE/UbvrOY3ar46TWY5K+vw90x6D/rPlaUwfHiBmLP0
 OAevqgiHQOIRA==
Message-ID: <sashiko-outbox-285277@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/6] dt-bindings: gpio: waveshare,dsi-touch-gpio: Add
 Freenove panel MCU
To: "Zhentao Lin" <173039613@qq.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-gpio@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <tencent_7A8CC8724B4BBD67F5765D0F6E7DA0B75307@qq.com>
References: <tencent_3C94F3588A3C2BB563790CEA93BC85631C0A@qq.com>
 <tencent_7A8CC8724B4BBD67F5765D0F6E7DA0B75307@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 02:36:08 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: gpio: overly generic compatible freenove,panel-mcu
  omits model
--

commit 294716db333b8e5ff81b9e8e4cc59ffa66414ed1
Author: Zhentao Lin <173039613@qq.com>

dt-bindings: gpio: waveshare,dsi-touch-gpio: Add Freenove panel MCU

This commit documents the freenove,panel-mcu compatible string in the
Waveshare DSI touch GPIO controller binding for the MCU on the Freenove
FNK0118C DSI panel.

> diff --git a/Documentation/devicetree/bindings/gpio/waveshare,dsi-touch-g=
pio.yaml b/Documentation/devicetree/bindings/gpio/waveshare,dsi-touch-gpio.=
yaml
> index 091e1fffcd476..bd57d5f9948fa 100644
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
> +      - freenove,panel-mcu
> +      - waveshare,dsi-touch-gpio

[Severity: Low]
Should the freenove,panel-mcu compatible string include the FNK0118C
model name (for example, freenove,fnk0118c-mcu or freenove,fnk0118c-gpio)?

Documentation/devicetree/bindings/writing-bindings.rst asks for specific,
device-based compatibles rather than generic names for components of a
larger device.  Since a compatible string is permanent DT ABI, using a
generic name risks collisions if Freenove ships other panels with
different MCUs, register layouts, or I2C protocol quirks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_3C94F3588A3=
C2BB563790CEA93BC85631C0A@qq.com?part=3D2
