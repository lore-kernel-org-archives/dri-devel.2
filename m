Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE433606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 09:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=G7iVYdo+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6317910FD08;
	Tue, 15 Dec 2026 09:55:43 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E73FC10FD0A
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 09:55:36 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 67159C08CA6;
 Tue, 15 Dec 2026 09:55:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id BE3A160080;
 Tue, 15 Dec 2026 09:55:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2C9FE103C1C3A; Tue, 15 Dec 2026 10:55:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797328533; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=zX6WbciQ260amNLVVFOCqxNUzhuCaRIZ3SNw1FPivnE=;
 b=G7iVYdo+cpN8oKhFfXvtD5tA13g4TjA0pC41tzbQaiG+Kz7Kn4RuiIVjFOMIfc24F+/Wog
 nn2nMQTxboE5G70S4E9HY8y68uZi2P/ZEJjDnjMRw//ikBtn1EKuYv3rLNFYK8DJDEp+a2
 FXLrV/nQwIM+y0A8c0HJvmGJ4mGkbABE7WEYCAf0zglOwoeVdvB0FRumyNJBs660wmOu4D
 qVL+3WO5fxhdYdyxcL6IUgg0cCwElxHJ2ZfMY08mKfMnhznkhf9045iq6TRNjR0yNh2NVQ
 6xOa64JB2Q9UCzmAsNeA3I8aOP7WZRHxi0atlWbhBrG1onf+o8qSnNdkA3d1RQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [RFC PATCH v3 2/6] drm/mxsfb: Use the bridge connector
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Maxime Ripard <mripard@kernel.org>, linux-amarula@amarulasolutions.com, 
 michael@amarulasolutions.com, 
 =?utf-8?q?M=C3=A0xim_Pedraza_Padilla?= <maximpedraza@gmail.com>, 
 simon.holesch@bshg.com, David Airlie <airlied@gmail.com>, 
 Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Marek Vasut <marex@denx.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Sascha Hauer <s.hauer@pengutronix.de>, Simona Vetter <simona@ffwll.ch>, 
 Stefan Agner <stefan@agner.ch>, Thomas Zimmermann <tzimmermann@suse.de>, 
 dri-devel@lists.freedesktop.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261211143522.1625424-3-dario.binacchi@amarulasolutions.com>
References: <20261211143522.1625424-1-dario.binacchi@amarulasolutions.com>
 <20261211143522.1625424-3-dario.binacchi@amarulasolutions.com>
Date: Tue, 15 Dec 2026 10:55:25 +0100
Message-Id: <179732852525.298758.15646485013440395581.b4-reply@b4>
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dario,

On 2026-12-11 15:35 +0100, Dario Binacchi wrote:
> The state readout of a connector is implemented by the bridge
> connector helper.

Even if you didn't need SRO, this patch would definitely be worthwhile! :)

> Use it, as the LCDIF driver already does, in place
> of the connector each bridge creates on its own.
>
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
>
> ---
> The bridges used with this driver have not been checked one by one
> for DRM_BRIDGE_ATTACH_NO_CONNECTOR support.

Thanks for clarifying that. I'll be glad to add by R-by when that is done.

Thanks for converting yet another driver to the drm_bridge_connector!

Luca

