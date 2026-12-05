Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 971B2606A322
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 01:05:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZjkyImM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D9C43113223;
	Sat,  5 Dec 2026 01:05:02 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 392BC10E8C4
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 01:04:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B1BC860224;
 Sat,  5 Dec 2026 01:04:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 241961F00936;
 Sat,  5 Dec 2026 01:04:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796432696;
 bh=eUW9hx5iO4SDLmxCsd0m9rOWtgWXfEbb8J2jrzx7buU=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=YZjkyImM8TEBYxNILUr3CTXFyBILerxA06nhm/RDPXdeyNKYTij2Z+aBJduPC+k1s
 UWfBqwCkbEf5FB2QnfAOuee7HBdMSvfF/GjR77wHDNsAMS/4qj+iIYBdiaJKXhkWyp
 GdU9cL7Kb/YwHYhoVTuXMRWw233XEQgX9ox3wKJkM3vsUnnuCNZt7Z+bE6wU4pdA1g
 PsuNZYDB2KhecStkmgY2m0psCwjShLfGvw4qPKZ0kpWDeFaOxwuEc0LhmjnrvjeB7E
 2v4SWfFH8Nuu+SwCHB76cxYhVo14z4wk2qxDb+UfKeDRle4wuV4/ZNFPPcWbcV9sn6
 7b073srxgm1Dg==
Message-ID: <sashiko-outbox-250881@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/6] dt-bindings: leds: backlight: Add Awinic AW99703
 backlight
To: "Luka Panio" <lukapanio@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 lee@kernel.org
In-Reply-To: <20261205005118.884885-3-lukapanio@gmail.com>
References: <20261205005118.884885-1-lukapanio@gmail.com>
 <20261205005118.884885-3-lukapanio@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 01:04:55 +0000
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: leds: backlight: brightness properties after vendor
  properties
--

commit e73a777362909b5241688863c1637a75fd178b6d
Author: Luka Panio <lukapanio@gmail.com>

dt-bindings: leds: backlight: Add Awinic AW99703 backlight

This commit adds the Devicetree binding schema for the Awinic AW99703
3-channel WLED backlight driver and updates MAINTAINERS.

> diff --git a/Documentation/devicetree/bindings/leds/backlight/awinic,aw99=
703.yaml b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.=
yaml
> new file mode 100644
> index 0000000000000..a08da356542ce
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml

[ ... ]

> +  awinic,pwm-input:
> +    description:
> +      The PWM input pin is connected and its duty cycle is combined with=
 the
> +      brightness set over I2C.
> +    type: boolean
> +
> +  default-brightness:
> +    maximum: 2047
> +
> +  max-brightness:
> +    maximum: 2047

[Severity: Low]
Should default-brightness and max-brightness be placed before the
awinic,* vendor-specific properties?

Documentation/devicetree/bindings/writing-schema.rst follows the property
ordering in dts-coding-style.rst, which groups standard properties before
vendor-prefixed ones.  Moving these two common.yaml properties above
awinic,ovp-microvolt keeps the schema consistent with that convention.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205005118.8848=
85-1-lukapanio@gmail.com?part=3D2
