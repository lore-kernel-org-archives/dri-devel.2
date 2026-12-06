Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3945F606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 08:03:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=roX+YAup
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 45F2710E8D1;
	Sun,  6 Dec 2026 08:03:29 +0000 (UTC)
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com
 [209.85.214.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 02B6A10E201
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 08:03:22 +0000 (UTC)
Received: by mail-pl1-f178.google.com with SMTP id
 d9443c01a7336-2f11330e550so13991065ad.0
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 00:03:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796544201; x=1797149001; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZhJSsPUnju4fdH1lDmwLFWeHxhD+2uURmCMZnidfn0g=;
 b=roX+YAupjLQD2nnE428vWuKt1S5xJT45M2rT0ST/MeHUIX92fGUIQVbysYUj4fIRQw
 WDXabAbl/r03Cg17In+zbzCf5rbUPRaO6m4IAIGeRVvE4aEPuDgitzPRT+OxFGkkZ99o
 AtyjoiMMtknlUx0TGyv1sa1ilLRT4bhRuc5h5AfMDjULvYCrXclo9wmRmhzmt7I3szZu
 PVA8hGM339W49b7YK5K6H5iVtSHI25WcccO6x0wyZsqCqr5Gk5WZo1Aee/ndDP8E7SUB
 lK8ANsPDGcybd0gdNCyBbza6SY0HtffW2orztlXkwxcdZKUK5ec/15hkn+LE7fS1vmoI
 OCHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796544201; x=1797149001;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZhJSsPUnju4fdH1lDmwLFWeHxhD+2uURmCMZnidfn0g=;
 b=XUBimGeFEgPJ060ynC3jpnXo0M7VnxqGcXpcDxZhRXaLUC4C66/dYBivg2zkEPqem1
 G1bTVlNsAXLbhSUb4MpVfsBT+Ao5NDLs+w2tJBBqYkSigAIk67l3W+1Odi7Btga9jT7B
 WGMBJi5qR/d+00rkP7KCTQSBbxQdg2V1w5l/bLexeC1ZzJKr4EtRyxSOzv/AnxEeq641
 3aYV/0obrRq63bF8DzwQdMC5W2T+mXD+TNtyDqSYh2oHYtEG17F4fSyYxzz+kwJg+IXC
 x13F56Kmc8qV02InjQkYeqvxJ+cDCJ+V9S6u7Teh6lOQaTpDjMLY3lEPmr0NNCYfBSVR
 vPsg==
X-Gm-Message-State: AB4q+uFwukwClZvUup7QekPs2UGRq+Jn5Lxip7hHxCDH4yWjKgOi3uoV
 EOH2CgtWoJJXagc3zt4D141XgC8TqgTEQzNB3aFjcOjB+b2mITbOgRq4ILROyqNligQ=
X-Gm-Gg: AZFdTZc3/PuaxbV14uXoiWgmMjPT9qB2Mzf42610E8ZvFNWSAMBtKzaIZ/XhVK406xS
 vxKngDgov9sxmADLEyY55EgA4Vz1O2yQv8U9+MLYFK+sX3tSFQl8MKkRPMETVN18Wmjaxi27SnP
 DXqkus0JJNjbDGWrd+hsjHxW/d2qGfmeg5igZmOuFjg7n+bzkBIaqKle8Nl/Y2J1A3vLtVI00Nx
 SWnSwfkpnHrLSovxHC+2vtkcdwKUh7Ii3spM7tSSM1HeCJsCNdg5LY5a2FJyJtEruJGXdaR/IVU
 Ydn0SmCEldotjvLs+5Jduc948DuA+MlG2WVnVniiV0cOq7nLl8Fx6nvQQ2FkN87qIFKuIPb475K
 Y2KVCLhvF6TU6IfgwfKYvn/dO1RyxFAwDnCTyBJM4cB80LALJiSk7Q4IjXNNC0ikTu9zIFS86r7
 NLaFo11rQiYQdKwVD/2aV2Ox6JvT+co+tBGQ6w8BaEsjA75YDECyuNGcQ9b7yW2zNsj6MXY4WNO
 Qn9poRV8l/lqGGPguRgG8en2cQuIWqrDN2PAMP3RDT4WzP6qFc/jm1sNRWfSPH5/Qg2/MkQIyw8
 hsLzBdjwbOvfmdyOlwDzQeWo7Nux6yZRY0fhOKOZU1xirLawIdah6cyU094pyFSlXwnFZ7/MXOk
 wXy2vwj99KZcm+7+1WxCTY7G79vZi027ZQ5PVHzSW
X-Received: by 2002:a17:90a:d607:b0:3b4:1220:36fa with SMTP id
 98e67ed59e1d1-3b5e0567aa6mr6882337a91.5.1796544201448; 
 Sun, 06 Dec 2026 00:03:21 -0800 (PST)
Received: from hostname.tail4fb79.ts.net
 ([2401:7400:c804:b668:a144:150d:733a:5ba2])
 by smtp.googlemail.com with ESMTPSA id
 d2e1a72fcca58-8e0c77eab9esm723684b3a.11.2026.12.06.00.03.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 00:03:20 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, linux-kernel@vger.kernel.org
Subject: [PATCH v3 4/4] drm/ms91xx: Add Kconfig and Makefile integration
Date: Sun,  6 Dec 2026 16:02:26 +0800
Message-ID: <20261206080229.102629-5-hjf3108@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206080229.102629-1-hjf3108@gmail.com>
References: <20261206080229.102629-1-hjf3108@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Expose the MS91xx USB display driver in the DRM build and register its maintainer.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 MAINTAINERS                     |  7 +++++++
 drivers/gpu/drm/Kconfig         |  1 +
 drivers/gpu/drm/Makefile        |  1 +
 drivers/gpu/drm/ms91xx/Kconfig  | 13 +++++++++++++
 drivers/gpu/drm/ms91xx/Makefile |  9 +++++++++
 5 files changed, 31 insertions(+)
 create mode 100644 drivers/gpu/drm/ms91xx/Kconfig
 create mode 100644 drivers/gpu/drm/ms91xx/Makefile

diff --git a/MAINTAINERS b/MAINTAINERS
index a3fa154e2718..8ee5e7dd4f2c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -16076,6 +16076,13 @@ F:	drivers/net/wireless/virtual/mac80211_hwsim*.[ch]
 F:	include/net/mac80211.h
 F:	net/mac80211/
 
+MACROSILICON MS91XX DRM DRIVER
+M:	Ho Jie Feng <hjf3108@gmail.com>
+L:	dri-devel@lists.freedesktop.org
+S:	Maintained
+T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
+F:	drivers/gpu/drm/ms91xx/
+
 MAILBOX API
 M:	Jassi Brar <jassisinghbrar@gmail.com>
 L:	linux-kernel@vger.kernel.org
diff --git a/drivers/gpu/drm/Kconfig b/drivers/gpu/drm/Kconfig
index 61111d50b1c6..93d73c7b90ce 100644
--- a/drivers/gpu/drm/Kconfig
+++ b/drivers/gpu/drm/Kconfig
@@ -330,6 +330,7 @@ source "drivers/gpu/drm/mcde/Kconfig"
 source "drivers/gpu/drm/mediatek/Kconfig"
 source "drivers/gpu/drm/meson/Kconfig"
 source "drivers/gpu/drm/mgag200/Kconfig"
+source "drivers/gpu/drm/ms91xx/Kconfig"
 source "drivers/gpu/drm/msm/Kconfig"
 source "drivers/gpu/drm/mxsfb/Kconfig"
 source "drivers/gpu/drm/nouveau/Kconfig"
diff --git a/drivers/gpu/drm/Makefile b/drivers/gpu/drm/Makefile
index 2c6bc093a923..cf83e3104d06 100644
--- a/drivers/gpu/drm/Makefile
+++ b/drivers/gpu/drm/Makefile
@@ -180,6 +180,7 @@ obj-$(CONFIG_DRM_I915)	+= i915/
 obj-$(CONFIG_DRM_XE)	+= xe/
 obj-$(CONFIG_DRM_KMB_DISPLAY)  += kmb/
 obj-$(CONFIG_DRM_MGAG200) += mgag200/
+obj-$(CONFIG_DRM_MS91XX) += ms91xx/
 obj-$(CONFIG_DRM_V3D)  += v3d/
 obj-$(CONFIG_DRM_VC4)  += vc4/
 obj-$(CONFIG_DRM_VMWGFX)+= vmwgfx/
diff --git a/drivers/gpu/drm/ms91xx/Kconfig b/drivers/gpu/drm/ms91xx/Kconfig
new file mode 100644
index 000000000000..526aaa2ee550
--- /dev/null
+++ b/drivers/gpu/drm/ms91xx/Kconfig
@@ -0,0 +1,13 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+config DRM_MS91XX
+	tristate "MacroSilicon MS912x/MS913x USB display adapters"
+	depends on DRM && USB && MMU
+	select DRM_CLIENT_SELECTION
+	select DRM_GEM_SHMEM_HELPER
+	select DRM_KMS_HELPER
+	help
+	  This is a KMS driver for MacroSilicon MS912x/MS913x USB display
+	  adapters with VGA or HDMI outputs.
+
+	  If M is selected the module will be called ms91xx.
diff --git a/drivers/gpu/drm/ms91xx/Makefile b/drivers/gpu/drm/ms91xx/Makefile
new file mode 100644
index 000000000000..98dac2602c13
--- /dev/null
+++ b/drivers/gpu/drm/ms91xx/Makefile
@@ -0,0 +1,9 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+ms91xx-y := \
+	ms91xx_registers.o \
+	ms91xx_connector.o \
+	ms91xx_transfer.o \
+	ms91xx_drv.o
+
+obj-$(CONFIG_DRM_MS91XX) := ms91xx.o
-- 
2.55.0

