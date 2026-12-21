Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 941E7606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=MNPnCm0t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F20D710F5FF;
	Mon, 21 Dec 2026 13:06:05 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E315F10F5FF
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 13:05:49 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 3F5C34E41A74;
 Mon, 21 Dec 2026 13:05:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 0D3CD60360;
 Mon, 21 Dec 2026 13:05:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 42C0E103C0FB2; Mon, 21 Dec 2026 14:05:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797858346; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=wKmXRB/6A40Izpv4OfliqmEL+0enjRs9sER7wSDm7Xg=;
 b=MNPnCm0t1xmBouT06MV1NaPSB6DafiqCdhYqXbh8uY81vDn2PqpwXiK7bvKVpJX2dq4xQn
 hqK9Rrq9awKKCpKSkVmJcJDbitW9D6jx85/6BqleW9FLUbmpqLfcFrAw+UonYIc+w31Hyv
 tB0xcl4FC3gzp7+TdHiPbwAdj1oaxFtLLPOWYoQXQLaZvad6NT8pz+kE/BfKLlCzmYMEm2
 k5dIwI3SYsX6vP0nkWuTEmUuaotnczNTn49qYpu89xPN8H/FiA1bllEXvYoDCvCeWyNrI7
 Xct3xUiTmnMQ2dIWE4h52dKszve2WZ7Q2S268sblgHgNafJFeqGRCSAQCyjE5Q==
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
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261210-drm-ite-it66121-log-probe-errors-v3-0-aa52866e5416@bootlin.com>
References: <20261210-drm-ite-it66121-log-probe-errors-v3-0-aa52866e5416@bootlin.com>
Subject: Re: [PATCH v3 0/4] drm/bridge: ite-it66121: use bulk read, improve
 probe logging
Message-Id: <179785834315.209239.3179504301223727107.b4-ty@b4>
Date: Mon, 21 Dec 2026 14:05:43 +0100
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


On Thu, 10 Dec 2026 22:48:30 +0100, Luca Ceresoli wrote:
> This small series improves it66121_probe() in various ways:
> 
>  * use a bulk read for reading the vendor and device ID registers
>  * log errors in ID reading and matching instead of failing silently
>  * on successful probe be quiet on !DEBUG, more informative on DEBUG
> 
> Note there is a separate series fixing probing on the BeagleBone Black
> rev.D [0]. That is orthogonal and they overall improve probing of this
> chip.
> 
> [...]

Applied, thanks!

[1/4] drm/bridge: ite-it66121: check for read errors reading IDs
      commit: e8ba66fbfb8c25935b7635f2065e5d21690e3116
[2/4] drm/bridge: ite-it66121: simplify getting the chip IDs
      commit: 9b394c4d72ba06ecb23cf3c47b91b3f7a73cd676
[3/4] drm/bridge: ite-it66121: log an error if the IDs do not match
      commit: 4e425e2fdce87f3e573fdbc3c407c7fb135913b5
[4/4] drm/bridge: ite-it66121: make successful probe quiet
      commit: 69c77d089100a3016a24a3c58e3ec6accc5f5ba1

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


