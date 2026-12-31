Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BBCF606A698
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 01:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=FAlCOVDs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7B72210E8D4;
	Thu, 31 Dec 2026 01:15:30 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1D1A410E3C9
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 01:15:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1798679719;
 bh=TFffdQ7ri+eLG1YBFhb7eOtghs0T9hql13Ucg/D6DAY=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=FAlCOVDsuzRO50eLMfvc2ITM2OqLphNecAA3D/7B7sz3ZDhqRawvFbb2Y0GW8TrPF
 J96tIOFRmBW8ek3y9nWHgOAFzLjuiPo62QtRlcaqtE219rrj1Bm/YSb6R0WTQODqtY
 bWJoSiqV+gn84f33M2lnJHbARsVFxcVay+JoN4mHkm7MH+vAdrczbqs4EeV3rhSMdk
 NatpzfOF9nYdTY7opcejLGHNdMjiM2uv3Z0/N0WYmXgfvmaGkRmoGyYdG2B4+AdvN3
 GaJNFvnkslg8/OKyulboaJD0MvuLLunyeWs6mPKvHD9cEEYM2gC7xcvCOeQmH1JOki
 ieZkrvFBeVV4Q==
Received: from localhost (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 4F20117E0FA8;
 Thu, 31 Dec 2026 02:15:19 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Thu, 31 Dec 2026 03:14:17 +0200
Subject: [PATCH 06/11] video/hdmi: Decode HF-VSIF in hdmi_infoframe_log()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-hdmi21-allm-v1-6-e7318ba37732@collabora.com>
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

Extend the infoframe logger so that an HDMI Forum VSIF is dumped with
its actual contents (HF-VSIF version, ALLM, CCBPC, plus all 3D-related
fields when 3D_Valid is set) instead of being rejected as "not a HDMI
vendor infoframe".

Introduce two small string-table helpers (hdmi_3d_pref_2d_view and
hdmi_3d_view_depend) and dispatch on the OUI from
hdmi_vendor_any_infoframe_log() into a new
hdmi_forum_vendor_infoframe_log().

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/video/hdmi.c | 68 ++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)

diff --git a/drivers/video/hdmi.c b/drivers/video/hdmi.c
index 72ee7411df84..874ad6a045a0 100644
--- a/drivers/video/hdmi.c
+++ b/drivers/video/hdmi.c
@@ -28,6 +28,7 @@
 #include <linux/export.h>
 #include <linux/hdmi.h>
 #include <linux/string.h>
+#include <linux/string_choices.h>
 #include <linux/device.h>
 
 #define hdmi_log(fmt, ...) dev_printk(level, dev, fmt, ##__VA_ARGS__)
@@ -1721,6 +1722,68 @@ hdmi_3d_structure_get_name(enum hdmi_3d_structure s3d_struct)
 	return "Reserved";
 }
 
+static const char *hdmi_3d_pref_2d_view_get_name(enum hdmi_3d_pref_2d_view view)
+{
+	switch (view) {
+	case HDMI_3D_PREF_2D_VIEW_NONE:	return "No preferred view";
+	case HDMI_3D_PREF_2D_VIEW_RIGHT: return "Right view";
+	case HDMI_3D_PREF_2D_VIEW_LEFT:	return "Left view";
+	case HDMI_3D_PREF_2D_VIEW_ANY:	return "Either view";
+	}
+	return "Reserved";
+}
+
+static const char *hdmi_3d_view_depend_get_name(enum hdmi_3d_view_depend dep)
+{
+	switch (dep) {
+	case HDMI_3D_VIEW_DEPEND_NONE:	return "No view-dependent rendering";
+	case HDMI_3D_VIEW_DEPEND_RIGHT:	return "Right view is view-dependent";
+	case HDMI_3D_VIEW_DEPEND_LEFT:	return "Left view is view-dependent";
+	case HDMI_3D_VIEW_DEPEND_BOTH:	return "Both views are view-dependent";
+	}
+	return "Reserved";
+}
+
+static void
+hdmi_forum_vendor_infoframe_log(const char *level,
+				struct device *dev,
+				const struct hdmi_forum_vendor_infoframe *hfvf)
+{
+	hdmi_log("    HF-VSIF version: %u\n", hfvf->hf_vsif_ver);
+	hdmi_log("    ALLM: %s\n", str_yes_no(hfvf->allm));
+	if (!hfvf->ccbpc)
+		hdmi_log("    CCBPC: not indicated\n");
+	else if (hfvf->ccbpc > 9)
+		hdmi_log("    CCBPC: reserved (%u)\n", hfvf->ccbpc);
+	else
+		hdmi_log("    CCBPC: %u bpc\n", hfvf->ccbpc + 7);
+
+	if (!hfvf->s3d_valid) {
+		hdmi_log("    3D: not valid\n");
+		return;
+	}
+
+	hdmi_log("    3D structure: %s\n",
+		 hdmi_3d_structure_get_name(hfvf->s3d_f_struct));
+	if (hfvf->s3d_f_struct >= HDMI_3D_STRUCTURE_SIDE_BY_SIDE_HALF)
+		hdmi_log("    3D extension data: %u\n", hfvf->s3d_f_ext_data);
+
+	if (hfvf->s3d_addinfo_present) {
+		hdmi_log("    3D dual view: %s\n", str_yes_no(hfvf->s3d_dualview));
+		hdmi_log("    3D view dependency: %s\n",
+			 hdmi_3d_view_depend_get_name(hfvf->s3d_view_depend));
+		hdmi_log("    3D preferred 2D view: %s\n",
+			 hdmi_3d_pref_2d_view_get_name(hfvf->s3d_pref_2d_view));
+	}
+
+	if (hfvf->s3d_dispdata_present)
+		hdmi_log("    3D disparity data: version %u, %u byte(s)\n",
+			 hfvf->s3d_dispdata_version, hfvf->s3d_dispdata_length);
+	if (hfvf->s3d_metadata_present)
+		hdmi_log("    3D metadata: type %u, %u byte(s)\n",
+			 hfvf->s3d_metadata_type, hfvf->s3d_metadata_length);
+}
+
 static void
 hdmi_vendor_any_infoframe_log(const char *level,
 			      struct device *dev,
@@ -1731,6 +1794,11 @@ hdmi_vendor_any_infoframe_log(const char *level,
 	hdmi_infoframe_log_header(level, dev,
 				  (const struct hdmi_any_infoframe *)frame);
 
+	if (frame->any.oui == HDMI_FORUM_IEEE_OUI) {
+		hdmi_forum_vendor_infoframe_log(level, dev, &frame->hdmi_forum);
+		return;
+	}
+
 	if (frame->any.oui != HDMI_IEEE_OUI) {
 		hdmi_log("    not a HDMI vendor infoframe\n");
 		return;

-- 
2.56.0

