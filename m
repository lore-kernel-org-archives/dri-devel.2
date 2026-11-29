Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE1C0606A333
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:13:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=JtV6vtwN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D94810E0ED;
	Mon, 30 Nov 2026 15:13:07 +0000 (UTC)
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0E72110E4E3
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 13:44:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1795959842; bh=luTaipiEi2on/GBjMlc0O9UG8I9ADYf9VGnykrnX4kw=;
 h=From:To:Cc:Subject:Date;
 b=JtV6vtwNUqjFrMWP+t/1oHV3BcEhaIKT5ORrgu9tuNlcnvswCAbQRZElUqhRRniBg
 8Bzj6DzY91Wrc22XDK/+xgGWgCPl5Y5wVA5HkCht2e/U253yghrXNMxgmkP3EdjWi2
 2kT0NeTgsIEaB798BFUT9jj4p2snRF4cguNJcxt4=
Received: from ws006419.mbzu.ae ([5.195.0.150])
 by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
 id AF89DA8D; Sun, 29 Nov 2026 21:43:56 +0800
X-QQ-mid: xmsmtpt1795959836td1xfgzwc
Message-ID: <tencent_C15FAC4A92FAE82277C8765D29277E408C07@qq.com>
X-QQ-XMAILINFO: NiQsMKA35P6wYrN75ytmen3AHrF3AKuvgxeZcSF2/1hOrPnNmQc7ErquzYNEGo
 xxA7kLOKmo+r6bxW8eNFpmRxLpuVK5q9GsIhEppyZ/nqCjXoz0YbtHvOklZyXKrRKm7WLhIMEXLe
 FfeoP1WPahAKM7Bb9PeIvHPDQDU5GskiMdPiAad+z2zLGhwqA4X95YfAaAsuFgYZclQycGExP3aM
 0YXMFNuJ553+vMrcVGWPWHRDYrVmNB1KQbgat6yBVDJNwmGH0145+OVjXnGC4CHC2Obgol8+s3BA
 l1kbGA2+MZqxQhtliqsfKYeQdzOfQ6V7eVGpCmfCHc9Xvhq8GQssQKS0XhBeyitJdjupDlMqB5FK
 1Taly1ZTpyzU4zUyEQC4RbQm4dGUlrRCH+MtNOTYGfi2iKYpNqMNCs87xyn1e8883vV8pXGblTpl
 xbFqo+ix0Uusg8FlegvTATNV+RpJqfu7B34R7k7fc2LgLDgna5BuMTL4FdjHvbnLB9N+DKaKTSRG
 XPpeuz16HBJhgu2kQprzpETkBHpeWZBo2h5qW7p54T5L1PjwZOU7wT+fIyyoDX4w4f4Pk8Gkm96J
 CSbu9n+XQkKCReCuWzhQ5a14auvdlQap5wNOC3vUFP+zbZEMqLjdrZL1dAiQrn0CyDDd5QKQifqi
 qOwqNaEtLCYus1Zgjqvaezuo7gLX5w3JhM5QWI0y8C0sElfws/xSYrfDi7z6mLB5udG1A1d53bA3
 +0/bL/6DmWj5eWdrhA2gFeFNjvMHIzMSrLI0xpkuukB+3kemSglJDvBRJ3RQeCPWV1+SBrvwiq3O
 +F/uNi+94i/JaUGMKNpW7KGWkckUgXYnjVuaCtCnE1dAuC6lqPMISepgsRow5YbvzFEYQ0nj0toB
 IOq4NTk0NhGbZWR02T0pr3ZQCfNb6tpSdfC90/Az+4WVr/rzpZgKrTeEVPegSvyETNtZf2faq61c
 6lQSh2Dg+9gYgC+Ulr/LqXS+0zSfflcALgtouWbYmi4ij2b0JRnpe7QQTWSmeySiOykGcQFP+ktS
 KqWygvOI0CMvGZvcr2mpuz3qivwStCFwiEPX3EN/c3ByYemCbxJu+Y1DRCDBDHfLbSvISDb/Ciet
 m1wj99NqnAqRjCo67cRJyng1Qhdg==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Jiawen Liu <1298662399@qq.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: Douglas Anderson <dianders@chromium.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] drm/bridge: ti-sn65dsi86: fail PWM probe if runtime PM setup
 fails
Date: Sun, 29 Nov 2026 17:43:56 +0400
X-OQ-MSGID: <20261129134356.1531347-1-1298662399@qq.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ti_sn_pwm_probe() ignored a failure from devm_pm_runtime_enable(). The
helper rolls runtime PM back when action registration fails, but the
probe could then successfully register the PWM chip. A later PWM apply
operation would be unable to resume the auxiliary device.

Propagate the runtime PM setup error before registering the PWM chip.

Fixes: eb3f7cbee294 ("drm/bridge: ti-sn65dsi86: Associate PWM device to auxiliary device")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/gpu/drm/bridge/ti-sn65dsi86.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/bridge/ti-sn65dsi86.c b/drivers/gpu/drm/bridge/ti-sn65dsi86.c
index 48b83df9aed61..bbf9491059375 100644
--- a/drivers/gpu/drm/bridge/ti-sn65dsi86.c
+++ b/drivers/gpu/drm/bridge/ti-sn65dsi86.c
@@ -1721,6 +1721,7 @@ static int ti_sn_pwm_probe(struct auxiliary_device *adev,
 {
 	struct pwm_chip *chip;
 	struct ti_sn65dsi86 *pdata = dev_get_drvdata(adev->dev.parent);
+	int ret;
 
 	pdata->pchip = chip = devm_pwmchip_alloc(&adev->dev, 1, 0);
 	if (IS_ERR(chip))
@@ -1731,7 +1732,9 @@ static int ti_sn_pwm_probe(struct auxiliary_device *adev,
 	chip->ops = &ti_sn_pwm_ops;
 	chip->of_xlate = of_pwm_single_xlate;
 
-	devm_pm_runtime_enable(&adev->dev);
+	ret = devm_pm_runtime_enable(&adev->dev);
+	if (ret)
+		return ret;
 
 	return pwmchip_add(chip);
 }
-- 
2.34.1

