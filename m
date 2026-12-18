Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96118606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:32:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=W5540ieo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E384D1139C0;
	Fri, 18 Dec 2026 18:32:24 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 090B21139BE
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:32:17 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id BB6904E41A28;
 Fri, 18 Dec 2026 18:32:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 883266044E;
 Fri, 18 Dec 2026 18:32:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id B1C97103C1006; Fri, 18 Dec 2026 19:32:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797618728; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=qlqTEyU7jFXfnzstd8lr2OnfhlrTuOqg7IpkmFE3dQs=;
 b=W5540ieoldmAL0xeivl4ym6+ZNhRGjDWKn9c3SAKV7VLJXo/uISa1BIl5/ZBqjq+z6gBBo
 7UBJu3lkxsgTqs1pZXbDkrVn06fSG7Q8tmg+085CNTbvtkVUyMdz4tLHjVG10r0Mka+rxV
 /JthdmENXzzyGDMthgDA1XlGblxZByTgnztB8xRgel9jpFSogNbS6lkB7SJwjMCgIYIYu0
 j3pGCqteTYvEpOeLtn6kQWo92J59uS0PPxIAziCxlTrxOQkJKTiHv1saSCtGEblfLFZ8EA
 gSCSmqJ+9sw380Jp4RAuD1WoCsUdIRwmHOe54cNoX++J9Q4vLUA9GGR1fdKQGA==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:28:21 +0100
Subject: [PATCH v8 32/42] drm/connector: Expose DRM_MODE_*_COLORSPACES
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-vkms-all-config-v8-32-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
In-Reply-To: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
To: Haneen Mohammed <hamohammed.sa@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com, 
 Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Lucas De Marchi <demarchi@kernel.org>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Louis Chauvet <louis.chauvet@bootlin.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Kory Maincent <kory.maincent@bootlin.com>, sebastian.wick@redhat.com, 
 victoria@system76.com, thomas.petazzoni@bootlin.com, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, markyacoub@google.com, 
 Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4259;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=LMo6rLF+ZAwooKFaDFof79neDIOalWeaDIu76cjyrrg=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs6zZNFjBzxWK7/8BPM+TUj5eSL2pJRqnazq
 x9DOKthE82JAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7OhsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOKaeQ/8DzScwU7+82NUsGZyShA984sFRJDBG7/
 VinVgYtNwD+C0yizezY3TJKSOlB+LIa0Fw+m6EsvJL+ZXcTgzV1JNXc05XpNdyWBB4LpJZu4LQF
 UUWZa7SBEaTlM3RKptT9MuA+Egi8uUGv0QW3R6JxS96ndhftiHL7XqXxZrziZRnhEwejK91Wxbm
 3fqSXB110BquobI2m0Xa4oeOckpD0I0FK22ZuJZxoZDl13RaTaRWH0MgEcmMrO1CyXqvDarooy5
 pYUnQnQ9eCbHNPLtbgGqIHqJtgrEP+K5vgkILFHAqNGsudot9uGUvLAxyPjDb/fV2CF3rojXeEa
 dqxlnbh8bB1O8BE3YBA8SafR4id6/mHypH2OixbgTy1CusrTSJoDs25E4Ac8FQFknfcZlogXIvJ
 GBUC2kLIfXmskNJeih8eMDPtpMhBVLFz0D+C+9kFUVbc6vuhA6vjRPrOio3jpDV9kphVnJv63is
 vx7uuwfFLJ2Qsbl5FTm/wU1r1E2P9N7DfK4DjS7UtwZoNyssnzbkE+ILvc3IIszh2/fQJTi09Ou
 SLUgVZ44w95G7jKqzywLKD85e2ndqKHGnlV6CNfpC/7uOvTmbsnccvEJgUYFo+qV0bqoQuT9plv
 4q0C7p0xL+FMJABnm6y2MZF7vyC7VdOi1wf93J3xvnEUr9BOnGpI=
X-Developer-Key: i=louis.chauvet@bootlin.com; a=openpgp;
 fpr=8B7104AE9A272D6693F527F2EC1883F55E0B40A5
X-Last-TLS-Session-Version: TLSv1.3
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
	SPF_PASS,UPPERCASE_50_75,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

To validate vkms configuration without duplication, expose list of supported colorspace for HDMI and DP.

Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
 drivers/gpu/drm/drm_connector.c | 29 ++---------------------------
 include/drm/drm_connector.h     | 38 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 40 insertions(+), 27 deletions(-)

diff --git a/drivers/gpu/drm/drm_connector.c b/drivers/gpu/drm/drm_connector.c
index e604d9ea3058..8a0967f3daf6 100644
--- a/drivers/gpu/drm/drm_connector.c
+++ b/drivers/gpu/drm/drm_connector.c
@@ -1533,19 +1533,7 @@ const char *drm_get_colorspace_name(enum drm_colorspace colorspace)
 }
 EXPORT_SYMBOL(drm_get_colorspace_name);
 
-static const u32 hdmi_colorspaces =
-	BIT(DRM_MODE_COLORIMETRY_SMPTE_170M_YCC) |
-	BIT(DRM_MODE_COLORIMETRY_BT709_YCC) |
-	BIT(DRM_MODE_COLORIMETRY_XVYCC_601) |
-	BIT(DRM_MODE_COLORIMETRY_XVYCC_709) |
-	BIT(DRM_MODE_COLORIMETRY_SYCC_601) |
-	BIT(DRM_MODE_COLORIMETRY_OPYCC_601) |
-	BIT(DRM_MODE_COLORIMETRY_OPRGB) |
-	BIT(DRM_MODE_COLORIMETRY_BT2020_CYCC) |
-	BIT(DRM_MODE_COLORIMETRY_BT2020_RGB) |
-	BIT(DRM_MODE_COLORIMETRY_BT2020_YCC) |
-	BIT(DRM_MODE_COLORIMETRY_DCI_P3_RGB_D65) |
-	BIT(DRM_MODE_COLORIMETRY_DCI_P3_RGB_THEATER);
+static const u32 hdmi_colorspaces = DRM_MODE_HDMI_COLORSPACES;
 
 static const u32 hdmi_colorformats =
 	BIT(DRM_OUTPUT_COLOR_FORMAT_RGB444) |
