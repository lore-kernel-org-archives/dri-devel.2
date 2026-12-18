Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06203606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 18:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JOex4twB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4CE9F1139BE;
	Fri, 18 Dec 2026 18:32:37 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8D4231139BE
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 18:32:30 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 5C2661A1B3C;
 Fri, 18 Dec 2026 18:32:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2F4936044E;
 Fri, 18 Dec 2026 18:32:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5A32A103C1455; Fri, 18 Dec 2026 19:32:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797618747; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=awP4NU4KM9PepkfPXF3uuRaOj22pYaErWcsGQ28WKb4=;
 b=JOex4twBo/tnmGytxIFVh2TECHBhIglq2G7yX/l/dWX2qy6KZmiCGBx+u2SOoV6zc5iuSY
 rTM6LSmFXPmoZnoABtI6dOTAX7+ZtPVRDyPtHJeJeHQSQ1DGbmqHUZEmPuNnzzbnNk4I/5
 r4PDyxSrb0aijiB8VaZ4vemR9u84mlQXTzzTO8oFWGONw7nTo9u7ReNTT3wfsn2KsmYakI
 pfuPiRilaYa+AU3LM+dBGdIMonQnayQS02iOeD7VnLEH+Bbk62YCV9GHpuzGkVFRd4sMYF
 LlrFnXyRLi5uFrJVbUxzZqvDqNtouX6rw54JJ0IMLdva507X/bhPk5sbZMLxpw==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:28:23 +0100
Subject: [PATCH v8 34/42] drm/vkms: Introduce configfs for connector
 supported colorspace
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-vkms-all-config-v8-34-009c1c59b71a@bootlin.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3737;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=kbENDR1u/i9IlPOix0iZndAzMbKyq6Xv4MhMCegIaNw=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs62akRn/FVg9OSp/3WwGeMsHWChMh45W58o
 7N6AdFswUWJAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7OhsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOL/QQ//YKCLC0cv65uW9IOWKp2hyuizGHQ4JYI
 ODmJ0ibYfmywQqutqAxDvXu6evRxipUfXuLb0TfLSHCgR7CRm3ApI5EcT/Sp60ejHNtkRiDjO+v
 gsTYq9Cw7cHtF/By0Xo7kHMbzwYw1t8EXTlF/laO3MRkfANGCisHy8NEgppKxG8f2Qbe/lJ5GDb
 gc3IS5/I5EAOYp5tvAbCGskmL1uv5FGZpPR6yzGCjxQQNQwQbT5KaLzUGsIBgKL/lYorua/iTUi
 F+rCVeJWVh7CF/n81yHyKAg/yuQImufd31zHsoeyRZM68jIWP5KoaEOUL/i2ih840NlfjywfdRv
 bhVJ34RNplLhtae234uRn4GpCEOCFtcJnO3OGli9oEqOsv9httAk/zap18NgD8Awm9+tNlAXQj8
 Zn3udNreiQ1kMZ4bJAazAKG3Xm5NSae3nCbCjylyt7/VwPV5vIsh32jmLzFcR0gunuklI1uLtcS
 KE93KQGVdlCGRuTC5Q7ofK9lrwqF5VyGyu1i+MI6okV3nFoX4/Ggoh/XaiaA21T4m9fhp4K3cqr
 kyPaCUmkWrE/VhYmpe59bWhRNcwjjHJA8rwjWTrW3+iFMyq/yfQN4jZEt+MADLr9YYJc4l9wX+j
 275MreyE0ZsrI2ktD7Vd6oI64XxXRLVWK6Ww8Y7fhqHZdeI9JEaw=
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the attribute supported_colorspaces to configure the supported
colorspace of a connector. It will allows emulating some HDR features of
displays. This feature is only supported for HDMI, DP and eDP connectors.

Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
 Documentation/ABI/testing/configfs-vkms | 14 ++++++++++++++
 Documentation/gpu/vkms.rst              |  7 ++++++-
 drivers/gpu/drm/vkms/vkms_configfs.c    | 15 +++++++++++++++
 3 files changed, 35 insertions(+), 1 deletion(-)

