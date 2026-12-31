Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E058B606A684
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 01:15:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=qX5a0QhV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 792C310E12F;
	Thu, 31 Dec 2026 01:15:30 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BDFFC10E12F
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 01:15:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1798679715;
 bh=d38mfs3Lu/jHprvAOz/f1hdkgSXAKJLXgI4+gAQWgYQ=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=qX5a0QhVuEf9ijuwnPj3BwoiQ/xs41xbic2E2tRigtSP7pMEgfxm47PgVEUIdYYFS
 g88bcllOM66QrCgJf4MnyY5VNFBWLUYeYOHzLHyhgji+YyhfzRoLG1VftcfJvVLVBQ
 V+Rf9wJd8X5PHm91yKRV+uP2BgEJjyuX9T3c0mQpPUXugccvwwYL3cjxpfXnDj3BNc
 EG0kH9U4fHr8+gHL9+seE2cLfnP2tg+b09frKsLse3MzENbvhVBMFJUzaLKD/Td7u+
 OsM16wRdGfIC9wjtQR71q/zWOSokqJBPPVuwvqkc3/NqjuAWN5is9+5UT728cZRlf4
 0I/C951b8lZ3g==
Received: from localhost (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 61AC317E0E6F;
 Thu, 31 Dec 2026 02:15:15 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Date: Thu, 31 Dec 2026 03:14:12 +0200
Subject: [PATCH 01/11] video/hdmi: Add HDMI Forum Vendor Specific InfoFrame
 (HF-VSIF) support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-hdmi21-allm-v1-1-e7318ba37732@collabora.com>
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

Provide support for the HDMI Forum Vendor Specific InfoFrame (HF-VSIF)
introduced in HDMI 2.0 and extended by HDMI 2.1, which is required to
signal features such as Auto Low-Latency Mode (ALLM), colour content bit
depth (CCBPC) and extended 3D structures.

Add the corresponding data structures, enums and the init/check/pack
helpers, mirroring the existing hdmi_vendor_infoframe API.  The new HDMI
Forum OUI is routed through hdmi_vendor_any_infoframe_check() and
hdmi_vendor_any_infoframe_pack_only() so that callers can transparently
emit either the legacy HDMI VSIF or the HF-VSIF.

The infoframe log and unpack helpers do not yet decode HF-VSIF content;
this is handled in subsequent patches.

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
 drivers/video/hdmi.c | 248 +++++++++++++++++++++++++++++++++++++++++++++++++--
 include/linux/hdmi.h |  88 ++++++++++++++++++
 2 files changed, 328 insertions(+), 8 deletions(-)

diff --git a/drivers/video/hdmi.c b/drivers/video/hdmi.c
index 7eeadac2de69..72ee7411df84 100644
--- a/drivers/video/hdmi.c
+++ b/drivers/video/hdmi.c
@@ -685,6 +685,233 @@ ssize_t hdmi_vendor_infoframe_pack(struct hdmi_vendor_infoframe *frame,
 }
 EXPORT_SYMBOL(hdmi_vendor_infoframe_pack);
 
+/**
+ * hdmi_forum_vendor_infoframe_init() - initialize an HDMI Forum Vendor
+ *                                      Specific InfoFrame (HF-VSIF)
+ * @frame: HDMI Forum Vendor InfoFrame
+ *
+ * Initializes @frame to the minimal valid HF-VSIF, as defined by the
+ * HDMI 2.1 specification. The caller is expected to fill in the
+ * feature-specific fields (e.g. @allm, @ccbpc or the 3D fields)
+ * before passing the frame to hdmi_forum_vendor_infoframe_pack().
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+int hdmi_forum_vendor_infoframe_init(struct hdmi_forum_vendor_infoframe *frame)
+{
+	memset(frame, 0, sizeof(*frame));
+
+	frame->type = HDMI_INFOFRAME_TYPE_VENDOR;
+	frame->version = 1;
+
+	frame->oui = HDMI_FORUM_IEEE_OUI;
+	frame->hf_vsif_ver = 1;
+
+	frame->s3d_f_struct = HDMI_3D_STRUCTURE_INVALID;
+	frame->length = HDMI_FORUM_VENDOR_INFOFRAME_SIZE;
+
+	return 0;
+}
+EXPORT_SYMBOL(hdmi_forum_vendor_infoframe_init);
+
+static size_t hdmi_forum_vendor_infoframe_length(const struct hdmi_forum_vendor_infoframe *frame)
+{
+	size_t length = HDMI_FORUM_VENDOR_INFOFRAME_SIZE;
+
+	if (!frame->s3d_valid)
+		return length;
+
+	length++;
+
+	/* For side by side (half) we also need to provide 3D_Ext_Data */
+	if (frame->s3d_f_struct >= HDMI_3D_STRUCTURE_SIDE_BY_SIDE_HALF)
+		length++;
+
+	if (frame->s3d_addinfo_present)
+		length++;
+
+	if (frame->s3d_dispdata_present)
+		length += frame->s3d_dispdata_length + 1;
+
+	if (frame->s3d_metadata_present)
+		length += frame->s3d_metadata_length + 1;
+
+	return length;
+}
+
+static int hdmi_forum_vendor_infoframe_check_only(const struct hdmi_forum_vendor_infoframe *frame)
+{
+	if (frame->type != HDMI_INFOFRAME_TYPE_VENDOR ||
+	    frame->version != 1 ||
+	    frame->oui != HDMI_FORUM_IEEE_OUI ||
+	    frame->hf_vsif_ver != 1)
+		return -EINVAL;
+
+	/* CCBPC values above 9 (16 bpc) are reserved */
+	if (frame->ccbpc > 9)
+		return -EINVAL;
+
+	if (frame->s3d_valid) {
+		size_t data_len = 0;
+
+		if (frame->s3d_f_struct == HDMI_3D_STRUCTURE_INVALID)
+			return -EINVAL;
+		if (frame->s3d_dispdata_present) {
+			if (!frame->s3d_dispdata_length)
+				return -EINVAL;
+			data_len += frame->s3d_dispdata_length;
+		}
+		if (frame->s3d_metadata_present) {
+			if (!frame->s3d_metadata_length)
+				return -EINVAL;
+			data_len += frame->s3d_metadata_length;
+		}
+		if (data_len > sizeof(frame->s3d_data))
+			return -EINVAL;
+	}
+
+	if (frame->length != hdmi_forum_vendor_infoframe_length(frame) ||
+	    frame->length > HDMI_MAX_INFOFRAME_SIZE)
+		return -EINVAL;
+
+	return 0;
+}
+
+/**
+ * hdmi_forum_vendor_infoframe_check() - check a HF-VSIF
+ * @frame: HDMI Forum Vendor InfoFrame
+ *
+ * Validates that the infoframe is consistent and updates derived fields
+ * (e.g. length) based on other fields.
+ *
+ * Return: 0 on success or a negative error code on failure.
+ */
+int hdmi_forum_vendor_infoframe_check(struct hdmi_forum_vendor_infoframe *frame)
+{
+	frame->length = hdmi_forum_vendor_infoframe_length(frame);
+
+	return hdmi_forum_vendor_infoframe_check_only(frame);
+}
+EXPORT_SYMBOL(hdmi_forum_vendor_infoframe_check);
+
+/**
+ * hdmi_forum_vendor_infoframe_pack_only() - write an HF-VSIF to binary buffer
+ * @frame: HDMI Forum Vendor InfoFrame
+ * @buffer: destination buffer
+ * @size: size of buffer
+ *
+ * Packs the information contained in the @frame structure into a binary
+ * representation that can be written into the corresponding controller
+ * registers. Also computes the checksum as required by section 5.3.5 of the
+ * HDMI 1.4 specification, which is preserved for the HF-VSIF by HDMI 2.1
+ * specification.
+ *
+ * Return: the number of bytes packed into the binary buffer or a negative
+ * error code on failure.
+ */
+ssize_t hdmi_forum_vendor_infoframe_pack_only(const struct hdmi_forum_vendor_infoframe *frame,
+					      void *buffer, size_t size)
+{
+	u8 *ptr = buffer;
+	size_t length;
+	int ret;
+
+	ret = hdmi_forum_vendor_infoframe_check_only(frame);
+	if (ret)
+		return ret;
+
+	length = HDMI_INFOFRAME_HEADER_SIZE + frame->length;
+
+	if (size < length)
+		return -ENOSPC;
+
+	memset(buffer, 0, size);
+
+	ptr[0] = frame->type;
+	ptr[1] = frame->version;
+	ptr[2] = frame->length;
+	ptr[3] = 0; /* checksum */
+
+	/* HDMI Forum OUI */
+	ptr[4] = 0xd8;
+	ptr[5] = 0x5d;
+	ptr[6] = 0xc4;
+
+	ptr[7] = frame->hf_vsif_ver;
+
+	ptr[8] = ((frame->ccbpc & 0xf) << 4) | (frame->allm << 1) | frame->s3d_valid;
+
+	if (frame->s3d_valid) {
+		ptr[9] = ((frame->s3d_f_struct & 0xf) << 4) |
+			 (frame->s3d_addinfo_present << 3) |
+			 (frame->s3d_dispdata_present << 2) |
+			 (frame->s3d_metadata_present << 1);
+
+		ptr += 10;
+		if (frame->s3d_f_struct >= HDMI_3D_STRUCTURE_SIDE_BY_SIDE_HALF)
+			*ptr++ = (frame->s3d_f_ext_data & 0xf) << 4;
+
+		if (frame->s3d_addinfo_present)
+			*ptr++ = (frame->s3d_dualview << 4) |
+				 ((frame->s3d_view_depend & 0x3) << 2) |
+				 (frame->s3d_pref_2d_view & 0x3);
+
+		if (frame->s3d_dispdata_present) {
+			*ptr++ = ((frame->s3d_dispdata_version & 0x7) << 5) |
+				 (frame->s3d_dispdata_length & 0x1f);
+			memcpy(ptr, frame->s3d_data, frame->s3d_dispdata_length);
+			ptr += frame->s3d_dispdata_length;
+		}
+
+		if (frame->s3d_metadata_present) {
+			const u8 *meta = frame->s3d_data;
+
+			if (frame->s3d_dispdata_present)
+				meta += frame->s3d_dispdata_length;
+
+			*ptr++ = ((frame->s3d_metadata_type & 0x7) << 5) |
+				 (frame->s3d_metadata_length & 0x1f);
+			memcpy(ptr, meta, frame->s3d_metadata_length);
+		}
+	}
+
+	hdmi_infoframe_set_checksum(buffer, length);
+
+	return length;
+}
+EXPORT_SYMBOL(hdmi_forum_vendor_infoframe_pack_only);
+
+/**
+ * hdmi_forum_vendor_infoframe_pack() - check an HF-VSIF and write it to
+ *                                      binary buffer
+ * @frame: HDMI Forum Vendor infoframe
+ * @buffer: destination buffer
+ * @size: size of buffer
+ *
+ * Validates that the infoframe is consistent and updates derived fields
+ * (e.g. length) based on other fields, after which it packs the information
+ * contained in the @frame structure into a binary representation that can be
+ * written into the corresponding controller registers. This function also
+ * computes the checksum as required by section 5.3.5 of the HDMI 1.4
+ * specification, which is preserved for the HF-VSIF by the HDMI 2.1
+ * specification.
+ *
+ * Return: the number of bytes packed into the binary buffer or a negative
+ * error code on failure.
+ */
+ssize_t hdmi_forum_vendor_infoframe_pack(struct hdmi_forum_vendor_infoframe *frame,
+					 void *buffer, size_t size)
+{
+	int ret;
+
+	ret = hdmi_forum_vendor_infoframe_check(frame);
+	if (ret)
+		return ret;
+
+	return hdmi_forum_vendor_infoframe_pack_only(frame, buffer, size);
+}
+EXPORT_SYMBOL(hdmi_forum_vendor_infoframe_pack);
+
 static int
 hdmi_vendor_any_infoframe_check_only(const union hdmi_vendor_any_infoframe *frame)
 {
@@ -851,11 +1078,13 @@ hdmi_vendor_any_infoframe_check(union hdmi_vendor_any_infoframe *frame)
 	if (ret)
 		return ret;
 
-	/* we only know about HDMI vendor infoframes */
-	if (frame->any.oui != HDMI_IEEE_OUI)
-		return -EINVAL;
+	if (frame->any.oui == HDMI_IEEE_OUI)
+		return hdmi_vendor_infoframe_check(&frame->hdmi);
 
-	return hdmi_vendor_infoframe_check(&frame->hdmi);
+	if (frame->any.oui == HDMI_FORUM_IEEE_OUI)
+		return hdmi_forum_vendor_infoframe_check(&frame->hdmi_forum);
+
+	return -EINVAL;
 }
 
 /*
@@ -871,11 +1100,14 @@ hdmi_vendor_any_infoframe_pack_only(const union hdmi_vendor_any_infoframe *frame
 	if (ret)
 		return ret;
 
-	/* we only know about HDMI vendor infoframes */
-	if (frame->any.oui != HDMI_IEEE_OUI)
-		return -EINVAL;
+	if (frame->any.oui == HDMI_IEEE_OUI)
+		return hdmi_vendor_infoframe_pack_only(&frame->hdmi, buffer, size);
 