@@ -1563,20 +1551,7 @@ static const u32 dp_colorformats =
  * As per DP 1.4a spec, 2.2.5.7.5 VSC SDP Payload for Pixel Encoding/Colorimetry
  * Format Table 2-120
  */
-static const u32 dp_colorspaces =
-	BIT(DRM_MODE_COLORIMETRY_RGB_WIDE_FIXED) |
-	BIT(DRM_MODE_COLORIMETRY_RGB_WIDE_FLOAT) |
-	BIT(DRM_MODE_COLORIMETRY_OPRGB) |
-	BIT(DRM_MODE_COLORIMETRY_DCI_P3_RGB_D65) |
-	BIT(DRM_MODE_COLORIMETRY_BT2020_RGB) |
-	BIT(DRM_MODE_COLORIMETRY_BT601_YCC) |
-	BIT(DRM_MODE_COLORIMETRY_BT709_YCC) |
-	BIT(DRM_MODE_COLORIMETRY_XVYCC_601) |
-	BIT(DRM_MODE_COLORIMETRY_XVYCC_709) |
-	BIT(DRM_MODE_COLORIMETRY_SYCC_601) |
-	BIT(DRM_MODE_COLORIMETRY_OPYCC_601) |
-	BIT(DRM_MODE_COLORIMETRY_BT2020_CYCC) |
-	BIT(DRM_MODE_COLORIMETRY_BT2020_YCC);
+static const u32 dp_colorspaces = DRM_MODE_DP_COLORSPACES;
 
 static const struct drm_prop_enum_list broadcast_rgb_names[] = {
 	{ DRM_HDMI_BROADCAST_RGB_AUTO, "Automatic" },
diff --git a/include/drm/drm_connector.h b/include/drm/drm_connector.h
index d9aa372939bd..753e082ce6a5 100644
--- a/include/drm/drm_connector.h
+++ b/include/drm/drm_connector.h
@@ -602,6 +602,44 @@ enum drm_colorspace {
 	DRM_MODE_COLORIMETRY_COUNT
 };
 
+/*
+ * Colorspaces a HDMI connector can carry, per CTA-861-H. This is the set
+ * drm_mode_create_hdmi_colorspace_property() reduces its argument to.
+ */
+#define DRM_MODE_HDMI_COLORSPACES (				\
+	BIT(DRM_MODE_COLORIMETRY_SMPTE_170M_YCC) |		\
+	BIT(DRM_MODE_COLORIMETRY_BT709_YCC) |			\
+	BIT(DRM_MODE_COLORIMETRY_XVYCC_601) |			\
+	BIT(DRM_MODE_COLORIMETRY_XVYCC_709) |			\
+	BIT(DRM_MODE_COLORIMETRY_SYCC_601) |			\
+	BIT(DRM_MODE_COLORIMETRY_OPYCC_601) |			\
+	BIT(DRM_MODE_COLORIMETRY_OPRGB) |			\
+	BIT(DRM_MODE_COLORIMETRY_BT2020_CYCC) |			\
+	BIT(DRM_MODE_COLORIMETRY_BT2020_RGB) |			\
+	BIT(DRM_MODE_COLORIMETRY_BT2020_YCC) |			\
+	BIT(DRM_MODE_COLORIMETRY_DCI_P3_RGB_D65) |		\
+	BIT(DRM_MODE_COLORIMETRY_DCI_P3_RGB_THEATER))
+
+/*
+ * Colorspaces a DisplayPort connector can carry, per DP v2.0 (VSC SDP).
+ * This is the set drm_mode_create_dp_colorspace_property() reduces its
+ * argument to.
+ */
+#define DRM_MODE_DP_COLORSPACES (				\
+	BIT(DRM_MODE_COLORIMETRY_RGB_WIDE_FIXED) |		\
+	BIT(DRM_MODE_COLORIMETRY_RGB_WIDE_FLOAT) |		\
+	BIT(DRM_MODE_COLORIMETRY_OPRGB) |			\
+	BIT(DRM_MODE_COLORIMETRY_DCI_P3_RGB_D65) |		\
+	BIT(DRM_MODE_COLORIMETRY_BT2020_RGB) |			\
+	BIT(DRM_MODE_COLORIMETRY_BT601_YCC) |			\
+	BIT(DRM_MODE_COLORIMETRY_BT709_YCC) |			\
+	BIT(DRM_MODE_COLORIMETRY_XVYCC_601) |			\
+	BIT(DRM_MODE_COLORIMETRY_XVYCC_709) |			\
+	BIT(DRM_MODE_COLORIMETRY_SYCC_601) |			\
+	BIT(DRM_MODE_COLORIMETRY_OPYCC_601) |			\
+	BIT(DRM_MODE_COLORIMETRY_BT2020_CYCC) |			\
+	BIT(DRM_MODE_COLORIMETRY_BT2020_YCC))
+
 /**
  * enum drm_output_color_format - Output Color Format
  *

-- 
2.56.0