diff --git a/Documentation/ABI/testing/configfs-vkms b/Documentation/ABI/testing/configfs-vkms
index 4974f3851090..672fe57effba 100644
--- a/Documentation/ABI/testing/configfs-vkms
+++ b/Documentation/ABI/testing/configfs-vkms
@@ -48,6 +48,20 @@ Description:
 	USB. Writing fails with -EBUSY if the device is enabled and the
 	connector is enabled.
 
+What:		/sys/kernel/config/vkms/<device>/connectors/<connector>/supported_colorspaces
+Date:		Nov 2025
+Contact:	dri-devel@lists.freedesktop.org
+Description:
+	Read-only supported colorspaces of the connector, derived
+	from the connector type: the full HDMI colorspace range
+	(DRM_MODE_HDMI_COLORSPACES) for HDMI-A and HDMI-B, the
+	full DisplayPort range (DRM_MODE_DP_COLORSPACES) for
+	DisplayPort and eDP, and 0 for all other types. Value is
+	a decimal number, where bit 0 = NO_DATA,
+	bit 1 = SMPTE_170M_YCC, etc. This attribute is read-only:
+	writing fails with -EACCES. See enum drm_colorspace for
+	the full list.
+
 What:		/sys/kernel/config/vkms/<device>/connectors/<connector>/possible_encoders
 Date:		Nov 2025
 Contact:	dri-devel@lists.freedesktop.org
diff --git a/Documentation/gpu/vkms.rst b/Documentation/gpu/vkms.rst
index f2622b3fd8af..11058b6e6250 100644
--- a/Documentation/gpu/vkms.rst
+++ b/Documentation/gpu/vkms.rst
@@ -137,11 +137,16 @@ Last but not least, create one or more connectors::
 
   sudo mkdir /config/vkms/my-vkms/connectors/connector0
 
-Connectors have 2 configurable attribute:
+Connectors have 3 configurable attribute:
 
 - status: Connection status: 1 connected, 2 disconnected, 3 unknown (same values
   as those exposed by the "status" property of a connector)
 - type: Type of connector. Same values as exposed by the "type" field in drm_connector.
+- supported_colorspaces: Supported colorspaces values for HDMI, DP and eDP connectors.
+  If supported_colorspaces is not 0, the HDR_OUTPUT_METADATA will also be created.
+  Value is a bitfield, 0x1 = NO_DATA, 0x2 = SMPTE_170M_YCC... see enum drm_colorspace
+  for full list.
+
 
 To finish the configuration, link the different pipeline items::
 
diff --git a/drivers/gpu/drm/vkms/vkms_configfs.c b/drivers/gpu/drm/vkms/vkms_configfs.c
index 26dbb9301b1f..5b1409665692 100644
--- a/drivers/gpu/drm/vkms/vkms_configfs.c
+++ b/drivers/gpu/drm/vkms/vkms_configfs.c
@@ -1153,12 +1153,27 @@ static ssize_t connector_type_store(struct config_item *item,
 	return count;
 }
 
+static ssize_t connector_supported_colorspaces_show(struct config_item *item, char *page)
+{
+	struct vkms_configfs_connector *connector;
+	int colorspaces;
+
+	connector = connector_item_to_vkms_configfs_connector(item);
+
+	scoped_guard(mutex, &connector->dev->config->lock)
+	colorspaces = vkms_config_connector_get_supported_colorspaces(connector->config);
+
+	return sprintf(page, "%u\n", colorspaces);
+}
+
 CONFIGFS_ATTR(connector_, status);
 CONFIGFS_ATTR(connector_, type);
+CONFIGFS_ATTR_RO(connector_, supported_colorspaces);
 
 static struct configfs_attribute *connector_item_attrs[] = {
 	&connector_attr_status,
 	&connector_attr_type,
+	&connector_attr_supported_colorspaces,
 	NULL,
 };
 

-- 
2.56.0

