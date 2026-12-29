Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9AAB606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=y1yzr4PU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3827C10F4A3;
	Tue, 29 Dec 2026 10:21:16 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E44610F49F
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 10:21:05 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 1C7A34E41B25;
 Tue, 29 Dec 2026 10:21:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id E3AAF60772;
 Tue, 29 Dec 2026 10:21:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9280911550051; Tue, 29 Dec 2026 11:20:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1798539662; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=ThmRWOBXOgRixr+ounxONWAl9GXapWWe1ijgLRixLqA=;
 b=y1yzr4PUNAI48jATAIcg8UsnPP+b9ppHyh8UKWaNbZbGNZ9PzkkDV+VNQfb2arKM2wgrFt
 6GvW0bGJ0qR+rVdkD0LJYvvUaAeKujzYu18jL7lPRcsc4/Zn65cKslAXieBPEXDCtQhVWp
 Pw05Hr73de/+mOprllBnniqnlF2mV13XM2hY9SEO/uy2cDa8UQ3TmJT2FaPs4+So/oI3+P
 4oosaXxEzaOfhxaNQ46MtLpJjPZHgjF3zbZnNz9xv6NW04hLNI+NoQuroP1FsEmkmMkgu/
 cLrZTr7Xj3MLZmHv2gNljz4vwuCr73eSfo+0WXCHc1iafrOif19UU3xyQs0T/Q==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Russell King <linux@armlinux.org.uk>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Nhat Tran <nhat.tranminhk2@gmail.com>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Hans Verkuil <hverkuil@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 dri-devel@lists.freedesktop.org, linux-gpio@vger.kernel.org, 
 linux-omap@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261120150004.64033-1-nhat.tranminhk2@gmail.com>
References: <20261120150004.64033-1-nhat.tranminhk2@gmail.com>
Subject: Re: [PATCH] drm/bridge: tda998x: Fix CEC calibration with lazy IRQ
 disable
Message-Id: <179853965539.100768.2702961722540189133.b4-ty@b4>
Date: Tue, 29 Dec 2026 11:20:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 20 Nov 2026 22:00:04 +0700, Nhat Tran wrote:
> The CEC oscillator calibration pulses the TDA998x interrupt line low for
> 10ms through the "nxp,calib" GPIO. Before driving the line,
> tda998x_cec_calibration() calls disable_irq() so that gpiolib allows the
> GPIO, which is also used as an interrupt, to be switched to an output.
> 
> gpiolib only allows that once the interrupt is actually disabled at the
> GPIO controller. Since commit a8173820f441 ("gpio: gpiolib: Allow GPIO
> IRQs to lazy disable"), disable_irq() is lazy on GPIO controllers that
> do not implement .irq_disable, such as gpio-omap: the line is not masked
> and gpiolib still considers the interrupt enabled. The direction change
> is refused and the calibration pulse is never generated. On a
> BeagleBone Black this happens on every boot:
> 
> [...]

Applied, thanks!

[1/1] drm/bridge: tda998x: Fix CEC calibration with lazy IRQ disable
      commit: 02f79240cc07b436ce79e352ccbfdf80eb0396c3

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


