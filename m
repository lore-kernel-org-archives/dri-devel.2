Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB180606A33C
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jmNwUWY4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0FE0810E4CE;
	Mon, 21 Dec 2026 08:22:41 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB86210E4CE
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 08:22:34 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 93264C10B70;
 Mon, 21 Dec 2026 08:22:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 5889760360;
 Mon, 21 Dec 2026 08:22:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5CBE4103C10DB; Mon, 21 Dec 2026 09:22:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797841351; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=kvBSts03iJJ+hqWAHEk/CtnIk6X/buipqxECGWXn2c0=;
 b=jmNwUWY4lbkis/iYEXCsFlWHvI6vS5wiJ+tDqwGk87CqKaHoGmWKO81N65vITtNnki3HIo
 nQf59CsafpJnivaR1hM4DDcvOEljyeX+ry/QKKve7zgkK+H416qK+7HVhqBvdm5lto9htr
 +yCSDLxFi7I30YSLM8AoEXrxDgCvuSzH1RtZJcj/OiY202erxA1ejie7EbXN4rVJxAzdSc
 XmlFZQO9I+iTAr9lDMhSdWA16nA6R7vUt7Et5Bd/GSYVZ7Jxoui9AKVrlh4jDgQphOA2gL
 B3Rc/x4Zb2cNE2T7+0buxzj5oaEtgKYZqYdWuVwAJcWL0luhD2KniFLbNHWg1A==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 09:22:21 +0100
Message-Id: <DNQ9KEH35J42.19ZQXBZFDX08X@bootlin.com>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH] drm/bridge: lt9611: Don't override ADDR strap when
 strapped low
Cc: "Andrzej Hajda" <andrzej.hajda@intel.com>, "Neil Armstrong"
 <neil.armstrong@linaro.org>, "Robert Foss" <rfoss@kernel.org>, "Laurent
 Pinchart" <Laurent.pinchart@ideasonboard.com>, "Jonas Karlman"
 <jonas@kwiboo.se>, "Jernej Skrabec" <jernej.skrabec@gmail.com>, "Luca
 Ceresoli" <luca.ceresoli@bootlin.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "Sam Ravnborg"
 <sam@ravnborg.org>, "Srinivas Kandagatla" <srini@kernel.org>, "Vinod Koul"
 <vkoul@kernel.org>, "Bjorn Andersson" <andersson@kernel.org>, "Hongyang
 Zhao" <hongyang.zhao@thundersoft.com>
To: "Marek Szyprowski" <m.szyprowski@samsung.com>, "open list:DRM DRIVERS"
 <dri-devel@lists.freedesktop.org>, <linux-arm-msm@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <CGME20261030074534eucas1p152cccb0576c7a59dc713845077353904@eucas1p1.samsung.com>
 <20261030074518.516993-1-m.szyprowski@samsung.com>
In-Reply-To: <20261030074518.516993-1-m.szyprowski@samsung.com>
X-Last-TLS-Session-Version: TLSv1.3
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Oct 30, 2026 at 8:45 AM CET, Marek Szyprowski wrote:
> lt9611_sleep_setup() writes 0x8023 =3D 0x01, which overrides the ADDR
> strap and moves the chip to I2C address 0x3b, and then configures the
> ADDR pin as an output (0x8157/0x8149). On boards where the pin is
> strapped low (address 0x39, e.g. Thundercomm RUBIK Pi 3) the chip
> becomes unreachable as soon as the bridge is disabled: all further
> register accesses NACK and on resume the bridge fails with "power on
> failed", leaving HDMI dead until reboot.
>
> Skip the address override and ADDR pin setup when the device sits at
> the low-strap address.
>
> While touching this driver, also fix the misleading error messages in
> atomic disable path.
>
> Fixes: 23278bf54afe ("drm/bridge: Introduce LT9611 DSI to HDMI bridge")
> Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>

Acked-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
