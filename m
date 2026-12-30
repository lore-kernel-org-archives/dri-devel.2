Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE47606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 09:01:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=GEAuu8ns
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 11A1210E3C5;
	Wed, 30 Dec 2026 09:01:43 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC18410E3C5
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 09:01:36 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 9443E4E41B44;
 Wed, 30 Dec 2026 09:01:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 47E3B604C9;
 Wed, 30 Dec 2026 09:01:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id B74ED11550051; Wed, 30 Dec 2026 10:01:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1798621292; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=J55Msoq2jw25807LTEFezvwpDkiSzwaVsNO4ksrG5aU=;
 b=GEAuu8nsmH+yLaqu7j7+paRhTxdAhBOYK83a9r+8GX1yNzwNegpmQlTO70yaAXBclL31LE
 H5bZQ2qUh3QpS83rYHFhJp6yPcypVqYx9o1TCNNAY+oKFI+KujFB1kQgzSCEAOBx5BRNK+
 +KhzH8rGVhRvCfbqJ2ZwjTQXWt585XStD8hZGrjGsKs42bkuwxoZGiGr+ttLWy/D9E6znH
 sMbP/iYa7Ywer2VhhcFlFL4rriSwXP9zn+np5rhHrNxCnf/3HFykUgVkWQPNgdFz9x9/dS
 g6qDWTN+6NzPDnamJRhrslxg+xz34y+Ziro/eKo/Q3AyUkNf3S/q2jFKahOvLQ==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: dri-devel@lists.freedesktop.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, 
 Andrzej Hajda <andrzej.hajda@intel.com>, David Airlie <airlied@gmail.com>, 
 Inki Dae <inki.dae@samsung.com>, Jagan Teki <jagan@amarulasolutions.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, Jonas Karlman <jonas@kwiboo.se>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 linux-kernel@vger.kernel.org, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Maxime Ripard <mripard@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jan Kuliga <jan.kuliga@camlingroup.com>
Cc: Jugunu George <jugunu.george@camlingroup.com>
In-Reply-To: <20261221162728.916533-2-jan.kuliga@camlingroup.com>
References: <20261221162728.916533-2-jan.kuliga@camlingroup.com>
Subject: Re: [PATCH 1/1] drm: bridge: samsung-dsim: Add platform-specific
 data for the imx7d soc
Message-Id: <179862128435.463734.16315461013915590874.b4-ty@b4>
Date: Wed, 30 Dec 2026 10:01:24 +0100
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


On Mon, 21 Dec 2026 17:27:28 +0100, Jan Kuliga wrote:
> According to the NXP support, the D-PHY bridge residing in the imx7d soc
> is basically the same as the one in the imx8m{m/p} socs. Therefore, its
> driver can be properly reused for imx7d soc just by providing required
> imx7d-specific data and handling several, similar to the imx8mm platform,
> hardware configuration differences in the video source LCDIF IP block.
> 
> 
> [...]

Applied, thanks!

[1/1] drm: bridge: samsung-dsim: Add platform-specific data for the imx7d soc
      commit: f29e86608869f1f784b3572221dfd01fff8a64e8

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