-	return hdmi_vendor_infoframe_pack_only(&frame->hdmi, buffer, size);
+	if (frame->any.oui == HDMI_FORUM_IEEE_OUI)
+		return hdmi_forum_vendor_infoframe_pack_only(&frame->hdmi_forum,
+							     buffer, size);
+
+	return -EINVAL;
 }
 
 /*
diff --git a/include/linux/hdmi.h b/include/linux/hdmi.h
index 7d96821b486d..489dbd9720ff 100644
--- a/include/linux/hdmi.h
+++ b/include/linux/hdmi.h
@@ -76,6 +76,7 @@ enum hdmi_infoframe_type {
 #define HDMI_AUDIO_INFOFRAME_SIZE  10
 #define HDMI_DRM_INFOFRAME_SIZE    26
 #define HDMI_VENDOR_INFOFRAME_SIZE  4
+#define HDMI_FORUM_VENDOR_INFOFRAME_SIZE 5
 
 /*
  * HDMI 1.3a table 5-14 states that the largest InfoFrame_length is 27,
@@ -86,6 +87,14 @@ enum hdmi_infoframe_type {
  */
 #define HDMI_MAX_INFOFRAME_SIZE    27
 
+/*
+ * Upper bound for the combined HF-VSIF 3D disparity data and metadata
+ * content: the maximum payload minus the fixed HF-VSIF fields (PB1-PB5),
+ * the 3D flags byte (PB6) and at least one disparity/metadata header byte.
+ */
+#define HDMI_FORUM_VENDOR_3D_DATA_SIZE \
+	(HDMI_MAX_INFOFRAME_SIZE - HDMI_FORUM_VENDOR_INFOFRAME_SIZE - 2)
+
 #define HDMI_INFOFRAME_SIZE(type)	\
 	(HDMI_INFOFRAME_HEADER_SIZE + HDMI_ ## type ## _INFOFRAME_SIZE)
 
@@ -385,6 +394,21 @@ enum hdmi_3d_structure {
 	HDMI_3D_STRUCTURE_SIDE_BY_SIDE_HALF = 8,
 };
 
+/* Preferred 2D view for HF-VSIF 3D content */
+enum hdmi_3d_pref_2d_view {
+	HDMI_3D_PREF_2D_VIEW_NONE = 0,
+	HDMI_3D_PREF_2D_VIEW_RIGHT,
+	HDMI_3D_PREF_2D_VIEW_LEFT,
+	HDMI_3D_PREF_2D_VIEW_ANY,
+};
+
+/* View-dependent 2D rendering for HF-VSIF 3D content */
+enum hdmi_3d_view_depend {
+	HDMI_3D_VIEW_DEPEND_NONE = 0,
+	HDMI_3D_VIEW_DEPEND_RIGHT,
+	HDMI_3D_VIEW_DEPEND_LEFT,
+	HDMI_3D_VIEW_DEPEND_BOTH,
+};
 
 struct hdmi_vendor_infoframe {
 	enum hdmi_infoframe_type type;
@@ -396,6 +420,62 @@ struct hdmi_vendor_infoframe {
 	unsigned int s3d_ext_data;
 };
 
+/**
+ * struct hdmi_forum_vendor_infoframe - HDMI Forum Vendor Specific InfoFrame
+ *
+ * Represents an HF-VSIF as defined by the HDMI 2.1 specification. The HF-VSIF
+ * is used to signal HDMI 2.1 features (e.g. Auto Low-Latency Mode, colour
+ * content bit depth) and the extended 3D structures introduced in HDMI 2.0.
+ *
+ * @type: infoframe type, always %HDMI_INFOFRAME_TYPE_VENDOR
+ * @version: infoframe version, always 1
+ * @length: payload length in bytes, computed by
+ *	hdmi_forum_vendor_infoframe_check()
+ * @oui: vendor IEEE OUI, always %HDMI_FORUM_IEEE_OUI
+ * @hf_vsif_ver: HF-VSIF version (currently 1)
+ * @s3d_valid: %true if the 3D fields are valid
+ * @allm: %true to request Auto Low-Latency Mode on the sink
+ * @ccbpc: colour content bits per component, encoded as the number of
+ *	meaningful bits per component minus 7, or 0 if not indicated
+ * @s3d_metadata_present: %true if 3D metadata is appended
+ * @s3d_dispdata_present: %true if 3D disparity data is appended
+ * @s3d_addinfo_present: %true if 3D additional info is appended
+ * @s3d_f_struct: extended 3D transmission format
+ * @s3d_f_ext_data: 3D_Ext_Data field, only for side-by-side (half)
+ * @s3d_pref_2d_view: preferred 2D view when rendering 3D as 2D
+ * @s3d_view_depend: which views are view-dependent
+ * @s3d_dualview: %true for dual-view content
+ * @s3d_dispdata_length: length of disparity data in @s3d_data
+ * @s3d_dispdata_version: disparity data version
+ * @s3d_metadata_length: length of metadata in @s3d_data
+ * @s3d_metadata_type: 3D metadata type
+ * @s3d_data: storage for the disparity data, if present, immediately
+ *	followed by the 3D metadata content, if present
+ */
+struct hdmi_forum_vendor_infoframe {
+	enum hdmi_infoframe_type type;
+	unsigned char version;
+	unsigned char length;
+	unsigned int oui;
+	unsigned char hf_vsif_ver;
+	bool s3d_valid;
+	bool allm;
+	unsigned char ccbpc;
+	bool s3d_metadata_present;
+	bool s3d_dispdata_present;
+	bool s3d_addinfo_present;
+	enum hdmi_3d_structure s3d_f_struct;
+	unsigned int s3d_f_ext_data;
+	enum hdmi_3d_pref_2d_view s3d_pref_2d_view;
+	enum hdmi_3d_view_depend s3d_view_depend;
+	bool s3d_dualview;
+	unsigned char s3d_dispdata_length;
+	unsigned char s3d_dispdata_version;
+	unsigned char s3d_metadata_length;
+	unsigned char s3d_metadata_type;
+	unsigned char s3d_data[HDMI_FORUM_VENDOR_3D_DATA_SIZE];
+};
+
 /* HDR Metadata as per 861.G spec */
 struct hdr_static_metadata {
 	__u8 eotf;
@@ -430,6 +510,13 @@ ssize_t hdmi_vendor_infoframe_pack_only(const struct hdmi_vendor_infoframe *fram
 					void *buffer, size_t size);
 int hdmi_vendor_infoframe_check(struct hdmi_vendor_infoframe *frame);
 
+int hdmi_forum_vendor_infoframe_init(struct hdmi_forum_vendor_infoframe *frame);
+ssize_t hdmi_forum_vendor_infoframe_pack(struct hdmi_forum_vendor_infoframe *frame,
+					 void *buffer, size_t size);
+ssize_t hdmi_forum_vendor_infoframe_pack_only(const struct hdmi_forum_vendor_infoframe *frame,
+					      void *buffer, size_t size);
+int hdmi_forum_vendor_infoframe_check(struct hdmi_forum_vendor_infoframe *frame);
+
 union hdmi_vendor_any_infoframe {
 	struct {
 		enum hdmi_infoframe_type type;
@@ -438,6 +525,7 @@ union hdmi_vendor_any_infoframe {
 		unsigned int oui;
 	} any;
 	struct hdmi_vendor_infoframe hdmi;
+	struct hdmi_forum_vendor_infoframe hdmi_forum;
 };
 
 /**

-- 
2.56.0

