Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2FD7606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:42:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AX+A2m9U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 398EE112C94;
	Fri, 18 Dec 2026 08:42:32 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D27C310E3DA
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 08:42:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5507860E1A;
 Fri, 18 Dec 2026 08:42:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B9A71F000DC;
 Fri, 18 Dec 2026 08:42:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797583341;
 bh=AgryjH5MtWKo5aY+drllXj4776pUFB/gHjP6LR5QIT8=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=AX+A2m9UpODASk86L3kw//M5HF/UZJZlYeqRHAekt0GMv2yIziN/muBVp0kwVpA2g
 WoaC2WvBw6GFH9133Ze5cnbcc4ksQL6PYaA99kTY2dKMGDzd1s3YdJj7CG232uQbrc
 mGBOmJ5Lk4+g79PFJARE4ZcVpzFdrsxK4tLtKb8zuKjrzDLbsJaV4Ob2Otj3MoGRpn
 3YDbPA+UxTOEhh3/hnkoyJ1Cmyo/Waj5SKKH1e2XDD/IdzjFbyaDmsKrVS8R9f1WZb
 Ai8ug7oGBxxZAPjtxMNBNMOQ5eoIMxRK0LZXrIcZUD5jC93EQNrlhOb3KRL/I9z4Mx
 Kf9m/awjhFENw==
From: Maxime Ripard <mripard@kernel.org>
Date: Fri, 18 Dec 2026 09:41:45 +0100
Subject: [PATCH v12 02/29] drm/atomic_sro: Create kernel parameter to force
 or disable readout
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-drm-state-readout-v12-2-fa96143f4e5b@kernel.org>
References: <20261218-drm-state-readout-v12-0-fa96143f4e5b@kernel.org>
In-Reply-To: <20261218-drm-state-readout-v12-0-fa96143f4e5b@kernel.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Jyri Sarha <jyri.sarha@iki.fi>, 
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Cc: Devarsh Thakkar <devarsht@ti.com>, dri-devel@lists.freedesktop.org, 
 Maxime Ripard <mripard@kernel.org>, Simona Vetter <simona.vetter@ffwll.ch>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5281; i=mripard@kernel.org;
 h=from:subject:message-id; bh=fMWfJ43wgwd4ujLCgUsMiFfIZC9YxcdSsEvYj/31Olk=;
 b=owGbwMvMwCmsHn9OcpHtvjLG02pJDNkqH69XM+9Yadq587WDy/+LlTHRWdq9P6Lsv+nnRm57f
 bBiwWaOjqksDMKcDLJiiixPZMJOL29fXOVgv/IHzBxWJpAhDFycAjCRxbmM9RGm05UFNP+KHt52
 r8F4QaOwsLSY06OOLy0GosW2kukTnkdM+VEuE9pX5inQ9EC3+kgtY535NYkbT3g2d/6onGP7c7l
 /y/Flqh+STneJiDXHTTWb95ztr0hC5CWLjYorFI2a4toXqgAA
X-Developer-Key: i=mripard@kernel.org; a=openpgp;
 fpr=BE5675C37E818C8B5764241C254BCFC56BF6CE8D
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The hardware state readout is useful, but might need to be disabled
in case of bugs, or its checks relaxed during development when not
all hooks are implemented yet.

Add a module parameter to control the readout behavior: it can be
disabled entirely, the check for missing compare hooks can be
skipped, or the checks for both missing readout and compare hooks can
be skipped. Values outside of that range are rejected.

Suggested-by: Simona Vetter <simona@ffwll.ch>
Reviewed-by: Simona Vetter <simona.vetter@ffwll.ch>
Reviewed-by: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Reviewed-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Signed-off-by: Maxime Ripard <mripard@kernel.org>
---
 Documentation/admin-guide/kernel-parameters.txt | 12 +++++++
 drivers/gpu/drm/drm_atomic_state_readout.c      | 43 +++++++++++++++++++++++++
 include/drm/drm_atomic_state_readout.h          | 13 ++++++++
 3 files changed, 68 insertions(+)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 0b3c140babd9..a8b27add740c 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -1363,10 +1363,22 @@ Kernel parameters
 			matches with all driver names. If * is specified, the
 			rest of the listed driver names are those that will NOT
 			match the *.
 			Format: <driver_name1>,<driver_name2>...
 
