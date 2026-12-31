Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A52B606A686
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 20:30:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S9Wpwrox
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B491510E733;
	Thu, 31 Dec 2026 20:30:28 +0000 (UTC)
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C5BDC10E733
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 20:30:21 +0000 (UTC)
Received: by mail-dl1-f42.google.com with SMTP id
 a92af1059eb24-1b546061d58so4172267c88.1
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 12:30:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798749021; x=1799353821; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=bTulQGjbd+77HTUYxf2z6cLA7LLj3jv743KyZ74H8VA=;
 b=S9Wpwrox9a7dWlOi+HaHy6AaMt3zmCCkJelv6wGLK8s8u3RDzbLm+Udfgpph6kW79e
 bGWbWQvhgmIl3j9ThO5LH5VI9fgNG/GFft/wr/900BJLsRx61mDl9tCZpQqoYMl9003J
 Bo2AYzbpEJ46oB7Sv/bBRFggZrgJ0UI1KDvjhyNi7Fs1j8JZCc+bXdyJujH6jBRIuK4i
 Hd79/WL0cYo7bVZf5j8WlmGrWOnysilIb7uULWsXGR3EFyRqiL0aMXAthxKoOgA6e9I8
 krGY2/xEZMjy21o9T8MfMxiNEGuw/hwBLBViTaQEKwJ/SjfSfVVOKObk75NLQgiwzlDi
 BRLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798749021; x=1799353821;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bTulQGjbd+77HTUYxf2z6cLA7LLj3jv743KyZ74H8VA=;
 b=KU/YEV38VxulO0d8cKzRtW0RUHHQBv+bzvl//AXQ6MOAf8sFL0c1r6M850MbA9Fw4b
 IVp2AGxcBtlGzNdc6YHQFvUSydeJsMlugupDbzgh9roV/7n45tJHehroHsYt17zfnEb4
 oZUKrHF4zfzFQZq2yoAp+EYl6+JTozRPAO3BnmnV586jd7GS/j2b8/+OGZb+RqAkJQt9
 pRqS4Ytl4RPADUYmWqN30V6flxusGQqO4ZHRTCwfqLzOQwKTcIC9PJaZtfo6VvkKxRA/
 LcJW6NwO+tjsYF3IEt1P2IqSQx53d5lw6806Zl/1QDCqF31LgT7KoUMr7EOMwgenHt5r
 CiAA==
X-Forwarded-Encrypted: i=1;
 AL+hErG8UVhVut+3cl0EoEKhG3ZsQ67SumykFkKVee+cPV4JznmJcU6dRf60T5tr3bSQp31ZFchVNXbACrk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGnCNGrMvXtajx7buFR8j5Gms5FwrGxHv9BJiPkuGOtWhcOVdog
 riiZnQiahOq7bkux/ERl2Nd5erXQbOvYQGp2FLdRnd1hsumL+f9PiL7e
X-Gm-Gg: AZFdTZcv1fF0mghBFA722JqbeAtTzpkv5+89SioJnyp7ERe0lnouz4JKlIt05ESW+SH
 TOEZtDo3v7Dqf6Suhel2e20GfXiidMhebHuFs3BLtBkkI5o09MmAIiazfk6ZKNTr1tTFybjj4NJ
 DDFV1WGZ5O4HZwewd6nz0tO2wIpXsSdwD38Xesi7WTtc3oQHNAijPGcwXccXWvV3rCgW0V8PEpe
 K/b8awQ4cpqdl+svHBMAoy5lBpskUr6Xpi68r02WZfYcoKkuk8njfNPOZWKJfbV6PTGUKS/BXXT
 8H7o12xNMhNkkonoBWrhWZjOvP2wmm9kTfzwHcYm6OEkKqLpMUin5qeia3LCNs7CsOkD84rc6qE
 vMx6wOa67W2fqxPtMC987RMDkQ4KGV2pJ5nooVK29wxF+/EJl8g7hQggbI/HN0G+zbqrEu486Ns
 X35s9ABXH45d2TAeC3RI00nKYj8wBWJ5/8ma2kjLW7cs5isbUDw+js+bwAgqEdKDCvYvWMHZ6Av
 l52VPjYw9OE62W90V/NYefyYXEHbeDaH4rUP0fwE4sfx87S+uz9C2a59A/zYwe/LrI+oNajf3ca
 Q+60sJHxdwOjafTy54v29uLLjhqOUUMLtjI=
X-Received: by 2002:a05:7300:3084:b0:386:b3e6:e741 with SMTP id
 5a478bee46e88-38b27906c26mr45630242eec.26.1798749020792; 
 Thu, 31 Dec 2026 12:30:20 -0800 (PST)
Received: from dell ([82.117.226.23]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d047cd103sm95710841eec.0.2026.12.31.12.30.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 12:30:20 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Marek Vasut <marex@denx.de>, Stefan Agner <stefan@agner.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, dri-devel@lists.freedesktop.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 stable@vger.kernel.org
Subject: [PATCH] drm/lcdif: free the IRQ before dropping the DRM device
Date: Fri,  1 Jan 2027 04:30:13 +0800
Message-ID: <20261231203013.3227143-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

lcdif_load() registers its interrupt with devm_request_irq() on the DRM
device, but lcdif_unload() only clears drm->dev_private and lcdif_remove()
drops the last DRM device reference with drm_dev_put().  The IRQ handler
therefore remains registered until devres teardown and can run with a
freed drm_device after remove returns.

Release the IRQ explicitly in lcdif_unload() before clearing dev_private.

Fixes: 9db35bb349a0 ("drm: lcdif: Add support for i.MX8MP LCDIF variant")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/gpu/drm/mxsfb/lcdif_drv.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/mxsfb/lcdif_drv.c b/drivers/gpu/drm/mxsfb/lcdif_drv.c
index 2be5a76..4457dbc 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_drv.c
+++ b/drivers/gpu/drm/mxsfb/lcdif_drv.c
@@ -222,6 +222,8 @@ static void lcdif_unload(struct drm_device *drm)
 
 	drm_kms_helper_poll_fini(drm);
 
+	devm_free_irq(drm->dev, lcdif->irq, drm);
+
 	pm_runtime_put_sync(drm->dev);
 	pm_runtime_disable(drm->dev);
 
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

