Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37C05606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 08:11:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KlsvYYZN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 97BB810E8AA;
	Sun,  6 Dec 2026 08:11:20 +0000 (UTC)
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com
 [209.85.210.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE15B10E77E
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 08:11:13 +0000 (UTC)
Received: by mail-pf1-f176.google.com with SMTP id
 d2e1a72fcca58-8e1602a5d15so61724b3a.2
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 00:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796544673; x=1797149473; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZhJSsPUnju4fdH1lDmwLFWeHxhD+2uURmCMZnidfn0g=;
 b=KlsvYYZNI+K4sus/sKHrGGNtQsy7KvEc5IWRii7csopbJJFThDd3MGShf0RoU7gG5B
 g5NlK0owd3TkMiCZY4yuaeoVH5BBKWolTqWluxTFMnfTcwcsbPE1qTR4NbozOxJMiPs5
 6Ncm/eC62kG747LL/6V/3wTuG/c5lhOg24eIpgjXiDgqFAUg97ToKYJwo25GKjAS60qO
 8h6qu5EhjRgRXZDTtf7ekYJypkzj2989iBn/cb5asBvTUBvyBZY/KBejo9wPRpwLNz62
 EqBnmWGApxWHG2Y9hMAMYGMdktPqzyBl64wTTmn0uLLqq4dqYHEgyBgyWJiO95mB48hh
 P7qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796544673; x=1797149473;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZhJSsPUnju4fdH1lDmwLFWeHxhD+2uURmCMZnidfn0g=;
 b=OFpgr/QdUUmQtA29bAmV2viIFvRPmUPXMScoXrLVTH1jojPwwKY2FwJCsHBt6BN359
 h/xN9Y1HXborRtXJK6897mrBSFNXmUj1843cUJkUliOxU/U4mgligNp5dla4HbwlDS4D
 xWHXhXbIHjrNtwaweNpiMrWjoxkAZctd+sLctmXEmuzVPvVcFVR9NAyRw71+EPdjWJ2a
 ua+MGE2qCLan9F9kIRwdoyWCoHPedyq8TWMQdI4kERE9NPSM5wHjgtBRrb1ywff8ELyh
 j4Dv74zt0Dkbez9uRqfeDcDxaJqaMsSq+PW3yQtOUBgLWGu3uHQDGjjcdZZnOLynorTX
 QmxA==
X-Gm-Message-State: AB4q+uGJ7weZ5qPRZ58lltRGVo0V3sq99QF8gSjGOosiSe6+qERkr59C
 Y8gf1p8lS3sRG60veoUbG7PFH4zKt8BZG+vwafg/1f5kvK98rbCmVsSG1myyuHTY1jc=
X-Gm-Gg: AZFdTZdT703mxkUmVhDqeKSL6+hE+wCetzWTMgqKYpAO2gVfKhpX1kBtqZxk05QRpLv
 VJibG3m9Bm2YE1MvRbs9kfAW2BOt0FvL6Ol0NObon/tebkuvXxbgOhyopJCrwUs5Po8lI1r9lKs
 v0xrcJx2YGyuLhHrclOOx625aKLRRvVkC7wR46P/15YyxUNReUNv0F2YPjruKnpHtRqsA4g8sG1
 NAJHwHZkSbVm5TDEPTYdSmY8/w8cODJScUv0UivqwuhPsHyZJQYRBefbzvWYdE0P4qOeMx+Y8qP
 4O1AvnLh9CVdRdoI8t4phvNk2qadxiZepiisTFMkd31An5x10Oor+QX3PczMglpA6LO2RDcS7Ec
 JPQo4QV3i3ofkXGtIf2EQJdskQ3fvIRXMeoAvgaIp3XL1rV0HDhj2aPZqnQhA0invNNdrYuh954
 jFU6+MWmGGZTVW1gu73bj30q41REvY8yhsqqnYB/FFZO4YplBN3r0HhDFV1qNBfRnX4MmiwryHh
 84Qeuk7LMHsNjNxdLxbQT3xCjs3jUWNMwhB4gLOXDaLole1ZAXeu1cJSeWjhZz9VMAiNllVoEmA
 fcjwYAo3bF+rFx6+WghPmnGjSRMlck9hJr23L6hqUHTWxuQKZt38TI988XbyCUfy7I5jp6Ihh8/
 NjurSiHxJE5t0kBMckzCw5zBrv7urI9xZHH5dzmkN
X-Received: by 2002:a17:90b:164f:b0:3b0:ac2c:1619 with SMTP id
 98e67ed59e1d1-3b5e067af39mr6504443a91.39.1796544673384; 
 Sun, 06 Dec 2026 00:11:13 -0800 (PST)
Received: from hostname.tail4fb79.ts.net
 ([2401:7400:c804:b668:a144:150d:733a:5ba2])
 by smtp.googlemail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d78d88sm17613202a91.13.2026.12.06.00.11.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 00:11:12 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, linux-kernel@vger.kernel.org
Subject: [PATCH v4 4/4] drm/ms91xx: Add Kconfig and Makefile integration
Date: Sun,  6 Dec 2026 16:10:14 +0800
Message-ID: <20261206081017.109737-5-hjf3108@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206081017.109737-1-hjf3108@gmail.com>
References: <20261206081017.109737-1-hjf3108@gmail.com>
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

