Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE8B606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xKXazYlJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 827DB10F146;
	Fri, 25 Dec 2026 09:33:25 +0000 (UTC)
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com
 [209.85.128.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F6D910E678
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 14:37:13 +0000 (UTC)
Received: by mail-yw1-f172.google.com with SMTP id
 00721157ae682-8b4d26094beso16724947b3.1
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 06:37:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798036632; x=1798641432; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Eio1A3d3yB3s6thrv2YEYTZcfwHPD1UqLp3aMPLG3l8=;
 b=xKXazYlJYEHhhcUOW05BG3GxA1qeLIVU+uxskbtgRgqbLga3H3H+2sIJZlP3P2YAIj
 ZoKy3v1T2BFHkQxp1bciqUOiHXTvroXWMUT16UsuSytRuuW2fhAbaVoAxfdrkWjNP/s+
 HoKffVxcA5OXk+ksJhVPijbdZmnuhXUG/RVOWikk4cXMFB6WkQ2AGERVzm8NZobDZmPZ
 +VLSwmFne3v/EwUWCo8AYdEx0kv5PU4biQfa6fcKbo1IaJ7R2PdFd8gex2W/xi802fts
 K8hxQQusctmKQjdvhnH1R9ZEG0a8XW+aVIuAcFtUOk5uLjB/2tWlx2T+nIC0AUTQIGKX
 39Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798036632; x=1798641432;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Eio1A3d3yB3s6thrv2YEYTZcfwHPD1UqLp3aMPLG3l8=;
 b=jIE4j2b/heEMqYMaSezjx9OIJFzmbCEg4IAVy8asKXtXJaZzqCai87nPnDVRkHuZhF
 se+4p2sqa0xjPk4UZxzay0tne/aWyTChoZO3n+BjdmEnl+W0VNWumSIG4xPyB2GxEH6I
 GLn+qASw9gNmzSd8EjWKWiMn+S5UHCZ0eyp/J4PmSjJSizFN/AkpL7vu2dcKcLgH5nx5
 xznA6yw+mmXffRzZe9dviLEF6UqeR56/+KpK+eJ2OBfcE6wRV9R1aS1FoJX4IQuIL11l
 pYHjVVe259Hmb8CEBk+xcl56gGX/l27+SFBdwJ1xB6fiTsA+WnAd7f43EfB+7fG944Mx
 R3kQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEG5h+f33dhLRLQOsQoHUet3sl0zJkqcfCMvXWPFNRH2UzaBan/AWvEhioApS+1DpDZvIow8NHPnkk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEnRBWNYzv2Q0GWKHNtqwtNLvHfhplC7Tbu4kTTcq0RXAGH83UH
 geXSeDY7GPnn8g9kyVs5exgTlAakz6r44hvQVDwXPCTaREcu+FGC9kir
X-Gm-Gg: AZFdTZcmQiQuo5YYj+LxwOdrabwK1BP+jrCOX1hPyGC7GyUT2zRk7Wt/WOirCOjvPw5
 CmAxH+AZHpfrbB5kD5vh0Jehcj8RmWqeUD+0nZFis85JWJzvrBdSQF2l38ubluHCUehe+R8a4fg
 1Et9eHf/oi8/OxLZ0ntUJSMh9e/Wl1fud3zcRenMoJrpydUqI7ACmioV94FseR+VxOT9rw5q0Ib
 E9iWurl8XIIBPgzUZmo5ju7jn/DFhum5l8h7hDmdNZGF2GO0C+GGHIr5Zu/1ylDviGBfsI2FE7l
 DR5qCekZnDc/5EkEGFi9sykCGYh1VVfeKYZTBpUsgyHcC7dcS2whrm5sJNLDh9OMpb/uHJ5CB9F
 B3XXBrxmqGirh+VE/jbkxtHR+miarUE3NPGV5WWCbAMYZTnZpIz9yvaZnUCUnCqHnzqGejEdm/m
 LgDzsMVPSkIw1BPDujO9rdA8eRPnbe3JUx0PTA42Rhakj3GbKKgx3c/pxRSROHHQhYYbPfv6M7O
 3Le2MOmsLpfVAdqIzNbILwPE9yraO8kh0zJ37gBcZV+giNzWTgsSCElkLNlLufFHgmpsgH9FbKD
 9P/jUQlDAHbcuB077imS0yxV1CZBXN5I6tR4bBwqpfideuyUbmZvP7uCXEzByUS8MsgcPmpVWel
 J5pZ7eRab+XKldZo1yu758hoTHAxeUYqaYuTOUkgikaZoYP8WpdwMIEO0gKOLsufzaO3sKiQxWA
 ULgzkjA8Hn0qtk8DKtbg==
X-Received: by 2002:a05:690c:e3ec:b0:8b3:8c44:26df with SMTP id
 00721157ae682-8b9192629demr23966557b3.34.1798036632411; 
 Wed, 23 Dec 2026 06:37:12 -0800 (PST)
Received: from mac (c-174-61-102-217.hsd1.fl.comcast.net. [174.61.102.217])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b90024d6besm43047397b3.28.2026.12.23.06.37.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 06:37:12 -0800 (PST)
From: Alejandro Selin <alesel@gmail.com>
To: 
Cc: Alejandro Selin <alesel@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Jani Nikula <jani.nikula@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
Subject: [PATCH] drm/dp: Add Dual-Link DVI quirk for Apple A1306 adapter
Date: Wed, 23 Dec 2026 09:36:56 -0500
Message-ID: <20261223143700.13272-1-alesel@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:33:16 +0000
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

The Apple Mini DisplayPort to Dual-Link DVI adapter (A1306, OUI
00-10-fa, device ID "m2DVIa") sets DP_DETAILED_CAP_INFO_AVAILABLE in
DPCD 0x80 but leaves the max TMDS clock byte (DPCD 0x81) zeroed.
Consequently, drm_dp_downstream_max_tmds_clock() returns 0 and drivers
fall back to Single-Link DVI limits (165 MHz), pruning 2560x1440@60Hz
(241.5 MHz) modes.

Add DP_DPCD_QUIRK_DVI_DUAL_LINK for the Apple m2DVIa branch device so
drm_dp_downstream_max_tmds_clock() reports the 330 MHz Dual-Link DVI
limit.

Signed-off-by: Alejandro Selin <alesel@gmail.com>
---
 drivers/gpu/drm/display/drm_dp_helper.c | 15 +++++++++++++--
 drivers/gpu/drm/i915/display/intel_dp.c |  3 ++-
 include/drm/display/drm_dp_helper.h     | 11 ++++++++++-
 3 files changed, 25 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/display/drm_dp_helper.c b/drivers/gpu/drm/display/drm_dp_helper.c
index a2959db1d..4e313832d 100644
--- a/drivers/gpu/drm/display/drm_dp_helper.c
+++ b/drivers/gpu/drm/display/drm_dp_helper.c
@@ -1338,13 +1338,15 @@ EXPORT_SYMBOL(drm_dp_downstream_max_dotclock);
  * @dpcd: DisplayPort configuration data
  * @port_cap: port capabilities
  * @drm_edid: EDID
+ * @desc: Device descriptor filled by drm_dp_read_desc()
  *
  * Returns: HDMI/DVI downstream facing port max TMDS clock in kHz on success,
  * or 0 if max TMDS clock not defined
  */
 int drm_dp_downstream_max_tmds_clock(const u8 dpcd[DP_RECEIVER_CAP_SIZE],
 				     const u8 port_cap[4],
-				     const struct drm_edid *drm_edid)
+				     const struct drm_edid *drm_edid,
+				     const struct drm_dp_desc *desc)
 {
 	if (!drm_dp_is_branch(dpcd))
 		return 0;
@@ -1390,6 +1392,8 @@ int drm_dp_downstream_max_tmds_clock(const u8 dpcd[DP_RECEIVER_CAP_SIZE],
 	case DP_DS_PORT_TYPE_DVI:
 		if ((dpcd[DP_DOWNSTREAMPORT_PRESENT] & DP_DETAILED_CAP_INFO_AVAILABLE) == 0)
 			return 165000;
+		if (desc && drm_dp_has_quirk(desc, DP_DPCD_QUIRK_DVI_DUAL_LINK))
+			return 330000;
 		/* FIXME what to do about DVI dual link? */
 		return port_cap[1] * 2500;
 	default:
@@ -1675,6 +1679,7 @@ void drm_dp_downstream_debug(struct seq_file *m,
 {
 	bool detailed_cap_info = dpcd[DP_DOWNSTREAMPORT_PRESENT] &
 				 DP_DETAILED_CAP_INFO_AVAILABLE;
+	struct drm_dp_desc desc;
 	int clk;
 	int bpc;
 	char id[7];
@@ -1733,7 +1738,10 @@ void drm_dp_downstream_debug(struct seq_file *m,
 		if (clk > 0)
 			seq_printf(m, "\t\tMax dot clock: %d kHz\n", clk);
 
-		clk = drm_dp_downstream_max_tmds_clock(dpcd, port_cap, drm_edid);
+		if (drm_dp_read_desc(aux, &desc, true))
+			memset(&desc, 0, sizeof(desc));
+
+		clk = drm_dp_downstream_max_tmds_clock(dpcd, port_cap, drm_edid, &desc);
 		if (clk > 0)
 			seq_printf(m, "\t\tMax TMDS clock: %d kHz\n", clk);
 
@@ -2559,6 +2567,9 @@ static const struct dpcd_quirk dpcd_quirk_list[] = {
 	{ OUI(0x90, 0xCC, 0x24), DEVICE_ID('S', 'Y', 'N', 'A', 0x53, 0x22), true, BIT(DP_DPCD_QUIRK_DSC_THROUGHPUT_BPP_LIMIT) },
 	{ OUI(0x90, 0xCC, 0x24), DEVICE_ID('S', 'Y', 'N', 'A', 0x53, 0x31), true, BIT(DP_DPCD_QUIRK_DSC_THROUGHPUT_BPP_LIMIT) },
 	{ OUI(0x90, 0xCC, 0x24), DEVICE_ID('S', 'Y', 'N', 'A', 0x53, 0x33), true, BIT(DP_DPCD_QUIRK_DSC_THROUGHPUT_BPP_LIMIT) },
+	/* Apple Mini DisplayPort to Dual-Link DVI Adapter (A1306) leaves max TMDS clock 0 */
+	{ OUI(0x00, 0x10, 0xfa), DEVICE_ID('m', '2', 'D', 'V', 'I', 'a'), true,
+	  BIT(DP_DPCD_QUIRK_DVI_DUAL_LINK) },
 };
 
 #undef OUI
diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index 477419579..0ed2c5172 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -6178,7 +6178,8 @@ intel_dp_update_dfp(struct intel_dp *intel_dp,
 	intel_dp->dfp.max_tmds_clock =
 		drm_dp_downstream_max_tmds_clock(intel_dp->dpcd,
 						 intel_dp->downstream_ports,
-						 drm_edid);
+						 drm_edid,
+						 &intel_dp->desc);
 
 	intel_dp->dfp.pcon_max_frl_bw =
 		drm_dp_get_pcon_max_frl_bw(intel_dp->dpcd,
diff --git a/include/drm/display/drm_dp_helper.h b/include/drm/display/drm_dp_helper.h
index 5b05a7fbe..769ffbe85 100644
--- a/include/drm/display/drm_dp_helper.h
+++ b/include/drm/display/drm_dp_helper.h
@@ -350,6 +350,7 @@ struct drm_dp_aux_msg {
 
 struct cec_adapter;
 struct drm_connector;
+struct drm_dp_desc;
 struct drm_edid;
 
 /**
@@ -729,7 +730,8 @@ int drm_dp_downstream_max_dotclock(const u8 dpcd[DP_RECEIVER_CAP_SIZE],
 				   const u8 port_cap[4]);
 int drm_dp_downstream_max_tmds_clock(const u8 dpcd[DP_RECEIVER_CAP_SIZE],
 				     const u8 port_cap[4],
-				     const struct drm_edid *drm_edid);
+				     const struct drm_edid *drm_edid,
+				     const struct drm_dp_desc *desc);
 int drm_dp_downstream_min_tmds_clock(const u8 dpcd[DP_RECEIVER_CAP_SIZE],
 				     const u8 port_cap[4],
 				     const struct drm_edid *drm_edid);
@@ -870,6 +872,13 @@ enum drm_dp_quirk {
 	 * specific DSC pixel throughput.
 	 */
 	DP_DPCD_QUIRK_DSC_THROUGHPUT_BPP_LIMIT,
+	/**
+	 * @DP_DPCD_QUIRK_DVI_DUAL_LINK:
+	 *
+	 * The branch device is a Dual-Link DVI adapter capable of 330 MHz TMDS
+	 * clock despite reporting 0 in its max TMDS clock DPCD capability byte.
+	 */
+	DP_DPCD_QUIRK_DVI_DUAL_LINK,
 };
 
 /**
-- 
2.98.0

