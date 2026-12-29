Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD10606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:34:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=MGyKeqXx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A401C10F817;
	Tue, 29 Dec 2026 16:34:49 +0000 (UTC)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com
 [209.85.128.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2436810F811
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 16:34:39 +0000 (UTC)
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso39900825e9.2
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 08:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798562077; x=1799166877;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7ZFTokH0AXIj3n6k/W+tsLusxPCN7SmD2soh1yngUJc=;
 b=MGyKeqXxXQAmSW3xqNjESEbOXTHwM6A7a9+UvhNdxH2bb2eSqUKPVJGFiPz7hn6K2h
 LrNwyw2DjUyyHS+Pt5bqAbX4eqwNJ++Te5sZw+iayWBbbXeBePKfI8RcF/7Dv21ZYbok
 QNF/4Qs1MqBfHARk3vCBB7uAPvMWZxH1f4/2E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798562077; x=1799166877;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7ZFTokH0AXIj3n6k/W+tsLusxPCN7SmD2soh1yngUJc=;
 b=qoGJsM46mk4u9Vq2KTkk3vhwwWK/g+xPVUQOIZhsblbLAaWlp3ViJXcrEGnV5ZTVHB
 OVcyVRSL4kwKbVIxA4JuyrYdsVInoIBD3gp//U8l/Jyi/6NDyUsZehxLXl9yn5Z5SNu3
 kDfKpyZSB8COsJK7XUe+ub3FGFeoKV91hmy0GNoBKp7Da7Ns+KFnuKPPv8Eq3tyoxyif
 JBHWWWkinFSnT5UDFl2rToS91Na+8w4slskEsfDsGWAcsegS8X1SqEgBp9d3q3N6CoG7
 /z3u7R9SdyhiVo6xFv1wzxqBKn2d53gm8isHEkectCMO+HoKx7eKYY8PKU/mtUDLQMQI
 LxWA==
X-Forwarded-Encrypted: i=1;
 AL+hErF68idHQRZ2zZPC08r7mjUGnn0YinQ8hLtn42AFjIOwu1bhMqs8Kzakkqafytb9TOk+5D0GQfTseeU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGW/LAcM4dm6KZyU2akkc/gSbxtt2U7RbExASfHmFagGXvfcs7Z
 SMlmPaK3QOAiMXkJO0KixskSSCT8Vqb9aFZYDF4k5Hdc1/TcngxqPJ3J0LPTkMSrpzU=
X-Gm-Gg: AZFdTZeo1eVQAtl/Ofm9RB8W4rwDfAL/28T9ld+5tulKiS70QU9LaI7j8hdBbQa/tO9
 1Ue2xj1Wqy0rWgPMYZz4eGpEJFKuzFrLhsNgQU2FshCGtC8qymmU31N2toGCTZaYyINnFE2+2aa
 +WuGKfp4A2TlLodkuG9N5Uyv0jCL/Wa1r6iUMvSUsV93S/so6KWRE1UboLWpAO3NUBd+pmAyF71
 BGRLLAK5/J1nf4OtQRslno0PHd3O8yFZwvJzn0w4Xz194+o0A4hxiVT/eOI6Iux7d5FAV7DEPD9
 6ISuJXjiMDxSj0IMmYtvSGwLc6glrudSfJoM8aq52hpaN92EMHvYG72RL3HICnSy+nR4hF31gjG
 N8I8+NtYrLT3rvqNppXeauKJdyf8iC5rW/LkPEK9EICo+ecWIENIj4ZNkkQpxUaxOPvSUuTEIGq
 3Rzj6wQHMpYEaKjX+sburqpKIEJ6iIKJi9q7rLQ+J3WA+UYzL6/nIrAnCg+rQGyfrt5xa27bcib
 jnSkYZX9PPv4Hx5RGB9mxMjFAQHmCl7qhD++TV/uizzeaHjtDRHXUmjBtSWXJgkxXV6ARN79NOV
 iRMtKYyPKTLNoJ5iN89tHGSjkQAbDqmQqCTXmGngoppwUvDK64ExqA3myeElvNlD1pl+rRwc+BP
 5QSBOa3FUA2ac5IN3sc+kLyVx9BvzQNMzO3uw+58wm5/z+CuRrpPYE1Lu3q78i5kgFtA3uUSl5d
 f+VGhcqJaeSBkeqgYDpifxtcdijwTOF3nFaoysRawv9Ge8
X-Received: by 2002:a05:600c:1990:b0:4bd:cad9:6b39 with SMTP id
 5b1f17b1804b1-4bdcf8d76a3mr385321395e9.25.1798562077481; 
 Tue, 29 Dec 2026 08:34:37 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f6307sm851597905e9.13.2026.12.29.08.34.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 08:34:36 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: linux-amarula@amarulasolutions.com, michael@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 David Airlie <airlied@gmail.com>, Fabio Estevam <festevam@gmail.com>,
 Frank Li <Frank.Li@nxp.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Marek Vasut <marex@denx.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Sascha Hauer <s.hauer@pengutronix.de>, Simona Vetter <simona@ffwll.ch>,
 Stefan Agner <stefan@agner.ch>, Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/6] drm/lcdif: Enable runtime PM before creating the
 initial state
Date: Tue, 29 Dec 2026 17:34:08 +0100
Message-ID: <20261229163429.400131-2-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
References: <20261229163429.400131-1-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The hooks called to create the initial state may access the hardware,
which requires runtime PM to be enabled. Enable it before
drm_mode_config_create_initial_state().

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

 drivers/gpu/drm/mxsfb/lcdif_drv.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/mxsfb/lcdif_drv.c b/drivers/gpu/drm/mxsfb/lcdif_drv.c
index 2be5a76e936f..8e263e6589e6 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_drv.c
+++ b/drivers/gpu/drm/mxsfb/lcdif_drv.c
@@ -187,29 +187,34 @@ static int lcdif_load(struct drm_device *drm)
 	drm->mode_config.funcs		= &lcdif_mode_config_funcs;
 	drm->mode_config.helper_private	= &lcdif_mode_config_helpers;
 
+	/* The hardware is accessed when the initial state is created */
+	pm_runtime_enable(drm->dev);
+
 	ret = drm_mode_config_create_initial_state(drm);
 	if (ret)
-		return ret;
+		goto err_pm_disable;
 
 	ret = platform_get_irq(pdev, 0);
 	if (ret < 0)
-		return ret;
+		goto err_pm_disable;
 	lcdif->irq = ret;
 
 	ret = devm_request_irq(drm->dev, lcdif->irq, lcdif_irq_handler, 0,
 			       drm->driver->name, drm);
 	if (ret < 0) {
 		dev_err(drm->dev, "Failed to install IRQ handler\n");
-		return ret;
+		goto err_pm_disable;
 	}
 
 	drm_kms_helper_poll_init(drm);
 
 	drm_helper_hpd_irq_event(drm);
 
-	pm_runtime_enable(drm->dev);
-
 	return 0;
+
+err_pm_disable:
+	pm_runtime_disable(drm->dev);
+	return ret;
 }
 
 static void lcdif_unload(struct drm_device *drm)
-- 
2.43.0

