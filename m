Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0509960A260B
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:39:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=BpDeL+KG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C41B410F799;
	Wed, 23 Dec 2026 12:39:02 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4F8BC10F5F6
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 12:38:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1798029528;
 bh=ZymmOnkN98eYPkUOxPW3VcqApotl+YQT49qhxKlk00U=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=BpDeL+KG/CfL8iU+5oMq1pCCGrlZ6viHP9IlF4+Aqt1R54AIWyKsu3UaTCpETuFPG
 U/zcnWWvvycTNWbCQsVfPSlgo1ULSGSM+SUpgByOX2C6ZGmvF+D6rpYCoYdgkoAYfa
 Vf18Ug/6pCyWbPL7PnVa3F62m8CFreRUGmEtajpkXW5ixezogi3TUjzEgj4CVR4Ljp
 U0GTuQcfS8fvs3Kk3LVnPkJxAIsTfjZfd/hBoofNIo2wG+gQK37vqKluOTs40TdKdZ
 Jryuma2mJtE5i17eNkk3rEgyhtiE0sSIlBNeDvsqG+nVgx+OKKKfMKP8Oan06U8lIe
 3izAaFEeVgTLw==
Received: from localhost (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id BB8FC17E3C74;
 Wed, 23 Dec 2026 13:38:48 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Wed, 23 Dec 2026 14:38:37 +0200
Subject: [PATCH 09/27] drm/display: hdmi: Add helper for ACR params in FRL mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-hdmi21-frl-v1-9-ec4c74878c2e@collabora.com>
References: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
In-Reply-To: <20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com>
To: Helge Deller <deller@gmx.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>
Cc: kernel@collabora.com, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.15.2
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

Commit fec450ca15af ("drm/display: hdmi: provide central data authority
for ACR params") introduced drm_hdmi_acr_get_n_cts() as the generic
helper for the Audio Clock Regeneration N and CTS values, but it only
covers TMDS operation, where the reference clock is the TMDS character
rate.

Introduce the drm_hdmi_acr_get_frl_n_cts() companion helper for FRL
mode, where the recommended N values are keyed by the FRL rate per lane,
while the expected CTS is derived from the FRL character rate, i.e. the
FRL rate / 18.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/display/drm_hdmi_helper.c | 76 +++++++++++++++++++++++++++++++
 include/drm/display/drm_hdmi_helper.h     |  6 +++
 2 files changed, 82 insertions(+)

diff --git a/drivers/gpu/drm/display/drm_hdmi_helper.c b/drivers/gpu/drm/display/drm_hdmi_helper.c
index 44f7cf542cbc..2b8230fabe4c 100644
--- a/drivers/gpu/drm/display/drm_hdmi_helper.c
+++ b/drivers/gpu/drm/display/drm_hdmi_helper.c
@@ -442,6 +442,82 @@ drm_hdmi_acr_get_n_cts(unsigned long long tmds_char_rate,
 }
 EXPORT_SYMBOL(drm_hdmi_acr_get_n_cts);
 
+struct drm_hdmi_acr_frl_n_entry {
+	u8 frl_rate_per_lane;
+	u16 n_32k;
+	u16 n_44k1;
+	u16 n_48k;
+};
+
+static const struct drm_hdmi_acr_frl_n_entry hdmi_acr_frl_n[] = {
+	{ .frl_rate_per_lane = 3,  .n_32k = 4224, .n_44k1 = 5292, .n_48k = 5760, },
+	{ .frl_rate_per_lane = 6,  .n_32k = 4032, .n_44k1 = 5292, .n_48k = 6048, },
+	{ .frl_rate_per_lane = 8,  .n_32k = 4032, .n_44k1 = 3969, .n_48k = 6048, },
+	{ .frl_rate_per_lane = 10, .n_32k = 3456, .n_44k1 = 3969, .n_48k = 5184, },
+	{ .frl_rate_per_lane = 12, .n_32k = 3072, .n_44k1 = 3969, .n_48k = 4752, },
+};
+
+/**
+ * drm_hdmi_acr_get_frl_n_cts() - get N and CTS values for ACR in FRL mode
+ *
+ * @frl_rate_per_lane: FRL bit rate per lane (Gbps) as used by the HDMI connector
+ * @sample_rate: audio sample rate
+ * @out_n: a pointer to write the N value
+ * @out_cts: a pointer to write the CTS value
+ *
+ * Get the N and CTS values when the link operates in Fixed Rate Link (FRL)
+ * mode, following the recommended N and expected CTS values defined by the
+ * HDMI 2.1 specification. @sample_rate corresponds to the Fs value, see HDMI
+ * 1.4b sections 7.2.4 - 7.2.6 on how to select Fs for non-L-PCM formats.
+ *
+ * Note that only the HDMI 2.1 FRL rates are currently supported, for any
+ * other @frl_rate_per_lane the recommended optimal N value is used instead.
+ */
+void
+drm_hdmi_acr_get_frl_n_cts(u8 frl_rate_per_lane,
+			   unsigned int sample_rate,
+			   unsigned int *out_n,
+			   unsigned int *out_cts)
+{
+	const struct drm_hdmi_acr_frl_n_entry *entry = NULL;
+	unsigned int n = 0, mult = 1;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(hdmi_acr_frl_n); i++) {
+		if (hdmi_acr_frl_n[i].frl_rate_per_lane == frl_rate_per_lane) {
+			entry = &hdmi_acr_frl_n[i];
+			break;
+		}
+	}
+
+	if (entry) {
+		/*
+		 * Don't change the order, 192 kHz is divisible by 48k and 32k,
+		 * but it should use 48k entry.
+		 */
+		if (sample_rate % 48000 == 0) {
+			n = entry->n_48k;
+			mult = sample_rate / 48000;
+		} else if (sample_rate % 44100 == 0) {
+			n = entry->n_44k1;
+			mult = sample_rate / 44100;
+		} else if (sample_rate % 32000 == 0) {
+			n = entry->n_32k;
+			mult = sample_rate / 32000;
+		}
+	}
+
+	if (n)
+		n *= mult;
+	else /* Recommended optimal value, HDMI 1.4b, Section 7.2.1 */
+		n = 128 * sample_rate / 1000;
+
+	*out_n = n;
+	*out_cts = DIV_ROUND_CLOSEST_ULL(frl_rate_per_lane * 1000000000ULL * n,
+					 18ULL * 128 * sample_rate);
+}
+EXPORT_SYMBOL(drm_hdmi_acr_get_frl_n_cts);
+
 /**
  * drm_hdmi_mode_needs_scrambling() - Check if an HDMI mode requires scrambling
  * @mode: Display mode to check
diff --git a/include/drm/display/drm_hdmi_helper.h b/include/drm/display/drm_hdmi_helper.h
index 0b88e4dc08c6..282799d0ad4b 100644
--- a/include/drm/display/drm_hdmi_helper.h
+++ b/include/drm/display/drm_hdmi_helper.h
@@ -36,6 +36,12 @@ drm_hdmi_acr_get_n_cts(unsigned long long tmds_char_rate,
 		       unsigned int *out_n,
 		       unsigned int *out_cts);
 
+void
+drm_hdmi_acr_get_frl_n_cts(u8 frl_rate_per_lane,
+			   unsigned int sample_rate,
+			   unsigned int *out_n,
+			   unsigned int *out_cts);
+
 bool
 drm_hdmi_mode_needs_scrambling(const struct drm_display_mode *mode,
 			       unsigned int bpc, enum drm_output_color_format fmt);

-- 
2.56.0

