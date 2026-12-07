Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83664606A6A7
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:55:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bUTl/du3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD34810E33A;
	Mon,  7 Dec 2026 14:55:52 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A55E510E33A
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 14:55:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6BF9A436A9;
 Mon,  7 Dec 2026 14:55:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F18B11F00A13;
 Mon,  7 Dec 2026 14:55:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796655346;
 bh=PZANtnRFKp1CGFdj56/YtcXp5TkOywnNEYdKz7Evr00=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=bUTl/du3lBoamHMgb6jn7DnElCdWeAR2zPyYHnkybPjRfYX6s1Qg943zkssWHRB1o
 15MXWpjPoH0JBKSTbyg57UVAJ4tvniyFTPfPjHhRv6gLZ/BejMHJU8FHtkH5KubFZv
 nbFyxGgTXTVsXVo+vQoxWKp1q5W1cXnw9hEMEgy9srpkyJIFive0U9UHfJ0PLom8TY
 MajOiDOPAXyE6DfcpRShF7o+0Q1lY+P4B9yC4U2Z4UA4vcFzvyhKb2PsL1CvndgJpv
 qNVEqLu4vR9VpH5R5eYiGf1tf9lMMBoyTPaU2k8rCnYYsk4y3amEbFkU1pynYOIXCN
 KJ9ly5G7j2q7w==
Date: Mon, 7 Dec 2026 08:55:44 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: "H. Nikolaus Schaller" <hns@goldelico.com>
Cc: Helge Deller <deller@gmx.de>, Kevin Hilman <khilman@baylibre.com>,
 Aaro Koskinen <aaro.koskinen@iki.fi>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Simona Vetter <simona@ffwll.ch>, David Airlie <airlied@gmail.com>,
 kernel@pyra-handheld.com, Maxime Ripard <mripard@kernel.org>,
 Jingoo Han <jingoohan1@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>,
 Pavel Machek <pavel@kernel.org>, Tony Lindgren <tony@atomide.com>,
 Peter Ujfalusi <peter.ujfalusi@gmail.com>,
 Roger Quadros <rogerq@kernel.org>, Mark Brown <broonie@kernel.org>,
 Andreas Kemnade <andreas@kemnade.info>, linux-gpio@vger.kernel.org,
 Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>,
 Jaroslav Kysela <perex@perex.cz>, Thomas Zimmermann <tzimmermann@suse.de>,
 linux-arm-kernel@lists.infradead.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Daniel Thompson <danielt@kernel.org>, linux-fbdev@vger.kernel.org,
 linux-sound@vger.kernel.org, linux-pwm@vger.kernel.org,
 letux-kernel@openphoenux.org, Takashi Iwai <tiwai@suse.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Linus Walleij <linus.walleij@linaro.org>, devicetree@vger.kernel.org,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Russell King <linux@armlinux.org.uk>, Conor Dooley <conor+dt@kernel.org>,
 Jarkko Nikula <jarkko.nikula@bitmer.com>,
 Bartosz Golaszewski <brgl@kernel.org>,
 Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
 linux-leds@vger.kernel.org, linux-omap@vger.kernel.org,
 Lee Jones <lee@kernel.org>
Subject: Re: [PATCH v2 01/20] dt-bindings: gpio: twl4030: Document REGEN GPIO
Message-ID: <179665534373.4056047.4108367585040750676.robh@kernel.org>
References: <cover.1795505160.git.hns@goldelico.com>
 <21030cf6957c49c8114829970cf64c2638050220.1795505160.git.hns@goldelico.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <21030cf6957c49c8114829970cf64c2638050220.1795505160.git.hns@goldelico.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 24 Nov 2026 08:25:41 +0100, H. Nikolaus Schaller wrote:
> Document the optional ti,use-regen property for the TWL4030 GPIO
> controller. It exposes the REGEN power-management output through the
> GPIO controller so that device tree consumers can control it using a
> GPIO specifier.
> 
> The property is opt-in to preserve the existing GPIO numbering for
> systems that do not use REGEN as a GPIO.
> 
> Signed-off-by: H. Nikolaus Schaller <hns@goldelico.com>
> ---
> 
> Notes:
>     Changes against V1:
>     - Replaces the former REGEN regulator binding following Mark Brown's
>       recommendation to model the control signal as a GPIO and
>       Krzysztof Kozlowski's binding review.
>     - Expand the binding commit message to explain why REGEN exposure is
>       opt-in and how consumers use it.
>     - Commit-message review assisted by ChatGPT.
> 
>  Documentation/devicetree/bindings/gpio/ti,twl4030-gpio.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

