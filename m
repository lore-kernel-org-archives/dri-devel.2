Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA989606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 19:16:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BnEzx0fX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4875110F3C5;
	Mon, 30 Nov 2026 19:16:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EF85310F3B4
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 19:16:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A22F745085;
 Mon, 30 Nov 2026 19:16:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 251BB1F00898;
 Mon, 30 Nov 2026 19:16:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796066167;
 bh=XA0tFUCFLAz6lQqMDyGWiYgotJOChCe5d+kLzpnta74=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=BnEzx0fXSc9ySM02VGnJZOKj59NQzBzF6S4nnsn+MlDjHw937CSEJq2O9foS2n6Qv
 tqrvc+h8/QLRP22Dpx4qV11Q/tBkChkxHgSZxCrnV4csV+x7uws+sVcGt+6s0n/Csh
 Gq5jk+KvUOZuMK8sTTgp8csorDaIDtnjQ75dDc/pmFy+sjHk8jsncpQvgqkmPobPvH
 99PCRaHaKpHRT3BihB9hrMHoJX8U7/BispiUo6/aD2IejikIoylA/7Dp1q8+R8KiRZ
 baB8CeYXo/q1mbkTAcjOa1T4GBWDz7DNb9kCRAEj7ijxs1EbrxvbgcZqZ9akftmaBp
 fjnQvz+qMZUYg==
Message-ID: <sashiko-outbox-241903@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] dt-bindings: leds: backlight: Add Awinic AW99703
 backlight
To: "Andreas Kemnade" <andreas@kemnade.info>
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org,
 devicetree@vger.kernel.org, imx@lists.linux.dev, robh@kernel.org,
 conor+dt@kernel.org, Frank.Li@kernel.org, lee@kernel.org
In-Reply-To: <20261130-bl-aw99703-upstr-v1-1-986a15505ad7@kemnade.info>
References: <20261130-bl-aw99703-upstr-v1-0-986a15505ad7@kemnade.info>
 <20261130-bl-aw99703-upstr-v1-1-986a15505ad7@kemnade.info>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 19:16:06 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: leds: backlight: aw99703: invalid default for
  awinic,ovp-microvolt
- [Medium] dt-bindings: leds: backlight: aw99703: typo 34000000 in
  awinic,ocp-microamp enum
--

commit 58bb4029f54ecea50b107838df2d9b077b16d4f3
Author: Andreas Kemnade <andreas@kemnade.info>

dt-bindings: leds: backlight: Add Awinic AW99703 backlight

This commit adds the Device Tree binding schema for the Awinic AW99703
3-channel WLED backlight driver.

> diff --git a/Documentation/devicetree/bindings/leds/backlight/awinic,aw99=
703.yaml b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.=
yaml
> new file mode 100644
> index 0000000000000..74214a1760622
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/leds/backlight/awinic,aw99703.yaml
> @@ -0,0 +1,96 @@

[ ... ]

> +  awinic,ovp-microvolt:
> +    enum: [ 17500000, 24000000, 31000000, 38000000, 41500000 ]
> +    default: 38000

[Severity: Medium]
Should the default for awinic,ovp-microvolt be 38000000 instead of 38000?
38000 is not in the enum list and causes dt_binding_check to fail.  This
vendor property is also missing a description field.

> +
> +  awinic,ocp-microamp:
> +    enum: [ 900000, 1800000, 2700000, 34000000 ]
> +    default: 2700000

[Severity: Medium]
Should the fourth enum value for awinic,ocp-microamp be 3400000 (3.4 A)
instead of 34000000 (34 A)?  The driver expects 3400000, so a board DT
using 3.4 A will either fail dtbs_check with 3400000 or fail to probe
with -EINVAL if set to 34000000.  This vendor property is also missing a
description field.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-bl-aw99703=
-upstr-v1-0-986a15505ad7@kemnade.info?part=3D1
