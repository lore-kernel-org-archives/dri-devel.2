Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E50C0606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 20:31:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eGAosdZz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 585C410E79B;
	Thu, 31 Dec 2026 20:30:55 +0000 (UTC)
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com
 [209.85.214.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BCF7B10E79B
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 20:30:48 +0000 (UTC)
Received: by mail-pl1-f174.google.com with SMTP id
 d9443c01a7336-2f86bf51a28so10555105ad.3
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 12:30:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798749048; x=1799353848; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=tHzkpONE12mp7IXEGRGhybGrUCrZ5iB5Xo2z6Z8fftA=;
 b=eGAosdZzMAlCXFO2VGxRalZMtwWFgFBOEYlSWrfOVmbUMw46cQ5Hd1tnVf4G/LAQ0A
 CbMMrDFuFJNjr/ccyl8dkiRJ42RDLbhZ646T7Jz2Kk5CZaqj8I7e+74jIdeS82e62dVH
 f2hvuTXUfhSdq92cMI9VIufAE28XG+Ijv0KYE/iEWvQNIBJ6fsz31KPo7hcy0aLdjcwF
 HrTBr986cAFRetzx/VFQZZMNiN/BQqCElG+h0kiSGEPjRv0RZJ8v2s31Vm1tqeKNZWe2
 7sGMcGU5kJxXQdhgvqwvbtO3yPcaNcj45YOgu65b33kR+qgSsNbdxm0ElFpf5seJT6uR
 MlKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798749048; x=1799353848;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tHzkpONE12mp7IXEGRGhybGrUCrZ5iB5Xo2z6Z8fftA=;
 b=U3i3my5C3siW/Gtz8gw9wBt1DlGzrOWsJxkr0op7ugn/ZTCF8aneWVeZJa8Lbctb8B
 EkESx8eqU8Kfm7tmgK4g2E5fPuPDsBglQ1DdXLFmDtZE4jxIv89JS97Ve2Y/TZzD3/ou
 L0cCl6VnTx09IS/ji0WljSwHwgUJgvkukaoaEMca+Les60XN3S1BJaqzBq8dpugHJTS5
 tlM5PZyU6ZCWoqTkp9kaX/94oV9UPGu6X0OFJjgaM7bpz4sM88DCDuQVzHBJrDWvEYPI
 zLfeuDIN1A+MwvToy2dyG+2pVqy4bZSP5glMIHIhVbi5+HQ0rkD9eiTpH1LoqC9KRmfC
 C/Xw==
X-Forwarded-Encrypted: i=1;
 AL+hErFyx0KI9ni0LcxwGFV2SOe+rc628fh/JtmpfqH/TxTYsXcSQ9Tos4Nc6V8pMZmFZlm6sSmMCjYRV0M=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFuGV1VAe98nT+ng1EdQVg9nwQspsriF8xgxSk7WhZ86CyftuvM
 CHCTwEBl4yVJFLYlzjOGAN0EBKgJ4X4HYhbkaIIdrttGAXkwV4TzdU2t
X-Gm-Gg: AZFdTZe4m7p4F0XUpvZuIEQvlrr4hYicGY8W+lTMny9BfHnFzb30uSQfJPwKYAVKz6f
 SbiA7hipaE4OVQnAV/g3iCilWjE0IO0m/PRHMMfdtUf8x9IAC3Z0ox67cTtW9ilg+Wtu8/IRxYW
 6PtiE2mXmqqmGMN3ba8Y3LMHEHD6TTKULFPTg7Ffb1ZJ6N4aGw1LndK657foOnWFc47ReUaFG8Y
 pj5BbhB+1u3CZJq4b/pTxAP3KEZNelmjzlH6YqWATmSTyxFT1ULrQsAES9wl8mVwa/BjpkbZeXn
 T+fSYXmOs3y8rQh9amBDo/m6WuedZ7sfgPEecVGcGpNZNSMFDrwEjUtkptEKp3MAKGg0dlsiuQ6
 5XjVsguWUBlaMh7gS8tJ8cN3fvu4rdvZYTi6E2VZWk4p4A0QK1N06OoQJKz8agtgI6TEeLjCher
 FgleDzKcls1LysuHNP71RUucdUtKkOcoEJZ8GeUIfBW3a+PymX7iOXXsm64vKYGOTaIzSdbpnst
 Qiflhhzu2VflIUbGzZ0YOm5jKWCr9lunR7L8+IE1Wo5NieGE72PQlPptzMMemdD83cKXi+1OyJD
 r2AZp8Jiz9Xp/WcoV3N+dXhHDS6OnoY69Lw=
X-Received: by 2002:a17:902:ec86:b0:2f0:4168:fb35 with SMTP id
 d9443c01a7336-2f7722e78e4mr246557035ad.11.1798749048186; 
 Thu, 31 Dec 2026 12:30:48 -0800 (PST)
Received: from dell ([82.117.226.23]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f741f30a02sm228183875ad.63.2026.12.31.12.30.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 12:30:47 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, dri-devel@lists.freedesktop.org,
 stable@vger.kernel.org
Subject: [PATCH] drm/bridge: adv7511: free IRQ and cancel hpd_work on remove
Date: Fri,  1 Jan 2027 04:30:41 +0800
Message-ID: <20261231203041.3227654-1-0xbeac@gmail.com>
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

adv7511_remove() never stops the shared HPD interrupt or cancels
hpd_work.  A shared IRQ can schedule hpd_work while remove is tearing
down, and a pending hpd_work can run after the containing struct adv7511
has been freed.

Free the IRQ and cancel hpd_work before unregistering the bridge and
auxiliary I2C devices.

Fixes: 518cb7057a59 ("drm/bridge: adv7511: Use work_struct to defer hotplug handing to out of irq context")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/gpu/drm/bridge/adv7511/adv7511_drv.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/bridge/adv7511/adv7511_drv.c b/drivers/gpu/drm/bridge/adv7511/adv7511_drv.c
index d3964ad..b04a212 100644
--- a/drivers/gpu/drm/bridge/adv7511/adv7511_drv.c
+++ b/drivers/gpu/drm/bridge/adv7511/adv7511_drv.c
@@ -1408,6 +1408,10 @@ static void adv7511_remove(struct i2c_client *i2c)
 {
 	struct adv7511 *adv7511 = i2c_get_clientdata(i2c);
 
+	if (adv7511->i2c_main->irq)
+		devm_free_irq(&i2c->dev, adv7511->i2c_main->irq, adv7511);
+	cancel_work_sync(&adv7511->hpd_work);
+
 	of_node_put(adv7511->host_node);
 
 	adv7511_uninit_regulators(adv7511);
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

