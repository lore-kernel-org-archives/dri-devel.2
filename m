Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5377060A383F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 01:02:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LPbgX9UE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B649B10E76E;
	Tue, 29 Dec 2026 01:02:00 +0000 (UTC)
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com
 [209.85.161.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 62A4010E76E
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 01:01:54 +0000 (UTC)
Received: by mail-oo1-f42.google.com with SMTP id
 006d021491bc7-722d0f567c5so3037115eaf.3
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 17:01:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798506113; x=1799110913; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WdsxxoJ3X56hojj92O2d1d2rvkCWGAVw0pQSLu0KIn8=;
 b=LPbgX9UE6OqqcWJqDLE3Th/4LVYKkyNsvdDfDPrEKV4BvaV6Ha76NLrzizfIcDQqFv
 +1rNNCHivMNv6mv704udTr/mMJig0SyVwX+wy74xVNxTBFXts4W5BD+HS014FtRuk4vS
 PaLcRYCCL5uJTWPeEL5WpHMOh3Hb1FT/F0pxDQOnzwzeUomS4uRTXIYjtIuu3m6oZbiD
 tGzIszrG/J9NnB0FO9DSdjKvQ9nVIgg4Z+e2L7Exr/eDYB5Ps2Fld7DA5vGCVxigLzzj
 Jn9H1MZMK0grbpGdmAIMPrCRu2UWNGGvsn5lVdrA4MCHyur4Z/6U2XbBr4IeMxpg6kx3
 hJ8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798506113; x=1799110913;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WdsxxoJ3X56hojj92O2d1d2rvkCWGAVw0pQSLu0KIn8=;
 b=lulw+BuNzaHxO8+G80MH4OaNU+1nAswEXYLXFD1+V6dLHyjdNLcr2oNr/w+2iZKTw4
 dDcFeZKsUrZr4qW4DV75Y7q1COv7lZCFetsTBvmkwCNqw5VKu/9Wvux24LW/NvHsJxUx
 8sC10iUkhDRCB5CDJ4gjfRWXWQ0us2z12p8HLhHKUknnTSix3QWMNkD/kB5+N2uxqD0s
 HRvJ0XFI0DBJI7qGsFnFZ6AnQPrbBYbzSUNJMBO2/a2H1YzQdMF3NC6cfEBSNx1GjP5K
 btYlfkUBeRyH/wAgqOjGrPUe6UOuZ35qsVmbybpZpqehwYbB3dcBs82FmOPh2JnnrvSy
 G5ug==
X-Forwarded-Encrypted: i=1;
 AL+hErHCgsX1Ao0nMzACfp2K47V7xLxAZYsYtciiaeFzKkTVRiPvmNXCs1O0Vn4nGA6liXgdMC5wqRay+ug=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEmYzsg3WpH9H7Q0RfYM9usk3B+KeH1t42c2sh/5hEFgUB3tUJn
 RJMis9XCaRj9Utk98be9Z2KEncJqU2LhxMD38iuAbm3Cr5IumTmbJiwZ
X-Gm-Gg: AZFdTZdKFX36lZpQOfLFT+jUQyA2LbdrCvNPYFSD8GFMyuTZ5uVJwUVjdf4AczD1x//
 v4nk2yJZzvilE7kqVUymXuiuvYPH21khzAD2+5a/BjUx/4KIbORuPyatXOL0iMlKfwcizsXjrzm
 ZajWTASDcHOZHqFfRCR0nkSjZiq5wPSCBhsRtaV/PYocJ9e7eH0sEBD+HvuRmqUIfZJAoppSh+9
 IeQuOtrYBPzEl7rMn6rtqIYTaET6RdNFLA87FNJQ+kJSR+06JUtwqU6z9UiLtuaa77N+fITRpGZ
 B5r7GJyx/4PxhPl/YsAryvgBUoe7Lrq4X4VvQgIYzDVu5VL8oi49SpId+cydKtJngMik5faAXuk
 7LTfSbgCK3RcDzCNQSKlasYpV3yOMWHD2tAySgq6aQWf3hR3Ef1ohhKTzmomRUEg0PS0f6BFuES
 a4kAN3KAUQoVRyZuT5p6PpDdxweKN1vXt0m2EJ/zZY8+QJKsZDPiV3f9RCMTBDssOFzmE27C3x5
 cpaQfOOO4pLCOL6hBT5x/ZyfNqnBGo23eV+qJe/IDe2v0B3CIFGq3qJZHE5V4GGRExZWEAFnzaC
 PlMOL+TGugpLvvtPP14eQAi9OS8SCR0ose6n6HWaKtVLumXj+vrDzPRo5Gp96UhKhFG7exmkki2
 TVF5Oz4KyboESZb1jFf7mur5Jd/OV7laRzZBS+9Fbh2H4ybAgptjqxdQ+cJ4pm6qgWjjCv0wM2Z
 iZcVSIv8We26roAAXzfEbH6+bt0P1tFlkamJYouLgyI6eNI0fLsD3APoQRFuWoUX8KabAfyiKdk
 POJ
X-Received: by 2002:a05:6820:60a:b0:71a:e9b1:65e3 with SMTP id
 006d021491bc7-73ac78caa26mr17838928eaf.81.1798506113478; 
 Mon, 28 Dec 2026 17:01:53 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-730571f86bfsm22743691eaf.4.2026.12.28.17.01.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 17:01:52 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 28 Dec 2026 18:01:23 -0700
Subject: [PATCH v6 16/25] drm/ingenic: Unlock the pixel clock mutex only
 after preparation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-submit-clk-parent-abort-v1-v6-16-711ca1c55cfa@gmail.com>
References: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
In-Reply-To: <20261228-submit-clk-parent-abort-v1-v6-0-711ca1c55cfa@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Paul Cercueil <paul@crapouillou.net>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-mips@vger.kernel.org, dri-devel@lists.freedesktop.org
X-Mailer: b4 0.17-dev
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

If an earlier notifier vetoes a change to the pixel clock's parent,
the Ingenic notifier can receive ABORT without receiving PRE. It then
unlocks clk_mutex even though it never acquired it, possibly while
an atomic commit holds it.

Reserve the change before locking the mutex and waiting for vblank.
Reject nested preparations and unlock only on a matching POST or
ABORT.

Fixes: 33700f6f7d9f ("drm/ingenic: Reset pixclock rate when parent clock rate changes")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: Paul Cercueil <paul@crapouillou.net>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Cc: Maxime Ripard <mripard@kernel.org>
Cc: Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>
Cc: Simona Vetter <simona@ffwll.ch>
Cc: linux-mips@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
---
 drivers/gpu/drm/ingenic/ingenic-drm-drv.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/ingenic/ingenic-drm-drv.c b/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
index 625ec76cf04d..9eec6ad61d4c 100644
--- a/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
+++ b/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
@@ -116,6 +116,7 @@ struct ingenic_drm {
 	struct mutex clk_mutex;
 	bool update_clk_rate;
 	struct notifier_block clock_nb;
+	struct clk_notifier_guard clk_guard;
 
 	struct drm_private_obj private_obj;
 };
@@ -218,13 +219,20 @@ static int ingenic_drm_update_pixclk(struct notifier_block *nb,
 
 	switch (action) {
 	case PRE_RATE_CHANGE:
+		if (!clk_notifier_prepare(&priv->clk_guard, data))
+			return NOTIFY_BAD;
+
 		mutex_lock(&priv->clk_mutex);
 		priv->update_clk_rate = true;
 		drm_crtc_wait_one_vblank(&priv->crtc);
 		return NOTIFY_OK;
-	default:
-		mutex_unlock(&priv->clk_mutex);
+	case POST_RATE_CHANGE:
+	case ABORT_RATE_CHANGE:
+		if (clk_notifier_complete(&priv->clk_guard, data))
+			mutex_unlock(&priv->clk_mutex);
 		return NOTIFY_OK;
+	default:
+		return NOTIFY_DONE;
 	}
 }
 

-- 
2.53.0

