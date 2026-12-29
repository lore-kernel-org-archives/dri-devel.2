Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2172606A335
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=m9mwuL+B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 09F2110F7D8;
	Tue, 29 Dec 2026 16:18:56 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5EC2C10F7D6
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 16:18:16 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4f154008758so2974559f8f.0
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 08:18:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798561095; x=1799165895;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YeGHH2wtfNG2d58+gLb+4M6+G5bpD0c+njHryGlbJNU=;
 b=m9mwuL+BVPLrwfUNXPnmBVBsX3G1sJ3hlSL1AQK3BQ7qer6xsdaysu602uVBuEtrnX
 W4wjRZkv3hTq9XhUyEtdM37yIBBxuMRpZap02z8Nf06762fHjXSaMQuTzyvZF39KRL5k
 g8P/zaScfjuP5PUxJiAs8FquMo845kexw/HA0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798561095; x=1799165895;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YeGHH2wtfNG2d58+gLb+4M6+G5bpD0c+njHryGlbJNU=;
 b=n6FA7QrsFJ4cUuB44gN81/4zJoJ3rRcfvVZVrDAiP83tbza3ykhaGNnGh3BabjIRUT
 K2+mm+NlYBn+skpoYZLZGI50D7iZ/aLcoTgZ2K2HWMh8Th/xGRzd6BVAgLPv60D4eYr1
 HrGaKqMwPLM5+m9I1eM6tzdiVzoJaU8vHBAC3G5erMZMAaHCTRB9FEiYcNvbwGAJh8Qn
 TLkQg27DY13m8SdbxEDMqdcsKf+SDXbkivT6cC/3+GS/4w5Hc110KOzzpHMbpNUBxVpC
 O0MmIs4qffXlM4X0G6Nrj7dbtin0WYZEcAFeLyrQs7lIMu+5MKY/FiUjwfKWSZHzLWp8
 Poxw==
X-Forwarded-Encrypted: i=1;
 AL+hErHw2Phg57wuP7GfO1U5oyp3i7ejQm5kTOu06zwI4NHcseuQyDQg6VdfsK9WMqxEIc1ESbydcoCbyio=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGeoczkFQMOcg8echkP+XnR6Id9/+/t5vOm14O3WIFc99VsxV4C
 pCbAYTzZP2cHFR6tkPUVCR+yJ592/tsAbGg9gzsmZRQO9lg/qM2fHgBiSARP/Qtj2WM=
X-Gm-Gg: AZFdTZdeUCeVdzobQ5fvn3S1ar+zivqV/Qmq+PDF0Jy/ItrAXX/jX3oQrp4/510knOw
 p++GnyfNh1ouVdlw1WXJAvLGWspVejIIH2EuFwPBF0W7XqG5BHyecTPiq3njq7aHEGtnh7GtGde
 /e/ED4UDueAr7DPASq6coDv+1Y7bADXgDtl8LSINd8b4s47KPqaZBcYZqvdcwp5ttFbQbNhA4Be
 0TCNEL8Kg3CB716AGKfpXuUmxHdWS26e+p5LK/OsWWtaq/DFpJ0PuPF02/wl4bRidwrWZDmqKcL
 JSUlWGt/vS5/qG5205T6jXpY5xV4m1jaeQ9I5C8FQq2KEH3OTAoBZq17VdRlNlHgTd2sk5ipaY+
 2R+2zG4JfxRIll3bZshXo5NFHiSrjQ9tpe1JeF3C+76dFb1VRTqNlRAccREZ9pqAybTdxmrkukB
 JKaFu0AwkjjYZV4IG++kPH8ZhkmdJ2p+RTbaKk8aTruTtt28DfL08BWfq4BTxI7q4jru51+gfqH
 kDQN7ubuu7rJnh7tELTvlpc8TliIXI+97XshdkDy/mZ7/R+N38EuvFZIYPISE/IKtbZOppQAh2p
 9iJYoEkCs8YZDysxQ48asF9Pb0Q7U7As+L7+4Ek69rBvb1sgII7T1UGABARe4rpcawOJqf/YuI3
 iXwhBjIQ6NHrltBhjSrEJ5E4sw+jUnu0EYpyl7RgWlIKN2GkR167pfXY9dsd0huzd+kT1Lu8UqA
 3gn/MiNPB5+ktJGi1xCN03VXUQPubrnQlZ/QPmtDkEZDOR
