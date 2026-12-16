Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59507606A68E
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 01:13:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=adVwhcN2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C5F4C10EDE6;
	Wed, 16 Dec 2026 01:12:59 +0000 (UTC)
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com
 [209.85.167.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD4C210EDE6
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 01:12:53 +0000 (UTC)
Received: by mail-oi1-f175.google.com with SMTP id
 5614622812f47-53dda625f63so876479b6e.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 17:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797383573; x=1797988373; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bP3RvIvRVqPbjfRo4fm4w0mMNkweimeaDlk09qgXbNE=;
 b=adVwhcN2h1NpzEZl4RJWSeRD8EJwvaB/r6cUsVu/8efkQH5nlo1yThGu0YIxvUWLtp
 RwPQjzCMq/g92EkXac6qeNUsEBmBUlJJ/kGhSYibw/d41p15kSmCCCyKjQMSJzXqi8dn
 9UVasPnhSw/lYF+/yaD58B4H9VMQ9GwCUULkH8WO0ye1ltUES1c+Zh/gmSvcJnQNn0Bw
 RnZF3kWfpF7kiJjWT2dEZ5kcjb3o+qOYONo/hQWwoAquHlw6pKvd01N9MX4w22rKjCl/
 OhrY8aQk4pDsff8tg+T5MREaz0H/PKTIfFrxLfPq6KPfReIKNjxMTtTwpU0EvZ7I4IWF
 CuUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797383573; x=1797988373;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bP3RvIvRVqPbjfRo4fm4w0mMNkweimeaDlk09qgXbNE=;
 b=SgZWBl6anztVElrGd+bhNBDkmQbIXWvbMzxfwbOVPMfYXSMYKzTShpx3l6jz9fKJtA
 jk0fiRwxamZ6JrFWGutdkC1fC4aFhytlkp0+pVVEZg/gWr6CmK6F5BzlVkPbGnwYG+4d
 te5McyxIbbM7VH0m1dHN9d+HXUlgLCC80owPKByoU8ed3RLYpiiBuRgARSdhg69XJr0O
 lySRTVhXFd7xOuwsPU9qTnKo0GSoVHR1W6KNgP0JgTeb/BIE5O3lBwx4jeivqUXcjFh/
 59nzDgbcDX4I2YNP/Xd9/6W30Ihd84S34sgO/f6FlqFvrtYV+s6kk66yJ64p1XTPeda5
 e1Sg==
X-Forwarded-Encrypted: i=1;
 AL+hErGbMLfv++D5Z7wL+dovPfpy0xwHHGwT3NzKisb+SzX465FNCYwI2AdRmj3SHLCxsafM1sSiWopiF6s=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFE+tOZYIEyK7+BVelyYalGqm3T9oYx4b/1QvKlVLAjM2kirqbw
 ZcbKUspf3rcxIbm8JXaPrWB4yzea/bkmQ+3iVL2m0t3p9iPhuBW/W582
X-Gm-Gg: AZFdTZcedZ3lDmFLUvvhtbu11f6CXDEFXS3JpIDcW0ue4sa90YnLxqpCW7fFPZKMuT7
 ktoOnYAojodMlVW53rm7hsTD3fu1cpFNS8ETLhXrcSwwJpyIQ0raWH4TrPNk8mQIVWvLrBn7rsh
 4dtTFRd0VjaWoQ8dNVLbbvGl//vhYNZ/updW+/UrT2zM+kpwA5MbByVCh6PbNYU8BnOoE8PWyQF
 rIRkIBgw3yR8ezV7ydq3fGWHXHod+BZxe2eOquO6iyZYmUKILz1z0PU/xgwf/6Hmwq/ngQ9i2GO
 5W3QDSzF/bfstERRM/RrIeA2Ia45BqH0YUVtfgDRNDHjF7g8WCLFOCK/Ap3kS0yTLPUXNz9tpnp
 pkQI2J6rEXGGmFAL2ky2pvOF/8Uy1WiVn8m1Ojia9nSokvcuXfkoxkgRt4zTNIiHVe13dGgnEeO
 Q3w6Xq7BSiw0DW1Gal7RECo3EVt3VIws9Y2VXJUZx3qEUtpj8pDO2o/RH/i4vcC5Un7Tg3J54Br
 UtWPe3RRP4tVEg7YDAl1L2rfr6x7aoHfzdWRIr2VZgbYhwgAfNsqJjzK9RhjwsyxyY1549Sq1PY
 /gRUcCUWQ/cbBJnCkv9FSxgKxluh7XIRK3j8WH5fw5lGvGenK3htVFxnd56OJVNEKZ7VEFREtL8
 tFyI11IptogHPZl99TOI/WwoZS2rlOVDGTkC5AnW7f+asY4BdUp/scS4wZYB9K2S6iw/2O9YrhU
 qkb7zyIe6YG5BJZE8TLtuByLo+w0QJW3JYyiBUfaIRR6r4zcQ9FE0V3aMhGwOxORCjBIMetPsgh
 M4=
X-Received: by 2002:a05:6808:2389:b0:573:1dfa:f0cf with SMTP id
 5614622812f47-582426e0bbfmr602980b6e.51.1797383572962; 
 Tue, 15 Dec 2026 17:12:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 17:12:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:25 -0700
Subject: [PATCH v4 14/20] drm/ingenic: Unlock the pixel clock mutex only
 after preparation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-14-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
Cc: Paul Cercueil <paul@crapouillou.net>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Cc: Maxime Ripard <mripard@kernel.org>
Cc: Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>
Cc: Simona Vetter <simona@ffwll.ch>
Cc: linux-mips@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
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

