Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BCAE606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:36:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rjdqMa9A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3893F10EDD6;
	Mon, 21 Dec 2026 08:36:17 +0000 (UTC)
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com
 [209.85.219.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1FED110E2F9
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 01:19:51 +0000 (UTC)
Received: by mail-qv1-f46.google.com with SMTP id
 6a1803df08f44-9247e3ea98cso9056116d6.1
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 17:19:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797815990; x=1798420790; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aKuwnNPeO/JrmeCKLeDJRYdRrp03HfbBrmI269h91WE=;
 b=rjdqMa9AdgkdZser7xJJlEDXbuYpe1R8xASf7KJprr1zAcMGNFQsZGRTOXiru1gNP9
 ecatymRwHfrInGFwL8IerhV8baEMdAgOk6qKIRi68PFVDPjOv4INmHt7he/0zVZZcNiz
 BSjZbdmjzCWFYeT22DhIDJjwPJ24fB684Zd1Wt1WLoaBymAD8yqORa6lny9bJgOW0xKz
 mWIYlcML41EjGatf3KE7PtqQ20dtqZcVT0o9B64pcKgiHbQ9ngvNCIXRPgd3cD+qSUFe
 me8TxRycQ4Ek7bG0ffKjlAj2oxt6meeYyuEkxp4gMHBOw8EPU2s/K801pIgOI4Tv0b1w
 VKhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797815990; x=1798420790;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=aKuwnNPeO/JrmeCKLeDJRYdRrp03HfbBrmI269h91WE=;
 b=lQnDc7sWAQe9oeQMlHk8Ffj0dPITX9fA2J0WLuoTAPe2SRWxunlF/U/AaK6mxdqXHK
 MBThgmzyP89PePL9sNf24KOb2K0V0+WvJs1mJrcJldl4mSHpPQiZg4GLlQOXFVsqIqAg
 AKEpAuTm/bE/fMs3AAy/chGWxc7qt5i9F5X0MMoXhr0ZVs1TKSh9D5akC8oXzQuKdtl3
 tXwcR6Qnhvm/zjjoTPHTpsajJjdaclfpXUyGRR5V/8VYMY5a88BObeiFklBtcA5+ZueV
 zk+uw1PzXK778027Wa9AE/3Vj1GE1YFTZD4h8i5Jiu+RI+ryBi2RfFcuvsZfxtmJNOcr
 FYpQ==
X-Gm-Message-State: AB4q+uHvxuGCeXbvMOLRDB75Fqg0oGk5VwJZfboMb9L+puADYSB2sG/B
 Qh6ebA10d/3irPRPBqH5Sg8lpkfmZbyjrKjfmR1+y+sRbyG7GiDyy4JD
X-Gm-Gg: AZFdTZddQ4g8gpUx3yvh2WwlPA/iZFnpxmphg6DUvUbeZ8+YrMUihuT4ECTLoTaHqOl
 0Z8RlanvwVfCYEGRPSwPelG1VcN3pjzmvjuwLm4tAw2vXxokwDri+nDe8o0FvKIItGYK8xe6APU
 zEGgW5cN+Fkb+vPOYI97bV98kZd5Ps6hC7dA66mBZJc34m4CrpV27QT/dkcS9vqmlUwx8nIUStP
 9xCzCLM8Z9fyEKYSsyMcKyWPqXpSKf+ZCkwOkd94pSx1EssCADXIrOZtGvW7fQ5KJx8elnJ9gbk
 kP26e7QdnkKh2eccO1737A1YVYFG0Tt+brc/Vb006yGzS4cTnwgU9BoFucs58R7fMesgfWBQe5v
 sy8tdl/mVBL1n7aZqBbBCOq8UtPQ+Rc8OaTOaq0y65Js5vtY+TaLp1cZ4NHytZkbCgGUmEVM13v
 1uM7chBiGjWSPTGz3RfBC6HeWtwKhSCU9utIKLPPOq+Hbv7L2fc3cX7rGi7q0i2Hcuo5J2g7v/Y
 IGE762jwT/GoZwFslqO8GL8yFjYodMuo6di2OQPXWi8b99HFYDxm9OPGW1AkuwT6/X1ERcKKFBN
 15xRxXSp0rGellCozPAdcIHEHuwY+21LI60ZmBmUeAa5N3S3aRMj8/a8KOUaQ+7t/t9dqnO47qi
 cYhHZQ8apymXjk4/tO514qkTFO1ZMHA==
X-Received: by 2002:a05:6214:2f0d:b0:924:200b:c59b with SMTP id
 6a1803df08f44-9246ef181e0mr99676606d6.46.1797815990106; 
 Sun, 20 Dec 2026 17:19:50 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu.
 [128.210.106.74]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-92484c67a98sm22431426d6.43.2026.12.20.17.19.49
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
Subject: [PATCH 2/2] drm/bridge: dw-hdmi: Latch bus formats in atomic_enable
Date: Mon, 21 Dec 2026 01:19:21 +0000
Message-ID: <20261221011924.20107-3-gyf161023@gmail.com>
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

dw_hdmi_bridge_atomic_check() writes the negotiated bus formats straight
into hdmi->hdmi_data, which dw_hdmi_setup() also uses from the hotplug
IRQ thread. A TEST_ONLY or rejected commit therefore replaces the
formats of the active mode, and a check running during a hotplug
dw_hdmi_setup() can change them halfway through. Either way the CSC and
AVI infoframe are set up for the wrong formats and colours are wrong.

Copy the formats from the committed bridge state in atomic_enable under
hdmi->mutex, and drop the atomic_check.

Found by static analysis.

Fixes: 6c3c719936da ("drm/bridge: synopsys: dw-hdmi: add bus format negociation")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Compile-tested only.

 drivers/gpu/drm/bridge/synopsys/dw-hdmi.c | 34 +++++++++--------------
 1 file changed, 13 insertions(+), 21 deletions(-)

diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c
index 1746200c5..9bf4bbb30 100644
--- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c
+++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi.c
@@ -2892,26 +2892,6 @@ static u32 *dw_hdmi_bridge_atomic_get_input_bus_fmts(struct drm_bridge *bridge,
 	return input_fmts;
 }
 
-static int dw_hdmi_bridge_atomic_check(struct drm_bridge *bridge,
-				       struct drm_bridge_state *bridge_state,
-				       struct drm_crtc_state *crtc_state,
-				       struct drm_connector_state *conn_state)
-{
-	struct dw_hdmi *hdmi = bridge->driver_private;
-
-	hdmi->hdmi_data.enc_out_bus_format =
-			bridge_state->output_bus_cfg.format;
-
-	hdmi->hdmi_data.enc_in_bus_format =
-			bridge_state->input_bus_cfg.format;
-
-	dev_dbg(hdmi->dev, "input format 0x%04x, output format 0x%04x\n",
-		bridge_state->input_bus_cfg.format,
-		bridge_state->output_bus_cfg.format);
-
-	return 0;
-}
-
 static int dw_hdmi_bridge_attach(struct drm_bridge *bridge,
 				 struct drm_encoder *encoder,
 				 enum drm_bridge_attach_flags flags)
@@ -3002,12 +2982,25 @@ static void dw_hdmi_bridge_atomic_enable(struct drm_bridge *bridge,
 					 struct drm_atomic_commit *state)
 {
 	struct dw_hdmi *hdmi = bridge->driver_private;
+	struct drm_bridge_state *bridge_state;
 	struct drm_connector *connector;
 
 	connector = drm_atomic_get_new_connector_for_encoder(state,
 							     bridge->encoder);
+	bridge_state = drm_atomic_get_new_bridge_state(state, bridge);
 
 	mutex_lock(&hdmi->mutex);
+	/*
+	 * Latch the negotiated bus formats only once the state is committed.
+	 * Writing them from atomic_check would let a TEST_ONLY or later
+	 * rejected commit change the formats used by a hotplug poweron,
+	 * and races with dw_hdmi_setup(), which runs under hdmi->mutex only.
+	 */
+	hdmi->hdmi_data.enc_out_bus_format = bridge_state->output_bus_cfg.format;
+	hdmi->hdmi_data.enc_in_bus_format = bridge_state->input_bus_cfg.format;
+	dev_dbg(hdmi->dev, "input format 0x%04x, output format 0x%04x\n",
+		bridge_state->input_bus_cfg.format,
+		bridge_state->output_bus_cfg.format);
 	hdmi->disabled = false;
 	hdmi->curr_conn = connector;
 	dw_hdmi_update_power(hdmi);
@@ -3038,7 +3031,6 @@ static const struct drm_bridge_funcs dw_hdmi_bridge_funcs = {
 	.atomic_create_state = drm_atomic_helper_bridge_create_state,
 	.attach = dw_hdmi_bridge_attach,
 	.detach = dw_hdmi_bridge_detach,
-	.atomic_check = dw_hdmi_bridge_atomic_check,
 	.atomic_get_output_bus_fmts = dw_hdmi_bridge_atomic_get_output_bus_fmts,
 	.atomic_get_input_bus_fmts = dw_hdmi_bridge_atomic_get_input_bus_fmts,
 	.atomic_enable = dw_hdmi_bridge_atomic_enable,
-- 
2.34.1

