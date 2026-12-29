Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 795DA606A330
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:22:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=prBzpUuD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 80FB810F4BC;
	Tue, 29 Dec 2026 10:22:24 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B90D310F49F
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 10:20:57 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 63D9D4E41B25;
 Tue, 29 Dec 2026 10:20:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 370E060772;
 Tue, 29 Dec 2026 10:20:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id AF3DA11550075; Tue, 29 Dec 2026 11:20:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1798539655; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=pzXcH40x2ggEJUMLe1kBxIrJzwXDB0OrHkdWFKykWmk=;
 b=prBzpUuDVmyFBj1m+NQTJj7oIEi7GsEdFoZNFYx7RlFufI0miMi3C3XbsaTOIi4+MNdM7G
 h8TheocLtjVaHWAphuRwmFwIgs6SQhCZNy+p3APFe0w/lPGcP5usKhFWPCKlEK5iMSTYu4
 i7S7sBwHuzj/Eg31RFzbRyAesckxqaYM/L6thq6l8EiK2Qn2PQvPQOKZlbAVW9ih5OuBdq
 8UX3IklpDM85e9tW59eqp9/Gtz0bWz3BWmAn1KHAXql/gGWuylf4Jb1oLhYTK+sjqzP+tp
 GibRkWtRM2tw19fmdE/gxR3CeUGiiE+BAQBpTOFEI3yevUFIxfFKyFScTuEyrA==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org, 
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Sam Ravnborg <sam@ravnborg.org>, Srinivas Kandagatla <srini@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Hongyang Zhao <hongyang.zhao@thundersoft.com>
In-Reply-To: <20261030074518.516993-1-m.szyprowski@samsung.com>
References: <20261030074518.516993-1-m.szyprowski@samsung.com>
Subject: Re: [PATCH] drm/bridge: lt9611: Don't override ADDR strap when
 strapped low
Message-Id: <179853964916.100768.15340998278703199078.b4-ty@b4>
Date: Tue, 29 Dec 2026 11:20:49 +0100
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


On Fri, 30 Oct 2026 08:45:17 +0100, Marek Szyprowski wrote:
> lt9611_sleep_setup() writes 0x8023 = 0x01, which overrides the ADDR
> strap and moves the chip to I2C address 0x3b, and then configures the
> ADDR pin as an output (0x8157/0x8149). On boards where the pin is
> strapped low (address 0x39, e.g. Thundercomm RUBIK Pi 3) the chip
> becomes unreachable as soon as the bridge is disabled: all further
> register accesses NACK and on resume the bridge fails with "power on
> failed", leaving HDMI dead until reboot.
> 
> [...]

Applied, thanks!

[1/1] drm/bridge: lt9611: Don't override ADDR strap when strapped low
      commit: 450839d32bb233f5a1cd704ef68104e69b276247

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


