Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2152360A260B
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 00:54:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u/mvgeT0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B3E610E8C9;
	Thu, 31 Dec 2026 00:54:28 +0000 (UTC)
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com
 [209.85.167.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2874D10E8C9
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 00:54:22 +0000 (UTC)
Received: by mail-oi1-f178.google.com with SMTP id
 5614622812f47-4d198f1a591so3754772b6e.2
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 16:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798678461; x=1799283261; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WdsxxoJ3X56hojj92O2d1d2rvkCWGAVw0pQSLu0KIn8=;
 b=u/mvgeT0TR3n04isIIUy0/0XybX+/bAM7DRycr85/6agZBpJ5BqX7IlJTde6+unVMx
 pFK98Y9FTKONFLjgWTOlDQ2MAOQY+mCZSrZyXhdEbey6Bn65bHIRYWoxpdpfXAYPMeOY
 JsZKRNPPlmn9CUb1wMamofn5Wd4TOWG17fOzEJszYLfHXRUhmws2fdRMmE53igVBCilc
 bw7qehHQDkYxJkLKU020kWJ1QckPIbjoClaWl5BzHCHBOnfKvj5Z+CfTyF038kPIhjCB
 P6XdFnKD0MvM5VYTdJsEAwB9lad1oTgEvyPiUpfmvFVCJqgqJsCt2sAa8EL1aNUUK4ti
 v11A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798678461; x=1799283261;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WdsxxoJ3X56hojj92O2d1d2rvkCWGAVw0pQSLu0KIn8=;
 b=s20uJSD8FORWUY3NdnSpHZ8XEkeLRoCM/CTxZSMBBqS7tjWBCkSNI+UQQlkLmEjAje
 EANeU26DDv8o691dE5ZTsVprhQ9qU0DZeSomBeF4uVqc9f63ZI0n8dtQr1MuAwBTULEP
 COrIQTe2jaI9sW0FBPCkWItiXHfXTpo/ve3PAEaCjmOcShXnKMZTeu3wcZX6Mxcm/YdP
 y9erlBtDERIH6zaeIRhM5ekpwbtVDHy7Czcv3Wbxg7wuMfwtJKr6fqW5oSYLpIa9uyeO
 4DAiOtytXS7Z7djqDDbHNJiPd07aqi9rO7K6P1vtM3tuKIDt0IFLS3fdvSW/sZKrYKG4
 0+3Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFod2N8F5QnKBiGL1PgqxhMj/r3uG283ExFqVzz0+NtIR2jIhtJ7S1uoPYLVpHYZ9j0i79KwF/t0CU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFzptMSay9BPAI5BMt8vgP09qC1FSj9L3YgzdXtiAPNO5Ao8ctn
 KPzgXFyw8b3TPT04YzhsyYFj6pT+Rt4+dNaFj+6EGvTDgu4upX2CTy4oTATGWA==
X-Gm-Gg: AZFdTZea/WRepoNTOTABaHA3GVmE+71q+CFW5UtaNVwdoLzX+3YBCGciucISbSkA+rL
 zT6wc+DtbzUkR7Hdw+qCc+9x/QhgrR0lpxrTyqUbMa58cRG8VR6eRTNry8II3/95EoyqMj8fb0U
 2gkf1aItK0+cd+9D/rwOpPcvaY+hTOdGtxJfHRptuYg4SyBBhkLlNXK8Sm4CkGwh6RwEurnlexx
 RWF27nlgxHP4cWFIpKK+s+CeqVG8Tm25vDNRkEwA5eYmIV/zMe6SG7m9ksybqK3yf685DfAw20f
 6hTliDH5Lkty7teliLNqFTBEtgt5f8woiVP2lZnd+69gfuorywAI+Yoe/LMxfL7bNAG/MKZ8l+E
 kqh5zipDkpgEb3r4xc+yUKrtlKBCLuauVCHBpdzB7hdbOJ1S6vgcneJoDkX4z2u6cyqMcK7Bpw7
 Nj/DbV+1mfW1XXH9mjB7gX1PHXE4kb8lQfg7JV+d+9p83j/ACehg7AxKZETYJW36VWZf/BbjV5y
 SVnX1dRERaGA1EZOV486hZ8jc4nFNXdJT2+72+wzBeftLA3wjFGizhOl+fmyzAEcSVwrKKKKc8+
 jAbG9DHgIOnGt+A2ZvDMA3g8uNOuDtJ8ZwId7V8fpLqjUCeFNa4YxK8m72BGDfUCTXNc2Y2TgA/
 oKQdi/2uL7jZ0kXhTAMSqFijXbO3dA5oAOQPNJeRcexuRq57HEWwXLil6YYiy2QljQJ59mOGuk4
 ZN5ZtFrNyVRiseiiKoO0M5axNUMsmWZ4/9rYS4djgNvEfkeB61BBMKQ6LgwQqy/fgnMormm+TiD
 A8=
X-Received: by 2002:a05:6808:6401:b0:4d6:9113:25ad with SMTP id
 5614622812f47-589a376b90bmr22165855b6e.48.1798678461390; 
 Wed, 30 Dec 2026 16:54:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 16:54:21 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:43 -0700
Subject: [PATCH v7 16/25] drm/ingenic: Unlock the pixel clock mutex only
 after preparation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-16-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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

