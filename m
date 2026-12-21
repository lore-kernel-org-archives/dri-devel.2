Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0853D606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:36:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FeikcK9L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 81D5310EDBD;
	Mon, 21 Dec 2026 08:36:16 +0000 (UTC)
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com
 [209.85.219.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6B38910E2C1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 01:19:50 +0000 (UTC)
Received: by mail-qv1-f45.google.com with SMTP id
 6a1803df08f44-92110499585so35741866d6.0
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 17:19:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797815989; x=1798420789; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DB3Xcy/G5m1TqiqbWTvzwhHJVdp1OFTqEFpASTgjKqo=;
 b=FeikcK9Lzf88oXxdP4ShN6FtvIp6aYcS1sGBLgMR5Zt+29ENt/StgqaPsK9GkI1xOw
 JMP3Bb0Z8XkzkDjkdexndYjHTymr3AI+ehoxo1UBlAlfte8d+jZXn7sEBmQQn6T2C6AK
 33pP3Cg9dhSJ4NY8TQ5Kkhz1mJJMxERWKTM+QpB8JhTWcqXLPRTR51bADScuwTQk1zYs
 JF7ipyYyC7/c7+BcyTVNL9ktJG5awf0HTw7boZlNmLfTO48iYiS39p+pdP1OOcBTTGPR
 inG1VkMAcI9dpbYQPh0nO6V/ZCJN2nBgPSHMHhJLQx9M5+IE9D36Wdg0StSfvCaFV0lf
 OXxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797815989; x=1798420789;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DB3Xcy/G5m1TqiqbWTvzwhHJVdp1OFTqEFpASTgjKqo=;
 b=eeHbfXraLU2BIZnaRdykADtjFPod4fJcSLohmBD5bUQkP/z9h76efgl2FnQ/e3KE2u
 7koHA+6GszEoAz6k/MM6JdX65zgVf2Q7sHeriIEziRvuhAlzN8ynhiI2eDXjtFbBO2Xq
 SeqSvU7UaeOmoE3A+qqYyyxWGUaQ3/sY3qwSFHZzDq7V8XvVs1Smt6q83Xd3gxibNLO+
 DqduTR7/vdZIETct2putXHeb3KMYJ8TF1I1kuUBBKLaCZ4+tyn5jfbrDsG/PQynOs9Tk
 2T43O0zSNZr/hmUz2jEgNCDt+VPVhsxWFXWAB/GeuqmnjAEmkQlx3YfVtCnuGgRLRw3M
 VhoA==
X-Gm-Message-State: AB4q+uFRgBc2ThozaUsTI/NAiGGosQ38uTmr9yOqJv5URBU3VnSTth/n
 MFUccfZMl/mj7hmPYNWgAsH+g6ZJKGP2uvdo1/3O4caPzYkirs/RGbD3
X-Gm-Gg: AZFdTZej2Ws+KvPGjbjftnyBT0vTHdaYVUgtxsTzq2dcA7izZH2KxJA50uJsltFqWL+
 B08ELro4KGgD4fEVSs93Brxl+pkKTlfe1zYyHPfymo+RGmocP6ihmHRnQDTNMCgSCz/2Z6Rei8o
 dMC9VJzGRfdKjMOWMWZHpeFbzBvycRahzB9D940bpK+WhTr3em0EDwVtR+zBaMF0bOhbcymzRc5
 joxz+hbH/8+CxiX9uZmWS+jIJYN2MlChbFwB4V56KudcAW3OvAJPxTET0q3m9n+suCkoDJzN6NY
 QaUFGewT2OYaJVT/r/ZuF8ZXvTvkzQvSSVEPrNa7wA4EveNVVh8ww6DLVQ5DzkqcNHuVBZ/5sf/
 SeUXw4jnHDfd4mWYIivdAL23JA0vvToJaf29rPTiF6c9/R2+wofsYRC7qARInLBxjIdaaaZU3Wq
 /1enZLl4Ri2aU1A9EJNA3q8NIt5FcI3J84dVgBiwJ0Mw4jjosdhA11LuNtYAYqve+a0hdyPmo2y
 ZlysKLI/84F+kDxsinAnezklbGtrPe163FqLZsYYQcgty6Enx2yLniKuhG5Q3deMa2/PRPHEpZW
 0kVkk9cHSIFXT1e8NE0b/8VbQbPYw+ciqy8oLQMzQpVvZ9qCh8phQ2RDADqIOWJgm+WdjmNeUGI
 d25WERKrRMaQ16BD3w5LsSPxPFYAl46YeV44kBGUJcSbBA/j1MGs=
X-Received: by 2002:a05:6214:2429:b0:91c:73c6:2d68 with SMTP id
 6a1803df08f44-9246eaf2c6cmr112519856d6.5.1797815989314; 
 Sun, 20 Dec 2026 17:19:49 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu.
 [128.210.106.74]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92484c67a98sm22431426d6.43.2026.12.20.17.19.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 17:19:49 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org,
	Yifei Gao <gyf161023@gmail.com>
Subject: [PATCH 1/2] drm/bridge: dw-hdmi: Serialize mc_clkdis updates with
 audio_lock
Date: Mon, 21 Dec 2026 01:19:20 +0000
Message-ID: <20261221011924.20107-2-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221011924.20107-1-gyf161023@gmail.com>
References: <20261221011924.20107-1-gyf161023@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 21 Dec 2026 08:36:09 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hdmi->mc_clkdis is updated by read-modify-write from the audio callbacks
under audio_lock, and from the video path, dw_hdmi_setup() and CEC
under hdmi->mutex only. A concurrent update is lost, which can leave the
TMDS/pixel clock disabled (no picture) or the audio or CEC clock in the
wrong state.

Take audio_lock around the mc_clkdis updates on the video and CEC paths
and around the audio clock restore in dw_hdmi_setup().

Found by static analysis.

Fixes: 7cc4ab225ae3 ("drm/bridge: dw-hdmi: add better clock disable control")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Compile-tested only.

 drivers/gpu/drm/bridge/synopsys/dw-hdmi.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c
index e75b128fa..1746200c5 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c
@@ -172,9 +172,9 @@ struct dw_hdmi {
 	bool bridge_is_on;		/* indicates the bridge is on */
 	bool rxsense;			/* rxsense state */
 	u8 phy_mask;			/* desired phy int mask settings */
-	u8 mc_clkdis;			/* clock disable register */
+	u8 mc_clkdis;			/* clock disable reg, audio_lock */
 
-	spinlock_t audio_lock;
+	spinlock_t audio_lock;		/* also protects mc_clkdis */
 	struct mutex audio_mutex;
 	unsigned int sample_iec958;
 	unsigned int sample_non_pcm;
@@ -2178,6 +2178,12 @@ static void dw_hdmi_enable_video_path(struct dw_hdmi *hdmi)
 	hdmi_writeb(hdmi, 0x16, HDMI_FC_CH1PREAM);
 	hdmi_writeb(hdmi, 0x21, HDMI_FC_CH2PREAM);
 
+	/*
+	 * mc_clkdis is shared with the audio enable/disable callbacks,
+	 * which run under audio_lock only.
+	 */
+	spin_lock_irq(&hdmi->audio_lock);
+
 	/* Enable pixel clock and tmds data path */
 	hdmi->mc_clkdis |= HDMI_MC_CLKDIS_HDCPCLK_DISABLE |
 			   HDMI_MC_CLKDIS_CSCCLK_DISABLE |
@@ -2204,6 +2210,8 @@ static void dw_hdmi_enable_video_path(struct dw_hdmi *hdmi)
 		hdmi_writeb(hdmi, HDMI_MC_FLOWCTRL_FEED_THROUGH_OFF_CSC_BYPASS,
 			    HDMI_MC_FLOWCTRL);
 	}
+
+	spin_unlock_irq(&hdmi->audio_lock);
 }
 
 /* Workaround to clear the overflow condition */
