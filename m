Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E603606A690
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:36:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=kzdpR4N6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04AF3113450;
	Fri, 11 Dec 2026 14:36:42 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B516011344B
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 14:35:40 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4a358881793so605049f8f.0
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:35:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796999739; x=1797604539;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qmq8k1cn8Vst+He92XLgwTxsy6ReBfCjv8JZstoLk80=;
 b=kzdpR4N6i9cqLJRErXtFu1TPFjBiQYYATdZiAOjHQMHO7Kh+iYQUL6SUluEiBLFEUY
 mS6QWpTDGK9X///s3/ROaRKpuzi0tS75ldcZCZktgPMLtIgyY113cnBlb7AYHSQJEvtG
 H2sXK0J+UM7SGr2KfrzQnHYWlQiuCJdBhvbvk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796999739; x=1797604539;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qmq8k1cn8Vst+He92XLgwTxsy6ReBfCjv8JZstoLk80=;
 b=GMCo1w25jHhae1sYcdw3LFGvKuHKlZeV2L/a/D3dXkp0fdblotCf6gQK9cktOqbKjN
 EdiLGt83i6bIll0OWKr98lB5RmWFpqP39pW1ntQalpCZxxoX1EN+lOjqSxYK/WiUXGk/
 WtisqSvnDb5QacRn0UV0398xFobyVhytmWwmBL3Ew6jLwDAc1CMNALioIdSl4tb4nkr5
 bjyyB+5Bi87quogdr+tLlwLUJxelQRDJusaq8eA3023gJO+YDj8UmjjM0HFkumeqqewk
 AO4RGzf08LOr/brNEflpbWV7leBAWg8iBiY0r4nZkB0rOL55LHspWZlRpAHrgYyYcToq
 fT7A==
X-Forwarded-Encrypted: i=1;
 AL+hErGT1ZTgJeCF4BUZ2ArXstkJGesIOfa16fp6J7M5ir7v1SIBA4JLlAXfj+GX1KRfP7ybqmqISFRMjz4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGHfaLNC4Q718Kj1j02dpV6LfyJ9m+n7f29FCNwjSNcTjR+f4iJ
 EWvoeyR7Ntp3ZT5FP+/cKsjZ3Xu5Ira2UV0786rdtI/H/MrILmSrBa2kkUwyDXTs9iY=
X-Gm-Gg: AZFdTZce3oBY+k6uFaBCR4zXQOcLgyp67l1lL6SIvhlE/wgcU8+hte2U85dK+8L5Dxk
 jnBnnigiyGo+3DMnWAkWPrg8S8z8OBkR+RQ7n0oJwdRkeYV1g4sKUNmTpcV6bIc2aAIolc9GiM2
 ltvcEkG1ELWiLD8UFY2IiXTkC58RJMprp2HHbws+qOcGYK4kwOZyQ+ImYopkbTr4RMqWvWR5awm
 krTvh74Fo6pXqKeT/2soiZMQh73JX5E2NV3BRD4Vu6l4HR014+SiDNgnkauyUiya4oWSwPIIioz
 RR01lffeB6/zmsOXVqDaPLOw/dSIlLRwxxYWszxbMhlOnG/UZx9iy2JOAl/Qsf3qBXzlGCZWubF
 wJjghLRGK+hRG2Fo1puY1En/kYnmonuyDubOMHDwIgUSdPDPBDM9yl3VI+k74ATO/6DCC6fj03x
 DwdoVy4gp/oFe4YuoJjGh4K3FdP3eClZPa6g06nAddR/QtdJRd2YLB7rzL3rzm7Kw46zrHyTvJ5
 +8amezi1wf0jgcBF8zkACIyIDi+98Rf6C4QKIy2SPsH9mPt4xZPV/WhVbWafll1o6L1mLoPaQg4
 SmraZB3/spKcLyz38PNXJNEy1KfpCkE2lhlCd2JfEFsKK8t4mG4EG+oRdUMXrDDfpD1qQEz+lB4
 rMzeUhaLrmGG33ujFYWpi1pRXGoVeF46AZAgtriaiLxb2AuysD7LuyJTP1NcFAxzOAlKYmYEEXE
 8UYO2gzFAGZk0+QOo8FEzCA50/+XX4
X-Received: by 2002:a05:6000:2b87:b0:4a2:ee0f:4fa3 with SMTP id
 ffacd0b85a97d-4e33acde61dmr3628421f8f.8.1796999739124; 
 Fri, 11 Dec 2026 06:35:39 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-82-88-50-146.business.telecomitalia.it. [82.88.50.146])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e341e7ab52sm6229904f8f.28.2026.12.11.06.35.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 06:35:38 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: linux-amarula@amarulasolutions.com, michael@amarulasolutions.com,
 =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
 simon.holesch@bshg.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 David Airlie <airlied@gmail.com>, Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [RFC PATCH v3 1/6] drm/panel: Add atomic_sro_enable_resources hook
Date: Fri, 11 Dec 2026 15:35:06 +0100
Message-ID: <20261211143522.1625424-2-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211143522.1625424-1-dario.binacchi@amarulasolutions.com>
References: <20261211143522.1625424-1-dario.binacchi@amarulasolutions.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
index ba5b0b0a8fad..e06388edf2eb 100644
--- a/drivers/gpu/drm/drm_panel.c
+++ b/drivers/gpu/drm/drm_panel.c
@@ -345,6 +345,28 @@ panel_bridge_connector_readout(struct drm_bridge *bridge,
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
@@ -360,6 +382,7 @@ static const struct drm_bridge_funcs panel_bridge_bridge_funcs = {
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

