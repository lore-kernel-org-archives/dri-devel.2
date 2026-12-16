Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBAF606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:19:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=adLMVESd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F390D112512;
	Wed, 16 Dec 2026 08:19:24 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C6213112512
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:19:15 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 89C0243AF9;
 Wed, 16 Dec 2026 08:19:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 107711F01566;
 Wed, 16 Dec 2026 08:19:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797409155;
 bh=FIOAY73xjGiUSg4z2bVTus8migaZl7VxUJmZrfZ5jGQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=adLMVESdUyEcVqTFepZmQi9M8TeJd+l0l8Du95WrGcZ/3gwsx5Tc6We9/9sJZuNLK
 o7hLuaN1TsqqSqzqEbx0pwRxyFapVDUD4ZpcTYh5jPLccfeauFVe7H0zVXm/360Qx8
 L0WdiENp/XR1jDf1kkFqm0dbwUMVj/pMMJ+P4ZeRrpeDpkpFhXEtgjhWChcjCPmqCf
 Y6YZpFagLuHQTAnxSvTnPly/ZoRGnVO5QoaSQWhPQ85fndCndVecKS1u3lRnlaFfPI
 SB5FrpWShpT8hOdzTDLdk9kumZl4E07enThHq+PiwuV1knvNY6/OJsDfiLvpRM0Ubl
 bI5uSz+3hyjZg==
Message-ID: <sashiko-outbox-272476@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 2/6] dt-bindings: input: add Jadard JD9365TX touchscreen
To: Hefei <3066883572@qq.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-input@vger.kernel.org,
 linux-leds@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, dmitry.torokhov@gmail.com,
 lee@kernel.org
In-Reply-To: <tencent_ACE97E33118E3DF1FD72A20A8CEF7FE0590A@qq.com>
References: <tencent_9D9FD0E629EBB713B56F5CE163C12AFFDB05@qq.com>
 <tencent_ACE97E33118E3DF1FD72A20A8CEF7FE0590A@qq.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 08:19:14 +0000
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
- [Low] dt-bindings: input: jadard,jd9365tx.yaml leaves poll-interval
  untyped
- [Low] MAINTAINERS: Jadard JD9365TX entry placed out of alphabetical
  order
--

commit 3e9c326591147ca32f2ddf8a0fadd6ca8fd26fd5
Author: Hefei <3066883572@qq.com>

dt-bindings: input: add Jadard JD9365TX touchscreen

This commit adds the Device Tree binding schema for the Jadard JD9365TX
in-cell touchscreen and registers a MAINTAINERS entry for it.

> diff --git a/Documentation/devicetree/bindings/input/touchscreen/jadard,j=
d9365tx.yaml b/Documentation/devicetree/bindings/input/touchscreen/jadard,j=
d9365tx.yaml
> new file mode 100644
> index 0000000000000..677ef42ce4b47
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/input/touchscreen/jadard,jd9365tx=
.yaml
> @@ -0,0 +1,63 @@

[ ... ]

> +allOf:
> +  - $ref: touchscreen.yaml#
> +
> +properties:
> +  compatible:
> +    const: jadard,jd9365tx
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  poll-interval: true

[Severity: Low]
Does this leave poll-interval untyped?  touchscreen.yaml# neither defines
poll-interval nor references ../input.yaml#, so poll-interval: true accepts
any property type and leaves the millisecond unit undocumented.

Referencing ../input.yaml#/properties/poll-interval would inherit the uint32
type and millisecond description from input.yaml without exposing unrelated
input properties.

[ ... ]

> diff --git a/MAINTAINERS b/MAINTAINERS
> index b1a5568837809..335f80bd4d2b2 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -14316,6 +14316,12 @@ L:	netdev@vger.kernel.org
>  S:	Odd Fixes
>  F:	drivers/net/ethernet/jme.*
> =20
> +JADARD JD9365TX TOUCHSCREEN DRIVER
> +M:	Hefei <3066883572@qq.com>
> +L:	linux-input@vger.kernel.org
> +S:	Maintained
> +F:	Documentation/devicetree/bindings/input/touchscreen/jadard,jd9365tx.y=
aml
> +
>  JOURNALLING FLASH FILE SYSTEM V2 (JFFS2)
>  M:	David Woodhouse <dwmw2@infradead.org>
>  M:	Richard Weinberger <richard@nod.at>

[Severity: Low]
Should this entry be placed before the Jailhouse section to preserve
alphabetical order in MAINTAINERS?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_9D9FD0E629E=
BB713B56F5CE163C12AFFDB05@qq.com?part=3D2