+	drm.atomic_readout=	[DRM]
+			Control the KMS atomic hardware state readout
+			(SRO), used to initialize the atomic state from
+			the state the firmware left the hardware in at
+			boot instead of programming a new one.
+			0: disable the state readout entirely,
+			1: enable it (default),
+			2: ignore the objects missing a comparison
+			   implementation,
+			3: ignore the objects missing a readout or
+			   comparison implementation.
+
 	drm.edid_firmware=[<connector>:]<file>[,[<connector>:]<file>]
 			Broken monitors, graphic adapters, KVMs and EDIDless
 			panels may send no or incorrect EDID data sets.
 			This parameter allows to specify an EDID data sets
 			in the /lib/firmware directory that are used instead.
diff --git a/drivers/gpu/drm/drm_atomic_state_readout.c b/drivers/gpu/drm/drm_atomic_state_readout.c
index 549bae1ce9a3..8ad04aaa9900 100644
--- a/drivers/gpu/drm/drm_atomic_state_readout.c
+++ b/drivers/gpu/drm/drm_atomic_state_readout.c
@@ -12,10 +12,53 @@
 #include <linux/sched/mm.h>
 
 #include "drm_internal.h"
 #include "drm_crtc_internal.h"
 
+unsigned int drm_atomic_sro_status = DRM_ATOMIC_SRO_ENABLED;
+EXPORT_SYMBOL(drm_atomic_sro_status);
+
+static int drm_atomic_sro_status_set(const char *val,
+				     const struct kernel_param *kp)
+{
+	return param_set_uint_minmax(val, kp, DRM_ATOMIC_SRO_DISABLED,
+				     DRM_ATOMIC_SRO_SKIP_MISSING_READOUT);
+}
+
+static const struct kernel_param_ops drm_atomic_sro_status_ops = {
+	.set = drm_atomic_sro_status_set,
+	.get = param_get_uint,
+};
+
+module_param_cb_unsafe(atomic_readout, &drm_atomic_sro_status_ops,
+		       &drm_atomic_sro_status, 0400);
+MODULE_PARM_DESC(atomic_readout,
+		 "Enable Hardware State Readout (0 = disabled, 1 = enabled, 2 = ignore missing compares, 3 = ignore missing readouts and compares, default = 1)");
+
+/**
+ * drm_atomic_sro_device_can_readout - check if a device supports hardware state readout
+ * @dev: DRM device to check
+ *
+ * Verifies that the device is an atomic driver, that readout is
+ * enabled, and that all KMS objects implement the relevant hooks.
+ *
+ * RETURNS:
+ * True if the device supports full hardware state readout, false
+ * otherwise.
+ */
+bool drm_atomic_sro_device_can_readout(struct drm_device *dev)
+{
+	if (!drm_drv_uses_atomic_modeset(dev))
+		return false;
+
+	if (drm_atomic_sro_status == DRM_ATOMIC_SRO_DISABLED)
+		return false;
+
+	return true;
+}
+EXPORT_SYMBOL(drm_atomic_sro_device_can_readout);
+
 static unsigned int max_connector_index(struct drm_device *dev)
 {
 	struct drm_connector_list_iter conn_iter;
 	struct drm_connector *connector;
 	unsigned int max = 0;
diff --git a/include/drm/drm_atomic_state_readout.h b/include/drm/drm_atomic_state_readout.h
index 4b1a92291cc1..bbed8e8dccf0 100644
--- a/include/drm/drm_atomic_state_readout.h
+++ b/include/drm/drm_atomic_state_readout.h
@@ -1,10 +1,12 @@
 /* SPDX-License-Identifier: GPL-2.0-or-later */
 
 #ifndef DRM_ATOMIC_SRO_H_
 #define DRM_ATOMIC_SRO_H_
 
+#include <linux/types.h>
+
 struct drm_connector;
 struct drm_connector_state;
 struct drm_crtc;
 struct drm_crtc_state;
 struct drm_device;
@@ -12,10 +14,21 @@ struct drm_plane;
 struct drm_plane_state;
 struct drm_printer;
 struct drm_private_obj;
 struct drm_private_state;
 
+enum drm_atomic_sro_status_values {
+	DRM_ATOMIC_SRO_DISABLED = 0,
+	DRM_ATOMIC_SRO_ENABLED,
+	DRM_ATOMIC_SRO_SKIP_MISSING_COMPARE,
+	DRM_ATOMIC_SRO_SKIP_MISSING_READOUT,
+};
+
+extern unsigned int drm_atomic_sro_status;
+
+bool drm_atomic_sro_device_can_readout(struct drm_device *dev);
+
 /**
  * struct __drm_atomic_sro_plane - plane entry of a &struct drm_atomic_sro_state
  */
 struct __drm_atomic_sro_plane {
 	/**

-- 
2.56.1