X-Received: by 2002:a05:600d:6504:20b0:4bd:d38b:41be with SMTP id
 5b1f17b1804b1-4bdd38b46famr233242575e9.24.1798561094611; 
 Tue, 29 Dec 2026 08:18:14 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcc57fe06sm651180005e9.1.2026.12.29.08.18.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 08:18:14 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: michael@amarulasolutions.com, linux-amarula@amarulasolutions.com,
 =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
 simon.holesch@bshg.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 David Airlie <airlied@gmail.com>, Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [RFC PATCH v4 1/6] drm/panel: Add atomic_sro_enable_resources hook
Date: Tue, 29 Dec 2026 17:17:57 +0100
Message-ID: <20261229161806.384921-2-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229161806.384921-1-dario.binacchi@amarulasolutions.com>
References: <20261229161806.384921-1-dario.binacchi@amarulasolutions.com>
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

A panel has no state to read out of the hardware, so it is still
considered powered down when its pipeline is read out as active. A
commit that doesn't need a modeset won't prepare and enable it, and
its driver never acquires its resources.

Add the atomic_sro_enable_resources hook for a panel driver to
acquire them without touching the hardware. The panel bridge calls it
when the state read out is installed and, on success, marks the panel
as prepared and enabled.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

(no changes since v3)

Changes in v3:
- Rename the hook to atomic_sro_enable_resources
- Make the patch standalone. It no longer depends on "drm/panel:
  Prepare and enable panels read out as active"

Changes in v2:
- Rename the hook to sro_enable_resources
- Call the hook from the panel bridge install state added by the
  state readout series

 drivers/gpu/drm/drm_panel.c | 23 +++++++++++++++++++++++
 include/drm/drm_panel.h     | 10 ++++++++++
 2 files changed, 33 insertions(+)

diff --git a/drivers/gpu/drm/drm_panel.c b/drivers/gpu/drm/drm_panel.c
index 3d5e24e90aed..4f838e033574 100644
--- a/drivers/gpu/drm/drm_panel.c
+++ b/drivers/gpu/drm/drm_panel.c
@@ -348,6 +348,28 @@ panel_bridge_connector_readout(struct drm_bridge *bridge,
 	return 0;
 }
 
+/*
+ * The firmware left the panel enabled. Let its driver acquire the
+ * resources that the next disable of the pipeline will release.
+ */
+static void
+panel_bridge_install_state(struct drm_bridge *bridge,
+			   struct drm_bridge_state *bridge_state,
+			   struct drm_crtc_state *crtc_state,
+			   struct drm_connector_state *conn_state)
+{
+	struct drm_panel *panel = drm_bridge_to_panel(bridge);
+
+	if (!panel->funcs || !panel->funcs->atomic_sro_enable_resources)
+		return;
+
+	if (panel->funcs->atomic_sro_enable_resources(panel))
+		return;
+
+	panel->prepared = true;
+	panel->enabled = true;
+}
+
 static const struct drm_bridge_funcs panel_bridge_bridge_funcs = {
 	.attach = panel_bridge_attach,
 	.detach = panel_bridge_detach,
@@ -363,6 +385,7 @@ static const struct drm_bridge_funcs panel_bridge_bridge_funcs = {
 	.debugfs_init = panel_bridge_debugfs_init,
 	.atomic_sro_readout_state = panel_bridge_readout_state,
 	.atomic_sro_compare_state = drm_atomic_helper_bridge_compare_state,
+	.atomic_sro_install_state = panel_bridge_install_state,
 	.atomic_sro_connector_readout = panel_bridge_connector_readout,
 };
 
diff --git a/include/drm/drm_panel.h b/include/drm/drm_panel.h
index d9059a9606fc..b829d27062b8 100644
--- a/include/drm/drm_panel.h
+++ b/include/drm/drm_panel.h
@@ -136,6 +136,16 @@ struct drm_panel_funcs {
 	 * Allows panels to create panels-specific debugfs files.
 	 */
 	void (*debugfs_init)(struct drm_panel *panel, struct dentry *root);
+
+	/**
+	 * @atomic_sro_enable_resources:
+	 *
+	 * Acquire the resources of a panel found enabled when the hardware
+	 * state was read out, without touching the hardware.
+	 *
+	 * This function is optional.
+	 */
+	int (*atomic_sro_enable_resources)(struct drm_panel *panel);
 };
 
 struct drm_panel_follower_funcs {
-- 
2.43.0

