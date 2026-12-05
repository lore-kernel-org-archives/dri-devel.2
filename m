Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB6C606A322
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 01:01:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LgdQ3FYI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 139EB10E412;
	Sat,  5 Dec 2026 01:01:28 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D356B10E412
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 01:01:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 96555445CD;
 Sat,  5 Dec 2026 01:01:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30D311F0092B;
 Sat,  5 Dec 2026 01:01:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796432481;
 bh=Y+jGuKJ/MzBJtTUHLxR0y6tftB/hgJW4KvqzZtYzHwM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=LgdQ3FYIbzmcfY45ZGsbK3TJ00MkmWOIgUc5jiJ9gbGsPp+MktVOuRMiNBKaRqAgh
 ZklT5GmRFw1E7RiF4jXfjq1x5wCUDiDQh+673grFlEIYIYADaNwWaFrz3NO/iR6c5G
 GZ8O6ix5vOWcC5Em/X+qba5ENfaLYyybaI0fqOKgYrkJHIVuL7HAfSm2LaNY313k80
 CAudjsmuk+Xl9IeF3Y3nRXw455XSoIYLfNqg+BJYTo49TA6eIvvJt/Mj9C8PTWdhSx
 DJuW9iDSo+E8gTcxYFDo7i2TQqSn62+j2/VvhsXdgmkChS4Hg1LGyGWf6Cb0PP323c
 7UmRDfGlsTSsA==
Message-ID: <sashiko-outbox-250872@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/6] dt-bindings: leds: backlight: aw99706: Use
 standard led-max-microamp
To: "Luka Panio" <lukapanio@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 lee@kernel.org
In-Reply-To: <20261205005118.884885-2-lukapanio@gmail.com>
References: <20261205005118.884885-1-lukapanio@gmail.com>
 <20261205005118.884885-2-lukapanio@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 01:01:20 +0000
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
- [Low] dt-bindings: aw99706: place led-max-microamp before vendor
  properties
--

commit b5cccb409159501f7c23d7b085592afcea3d6e74
Author: Luka Panio <lukapanio@gmail.com>

dt-bindings: leds: backlight: aw99706: Use standard led-max-microamp

This commit adds the standard led-max-microamp property to the AW99706
backlight DT binding, marks awinic,iled-max-microamp as deprecated, and
updates the example node.

> diff --git a/Documentation/devicetree/bindings/leds/backlight/awinic,aw99=
706.yaml b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99706.=
yaml
> index 60eae50ff742f..0690e0e0de659 100644
> --- a/Documentation/devicetree/bindings/leds/backlight/awinic,aw99706.yaml
> +++ b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99706.yaml
> @@ -45,12 +45,20 @@ properties:
>      enum: [ 1500000, 2000000, 2500000, 3000000 ]
>      default: 3000000
>
> +  led-max-microamp:
> +    description: Maximum LED current setting in uA.
> +    minimum: 5000
> +    maximum: 50000
> +    multipleOf: 500
> +    default: 20000
> +
>    awinic,iled-max-microamp:
>      description: Maximum LED current setting in uA.
>      minimum: 5000
>      maximum: 50000
>      multipleOf: 500
>      default: 20000
> +    deprecated: true
>
>    awinic,uvlo-thres-microvolt:
>      description: UVLO(Under Voltage Lock Out) in uV.
> @@ -93,7 +101,7 @@ examples:
>              awinic,sw-freq-hz =3D <750000>;
>              awinic,sw-ilmt-microamp =3D <3000000>;
>              awinic,uvlo-thres-microvolt =3D <2200000>;
> -            awinic,iled-max-microamp =3D <20000>;
> +            led-max-microamp =3D <20000>;
>              awinic,ramp-ctl =3D <2>;
>          };
>      };

[Severity: Low]
Should led-max-microamp be placed before the vendor-prefixed awinic,*
properties in both the properties block (before awinic,dim-mode) and the
examples node?  Per Documentation/devicetree/bindings/dts-coding-style.rst
and writing-schema.rst, standard properties without vendor prefixes belong
before vendor-specific ones.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205005118.8848=
85-1-lukapanio@gmail.com?part=3D1
