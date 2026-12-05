Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29BAF606A322
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 00:59:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aU5kCKBo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6456110E062;
	Sat,  5 Dec 2026 00:59:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A59710E062
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 00:59:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CA60C4479D;
 Sat,  5 Dec 2026 00:59:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6483A1F0092B;
 Sat,  5 Dec 2026 00:59:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796432354;
 bh=WwwH8qk8FEzPyTaQ5zod72Az+t8ruBNtTR/Alv4BYyc=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=aU5kCKBo0E3hZEMKuLM9AHM6/GbO1i4MQU9GA7Hd89eZqCOfEiwCLP91pnL20udFd
 K3CQVxL9/zMRVRdRyfSk7dkyZN56Y4yhaqRj1FbTQlp1tmrbCOw4LPIoOIkw9wd/Sd
 stmFfq5Sz4vn9Usr0/IBc+0wo4o6hjaCS+gFxPeFfnNX/ogk+CDAJluf/wvOH3DQq5
 kz+FXXl5ZAvzx1+3Vba1t+bjzu+2Hk9nO+BCIwdoaP0MUUtDyvBwRbaTqpWN0JdvO8
 ZPP3IzXOhff8fFoyE8yr8L7agHuLXHdchPsPdol2pNC2sYxchyh1rvW7QNLjXq4gMH
 wrPeBvLYoqlbA==
Message-ID: <sashiko-outbox-250864@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 5/6] backlight: aw99706: Support the led-max-microamp
 property
To: "Luka Panio" <lukapanio@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org,
 lee@kernel.org
In-Reply-To: <20261205005118.884885-6-lukapanio@gmail.com>
References: <20261205005118.884885-1-lukapanio@gmail.com>
 <20261205005118.884885-6-lukapanio@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 00:59:13 +0000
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] backlight: aw99706: empty commit message body omits rationale
  and fallback
- [Low] backlight: aw99706: aw99706_dt_parse() warns with wrong name for
  legacy prop
--

commit 145a6dabcb5680c7062435715038e4c7b53fef01
Author: Luka Panio <lukapanio@gmail.com>

> backlight: aw99706: Support the led-max-microamp property
>
> Signed-off-by: Luka Panio <lukapanio@gmail.com>

[Severity: Low]
The commit message has no body explaining why the driver switches to
led-max-microamp or noting that awinic,iled-max-microamp is retained as a
fallback when led-max-microamp is absent.  A short description of the
rationale and fallback precedence would help future readers of git history.

> diff --git a/drivers/video/backlight/aw99706.c b/drivers/video/backlight/=
aw99706.c
> index db12ee1c979da..5e0f8ccd3c88e 100644
> --- a/drivers/video/backlight/aw99706.c
> +++ b/drivers/video/backlight/aw99706.c

[ ... ]

> @@ -291,6 +293,10 @@ static void aw99706_dt_parse(struct aw99706_device *=
aw,
>  	for (i =3D 0; i < chip->num_dt_props; i++) {
>  		prop =3D &chip->dt_props[i];
>  		ret =3D device_property_read_u32(aw->dev, prop->name, &dt_val);
> +		if (ret < 0 && prop->legacy_name)
> +			ret =3D device_property_read_u32(aw->dev,
> +						       prop->legacy_name,
> +						       &dt_val);
>  		if (ret < 0)
>  			dt_val =3D prop->def_val;

[Severity: Low]
When a legacy device tree omits led-max-microamp and provides an invalid
awinic,iled-max-microamp value, does the dev_warn() right below log
prop->name (led-max-microamp) instead of the legacy property that supplied
dt_val?

Tracking the matched property name in a local variable and passing it to
dev_warn() would ensure the warning identifies the offending property.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205005118.8848=
85-1-lukapanio@gmail.com?part=3D5
