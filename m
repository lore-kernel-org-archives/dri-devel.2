Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3195606A683
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 01:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Tcjpr8uO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ECC3810E911;
	Thu, 31 Dec 2026 01:16:23 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C6A0710E3C9
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 01:15:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1798679716;
 bh=7QyTgTQZxUCG63V1L/9xziPDQzMLpxj89I+eCcpCmxY=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=Tcjpr8uOvS/CQdQy45EA5IXKUsCegPp1nodTZkSMtqCdTxN+WcLfHJ/+kKfMKdma5
 /CnSAthNxwM4DspcFaWkuhSlxxgvu1ga/tsn/2vH/gmb8J46qcpM5RW0bHtPLDWW2A
 xZX5qfqfahB4Do1d/YR9OPbbd9vHwYcMz0MXXLzYwpk5Bl3FJ8U55iQ0PDW5vrxBMq
 Lj3+GyNGUiBJiPIeoY4Jot1kgKuV/5PFkTzHcj46wh2Nrzb28MliURhZeZMvJJX4Xx
 OGh4lqvRzcSqa+rdn2dSsuhJfGuZV001jeQQG2oNUUcfzy3z0Q3rvnDs4eXoPWyqj8
 DDGGOIbm2ohyA==
Received: from localhost (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 31D4817E0EE1;
 Thu, 31 Dec 2026 02:15:16 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Thu, 31 Dec 2026 03:14:13 +0200
Subject: [PATCH 02/11] drm/edid: Add helper to build HF-VSIF from display mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-hdmi21-allm-v1-2-e7318ba37732@collabora.com>
References: <20261231-hdmi21-allm-v1-0-e7318ba37732@collabora.com>
In-Reply-To: <20261231-hdmi21-allm-v1-0-e7318ba37732@collabora.com>
To: Helge Deller <deller@gmx.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Daniel Stone <daniel.stone@collabora.com>, 
 Marius Vlad <marius.vlad@collabora.com>, kernel@collabora.com, 
 linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add drm_hdmi_forum_vendor_infoframe_from_display_mode(), the HF-VSIF
counterpart of drm_hdmi_vendor_infoframe_from_display_mode().

The helper only populates the 3D structure fields derived from the
display mode.  The other HF-VSIF fields (e.g. ALLM, CCBPC) depend on
connector state and are left to be filled in by the caller.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/gpu/drm/drm_edid.c | 42 ++++++++++++++++++++++++++++++++++++++++++
 include/drm/drm_edid.h     |  5 +++++
 2 files changed, 47 insertions(+)

diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index cb1e9e522d28..a3511e7b5214 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -7823,6 +7823,48 @@ drm_hdmi_vendor_infoframe_from_display_mode(struct hdmi_vendor_infoframe *frame,
 }
 EXPORT_SYMBOL(drm_hdmi_vendor_infoframe_from_display_mode);
 
+/**
+ * drm_hdmi_forum_vendor_infoframe_from_display_mode() - fill an HDMI Forum
+ * vendor infoframe with data from a DRM display mode
+ * @frame: HDMI Forum Vendor InfoFrame
+ * @connector: the connector
+ * @mode: DRM display mode
+ *
+ * Initializes @frame and populates the mode-derived fields, namely the
+ * extended 3D structure / 3D_Valid fields, from @mode.
+ *
+ * The HF-VSIF is used to signal HDMI 2.x features such as Auto Low-Latency
+ * Mode (ALLM) and the colour content bit depth (CCBPC). Only the 3D-related
+ * fields are derived from the display mode here; the remaining feature-specific
+ * fields are expected to be filled in by the caller based on connector state.
+ *
+ * The caller is responsible for making sure the sink supports the HF-VSIF, i.e.
+ * it advertises an HDMI Forum Sink Capability Data Structure (HF-SCDS).
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+int
+drm_hdmi_forum_vendor_infoframe_from_display_mode(struct hdmi_forum_vendor_infoframe *frame,
+						  const struct drm_connector *connector,
+						  const struct drm_display_mode *mode)
+{
+	int err;
+
+	if (!frame || !connector || !mode ||
+	    !connector->display_info.has_hdmi_infoframe)
+		return -EINVAL;
+
+	err = hdmi_forum_vendor_infoframe_init(frame);
+	if (err < 0)
+		return err;
+
+	frame->s3d_f_struct = s3d_structure_from_display_mode(mode);
+	frame->s3d_valid = (frame->s3d_f_struct != HDMI_3D_STRUCTURE_INVALID);
+
+	return 0;
+}
+EXPORT_SYMBOL(drm_hdmi_forum_vendor_infoframe_from_display_mode);
+
 static void drm_parse_tiled_block(struct drm_connector *connector,
 				  const struct displayid_block *block)
 {
diff --git a/include/drm/drm_edid.h b/include/drm/drm_edid.h
index a2617aa34edf..677f993e4f06 100644
--- a/include/drm/drm_edid.h
+++ b/include/drm/drm_edid.h
@@ -32,6 +32,7 @@ struct drm_display_mode;
 struct drm_edid;
 struct drm_printer;
 struct hdmi_avi_infoframe;
+struct hdmi_forum_vendor_infoframe;
 struct hdmi_vendor_infoframe;
 struct i2c_adapter;
 
@@ -369,6 +370,10 @@ int
 drm_hdmi_vendor_infoframe_from_display_mode(struct hdmi_vendor_infoframe *frame,
 					    const struct drm_connector *connector,
 					    const struct drm_display_mode *mode);
+int
+drm_hdmi_forum_vendor_infoframe_from_display_mode(struct hdmi_forum_vendor_infoframe *frame,
+						  const struct drm_connector *connector,
+						  const struct drm_display_mode *mode);
 
 void
 drm_hdmi_avi_infoframe_quant_range(struct hdmi_avi_infoframe *frame,

-- 
2.56.0

