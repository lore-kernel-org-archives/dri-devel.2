Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B27E1606A332
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 11:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+Q6WCaj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 20DAC10F0F1;
	Sat, 19 Dec 2026 11:21:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8960810F0F1
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 11:21:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 3383D41A0B;
 Sat, 19 Dec 2026 11:21:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C723B1F000D9;
 Sat, 19 Dec 2026 11:21:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797679267;
 bh=s2j0PKfVwIr0WBKvHtojxBYchBIOw2BRU9wmUv+6Mn8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=W+Q6WCajkBpVdZh5AL1hwh3RRiNZpDfZ7xLZNw0iFqr/xT3R9k/7RINjwJdnnfOh2
 /b/3+bzeTgNpv7eD9DKw/cmihcGOyNMI+mq6zbcg5Wu8tposjmrLW3V1ykXsbSAhYN
 18qDwLrKp8HID6s574fZw0YaJmUbsuEC7AUACwUpx4Z8OJ65twhMTone+kHZRNpCkz
 F67IDMoC1ilLB2PODbxJZnmvuFt3JWuAPL6PqL4ReFIfMZI92mv5f8eT+NOEvryI+5
 XAj2hSN0fIYrosjX2rZPfZU8iQhK4eNHmNa5j1j6lRCWTEH8JSzJRgR4nNueDbXONb
 P3r8xxCOaaOGA==
Message-ID: <sashiko-outbox-279387@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 6/6] arm64: dts: qcom: sm8150-hdk: add display card
 overlay
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261219-sm8150-display-card-v4-6-693ea967f968@oss.qualcomm.com>
References: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
 <20261219-sm8150-display-card-v4-6-693ea967f968@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 11:21:06 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: unused irq.h include in
  sm8150-hdk-display-card.dtso
--

commit 919a79706a7d5aecbc258e0740772d128bd46e59
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

arm64: dts: qcom: sm8150-hdk: add display card overlay

This commit adds a devicetree overlay for the SM8150 HDK display card
carrying a Truly NT36850 dual-DSI panel, configuring the PM8150L WLED and
LCDB rails and disabling the on-board LT9611 HDMI bridge.

> diff --git a/arch/arm64/boot/dts/qcom/sm8150-hdk-display-card.dtso b/arch=
/arm64/boot/dts/qcom/sm8150-hdk-display-card.dtso
> new file mode 100644
> index 0000000000000..bd57459f9c869
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/sm8150-hdk-display-card.dtso
> @@ -0,0 +1,113 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + */
> +
> +/*
> + * Display Card kit overlay.
> + */
> +
> +#include <dt-bindings/gpio/gpio.h>
> +#include <dt-bindings/interrupt-controller/irq.h>

[Severity: Low]
Can this include be dropped? Nothing in this overlay uses any macros or
definitions from dt-bindings/interrupt-controller/irq.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-sm8150-dis=
play-card-v4-0-693ea967f968@oss.qualcomm.com?part=3D6
