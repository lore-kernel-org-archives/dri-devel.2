Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58538606A324
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:22:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADhk7Vic
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 97DFB10E86B;
	Wed, 16 Dec 2026 08:22:49 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F3BBB10E86B
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:22:43 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AE814445E9;
 Wed, 16 Dec 2026 08:22:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 017D51F00936;
 Wed, 16 Dec 2026 08:22:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797409363;
 bh=qBhIDpH7uVMQYG9/4ho9rNb01f9DP9Iv81E2NyTAsTA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ADhk7Vic4yRqxlz5F/8SlXJaPYXK2AskdHMm7KeTFVrvcqSPdG8+NYfTb2cgLS0Ze
 ltZTCHKrzaSQ4Hv9RNwl5J/LRrF0P44A4LwJwGjafG+K4sr4xNprBzSTe8NO2woQ9o
 Kyk4w+P81oehnByMeXyWkjd35Cy7y1PFWWTMN+NFCApkSYk5/EkcRgxNCZ40AkG8I3
 PuFweohjt9ep6q1+eZOoe5uiPCxa6vxRz1ulmhRgtcosnO6c0tVtGO2s1ABrjSZBT/
 rRjlLd5MzYVEo0DUoIZxK4Sg9gVSqcsYmJJwqHHZrE+qJC0QOy6vWRv3wI5tXtWuUy
 VHT53T73FdIWg==
Message-ID: <sashiko-outbox-272485@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 3/6] dt-bindings: backlight: add VIEWE 7KF82 I2C
 backlight
To: Hefei <3066883572@qq.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-input@vger.kernel.org,
 linux-leds@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com,
 lee@kernel.org
In-Reply-To: <tencent_8E2CC2AF27DF5F1AD4EB719B0F6CABE4EF07@qq.com>
References: <tencent_9D9FD0E629EBB713B56F5CE163C12AFFDB05@qq.com>
 <tencent_8E2CC2AF27DF5F1AD4EB719B0F6CABE4EF07@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 08:22:41 +0000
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] MAINTAINERS: VIEWE I2C BACKLIGHT DRIVER entry out of
  alphabetical order
--

commit eab7d7696145ec7718fbb60fcc80a2635965fa4f
Author: Hefei <3066883572@qq.com>

dt-bindings: backlight: add VIEWE 7KF82 I2C backlight

This commit adds the Device Tree binding schema for the VIEWE 7KF82 I2C
panel backlight and adds a MAINTAINERS entry for it.

[ ... ]

> diff --git a/MAINTAINERS b/MAINTAINERS
> index 335f80bd4d2b2..56135e174eaf7 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -29587,6 +29587,12 @@ W:	https://linuxtv.org
>  T:	git git://linuxtv.org/media.git
>  F:	drivers/media/test-drivers/vimc/*
> =20
> +VIEWE I2C BACKLIGHT DRIVER
> +M:	Hefei <3066883572@qq.com>
> +L:	dri-devel@lists.freedesktop.org
> +S:	Maintained
> +F:	Documentation/devicetree/bindings/leds/backlight/viewe,7kf82-backligh=
t.yaml

[Severity: Low]
Should this entry be placed between "VIDTV VIRTUAL DIGITAL TV DRIVER" and
"VIMC VIRTUAL MEDIA CONTROLLER DRIVER" to keep MAINTAINERS in alphabetical
order?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_9D9FD0E629E=
BB713B56F5CE163C12AFFDB05@qq.com?part=3D3