@@ -2318,7 +2326,9 @@ static int dw_hdmi_setup(struct dw_hdmi *hdmi,
 
 		/* HDMI Initialization Step E - Configure audio */
 		hdmi_clk_regenerator_update_pixel_clock(hdmi);
+		spin_lock_irq(&hdmi->audio_lock);
 		hdmi_enable_audio_clk(hdmi, hdmi->audio_enable);
+		spin_unlock_irq(&hdmi->audio_lock);
 	}
 
 	/* not for DVI mode */
@@ -3263,16 +3273,20 @@ static int dw_hdmi_detect_phy(struct dw_hdmi *hdmi)
 static void dw_hdmi_cec_enable(struct dw_hdmi *hdmi)
 {
 	mutex_lock(&hdmi->mutex);
+	spin_lock_irq(&hdmi->audio_lock);
 	hdmi->mc_clkdis &= ~HDMI_MC_CLKDIS_CECCLK_DISABLE;
 	hdmi_writeb(hdmi, hdmi->mc_clkdis, HDMI_MC_CLKDIS);
+	spin_unlock_irq(&hdmi->audio_lock);
 	mutex_unlock(&hdmi->mutex);
 }
 
 static void dw_hdmi_cec_disable(struct dw_hdmi *hdmi)
 {
 	mutex_lock(&hdmi->mutex);
+	spin_lock_irq(&hdmi->audio_lock);
 	hdmi->mc_clkdis |= HDMI_MC_CLKDIS_CECCLK_DISABLE;
 	hdmi_writeb(hdmi, hdmi->mc_clkdis, HDMI_MC_CLKDIS);
+	spin_unlock_irq(&hdmi->audio_lock);
 	mutex_unlock(&hdmi->mutex);
 }
 
-- 
2.34.1

