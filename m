Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D17F4606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 12:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=UKQ2WSmf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E3C510E6A6;
	Mon, 14 Dec 2026 12:01:34 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D733D10E6A6
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 12:01:27 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 9081DC0A2B4;
 Mon, 14 Dec 2026 12:01:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 1B37560223;
 Mon, 14 Dec 2026 12:01:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8FB3311ED037D; Mon, 14 Dec 2026 13:01:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797249679; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=mVFxd1AuthozrXj0PrhP65Sx6UUVAHbTfBS96yOBtm0=;
 b=UKQ2WSmfjy8B4DjbbbNESolfqVBOcQTfJz1Vp6WTEkyhNizAKwUVWWwXIZhwmh4P31pNsy
 nATzOh1dKzu2eN7wl8+eMqI1VBMT+NH2cusZyfGMNnBdnL5TyR1TCpeC/bBdO/CmkeGG5t
 csL9XDYkOkmvi+sEMuw9G+NGEEw4xkebwT3b/ICgO1+BtWIiyfj3YhK5Zuu7vBY1AnVWhk
 L9lg9XPmiZCsarOJALNAZwbpNhsCZb5ohVyfM5Wp+Olsm27rmQt0GZnYywt2VWmrH6E4cO
 5+qXUEv8hKpANbjwQsWXNVUop2O9M+WEc7mA0Or2UALxa47wHFFxMIRifYJCBA==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Phong LE <ple@baylibre.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Javier Martinez Canillas <javierm@redhat.com>, 
 Julien Chauveau <chauveau.julien@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Paul Cercueil <paul.cercueil@bootlin.com>, Nishanth Menon <nm@ti.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261105-drm-ite-it66121-fix-reset-v2-1-02039d66af29@bootlin.com>
References: <20261105-drm-ite-it66121-fix-reset-v2-1-02039d66af29@bootlin.com>
Subject: Re: [PATCH v2] drm/bridge: ite-it66121: fix silent probe
 regression due to reset timing
Message-Id: <179724967233.103646.17187286516430141972.b4-ty@b4>
Date: Mon, 14 Dec 2026 13:01:12 +0100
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 05 Nov 2026 09:52:46 +0100, Luca Ceresoli wrote:
> Commit e02b5262fd28 ("drm/bridge: it66121: acquire reset GPIO in probe")
> rightfully added code to make the reset pin really work instead of being a
> no-op, but that change introduced a regression making probe fail most of
> the times, at least on some hardware.
> 
> On a BeagleBone Black rev.D the IT66122 silently fails probing >90% of the
> times. This is because:
> 
> [...]

Applied, thanks!

[1/1] drm/bridge: ite-it66121: fix silent probe regression due to reset timing
      commit: 91c6675cf1b62b61fcdf3f9c245857e1dbb7a135

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


