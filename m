Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA17E606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:46:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d4gOmL1H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5984510E1AC;
	Tue, 15 Dec 2026 22:46:45 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 18E1B10E1AC
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 22:46:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D500E60E0C;
 Tue, 15 Dec 2026 22:46:37 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797374797;
 b=JCWxyFtopiHZuUJEZJ6vdEtpi4h9nR8j6HJx39NXcFQogcX6vN05JTOH21CPohrOO/en
 JIuYbFIEn9qHsrVbcpmqm+4ovsIHsLSQUL4Cihs4LJTzHSFf24azWTBYztOj88Qsh6SSZ
 qoWlet2o9QR8bvsGr2Ef+cofmkWiqpNPxhHXGn2qOCt+i/IIqIRMyEkrpk3ZHRbPdCbd/
 71gBUKgMY0RYJyd0YTRQuaBcjJkrSeh2+6WQVDEFe7ZHiC40d6E+/ohXM/P4X2ZDk/Thq
 0+NvwXY2uZfk2NCNim2agvfbJ8CmvAEpc77SCCOL+iETd+M4bDSh2GAvXTHBy8PSrzQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797374797;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=QK1CltMfR1n3dQg72W+MEKOQq8l2lQQ5J1s0iYTk+eM=;
 b=ESTewGi0yNlIa9FUUYWcuGXUfeUh7uW3GqUCV1hRSuQhYKRXC6q3Rzl0lP6AkGcZ7bpM
 ZYI2GPk1N8eY3tk1HXkaQCdhphDHZ78ZzY5ZUM0c7GkBnYH0LDvjbLTF5bUIbk8g5dXdi
 oWXf7acYs8tP3i3ilL9zhhJNRyFKVd/3gUN3Rn/wRNefzGQyclYx84mljNqsyZxy7ZkHl
 XHMJRYEnseEKkujbmLwJkqYnOSCByVeA6WW81Sms/ShQYQzB4Yk4KpeWMZha21usTdFKw
 T69YajQrP041WMa8LrCVh6SklJBBVJ77S7eKC5Fb3YiWLWyV9a8c0oFF9qjgMLY+hFw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id CBB851F01568;
 Tue, 15 Dec 2026 22:46:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797374797;
 bh=QK1CltMfR1n3dQg72W+MEKOQq8l2lQQ5J1s0iYTk+eM=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=d4gOmL1HH+PwOEMC5agLLV38OkpRWeN4GZNT7xDo4h66zDIxgBtJdsiBIK98936jo
 H5Teph/7PQGwbF0YPKd+4juaaVKcg1zFABRWU3P6G9TS6pelTVCt3GL75YdyA7/JSK
 He4P0Go+irjduK9Lpr37PBgt8gX6FyPzwFSD+nzI6p47sSlrmPq4qLDkEwIEFmTz6M
 nWa8vVoT50dSutSU9RvtuigrHZzhUeOp8nCWkHCoRZbHcpwyDwYgwYPw2Hnk8J3ATY
 T7zFZOWFwTdAkZ+w+oHb1olvabjJU8kNHyaSuI+SFUjVeWv7x1tFXkznVkqZwBhdn4
 f2bKPG39GJM+g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 2BE28543A7;
 Tue, 15 Dec 2026 22:46:36 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 15:46:22 -0700
Subject: [PATCH] include/drm/drm_print.h: Consolidate printk prefixes at
 runtime to save rodata
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-drm-err-shrink-v1-1-5a985ef13379@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqEMAwF0KuEvzZgq47Sq4gLaaOGwSopiCDef
 WDeAd6DIqZSEOiByaVFj4xAriLEbc6rsCYEgq/9x3nXcbKdxYzLZpq/HGM9pL6b26aJqAinyaL
 3Pxyn9/0BYD7BzWAAAAA=
X-Change-ID: 20261215-drm-err-shrink-cc08d75a433c
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Jim Cromie <jim.cromie@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797374795; l=9847;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=giwl3nN4h5CDXnVA+a4J7OSltBoOCPIw0Oc+SjC47JE=;
 b=H+eXbCAnHnHI1PPWg89cmjMwpjs3jl59PaIHbqXRnD3mpzKKSqUvQBeg7+GwyN5leDL0HjVge
 yrkOgqFl5wvAc7Y2oYCzVMrOOAd9usV+sX3Y2G+dq/KXrYdHB+MvK5c
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: jim.cromie@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jim Cromie <jim.cromie@gmail.com>

Measured before/after on x86_64 (v7.4-rc7, b0-dd config:
CONFIG_DRM=y, CONFIG_DRM_I915=y, CONFIG_DRM_BOCHS=y,
CONFIG_DRM_VIRTIO_GPU=y, CONFIG_DYNAMIC_DEBUG=y,
CONFIG_CC_OPTIMIZE_FOR_PERFORMANCE=y, CONFIG_DRM_AMDGPU=n,
CONFIG_DRM_ACCEL=n):

  vmlinux `size`:
    text: 28486961 -> 28484136 (-2825)
    data:  8749366 ->  8667494 (-81872)
    dec:  38458635 -> 38373938 (-84697, -82.7 KB)
  vmlinux ELF .rodata: 7202894 -> 7121006 (-81888, -80.0 KB)
  drivers/gpu/drm/built-in.a (433 objs):
    .rodata: 771011 -> 746618 (-24393, -23.8 KB)
    .text:  2992038 -> 2993516 (+1478)
  drivers/gpu/drm/i915/built-in.a (323 objs):
    .rodata: 611184 -> 592366 (-18818, -18.4 KB)
    .text:  2379174 -> 2380368 (+1194)

In non-debug DRM logging (drm_info, drm_notice, drm_warn, drm_err,
their _once and _ratelimited variants, and DRM_DEV_ERROR), the
preprocessor prepends "[drm] " and "*ERROR* " to the format string at
every callsite. Because concatenation happens at compile time, those
prefix strings are replicated across object files. Across
drivers/gpu/drm/, there are 2,432 non-debug callsites, with 656 (27.0%)
in drivers/gpu/drm/i915/.

Eliminate compile-time prefix concatenation by passing raw format
strings to a new __drm_dev_printk() helper that omits the caller origin
and calls __drm_dev_vprintk(). Prepend "*ERROR* " once at runtime inside
__drm_dev_vprintk() when the level parameter is KERN_ERR. Add
__drm_printk_once() and __drm_printk_ratelimited() wrappers, update
drm_warn_ratelimited() to use the ratelimited wrapper, and adapt
DRM_DEV_INFO() and DRM_DEV_ERROR() (dropping its now-redundant error
prefix) as well as __drm_err() to avoid duplicate prefixes.

This preserves existing "[drm] " and "[drm] *ERROR* " dmesg formatting
without adding caller symbol suffixes.

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
Build-tested on x86_64 (b0-dd config, CONFIG_DRM=y, CONFIG_DRM_I915=y,
CONFIG_DRM_ACCEL=n). Note that moving DRM_DEV_INFO() and DRM_DEV_ERROR()
to __drm_dev_printk() also drops the caller origin suffix from those
deprecated macros.
---
 drivers/gpu/drm/drm_print.c | 36 ++++++++++++++++++------
 include/drm/drm_print.h     | 67 +++++++++++++++++++++++++++++----------------
 2 files changed, 71 insertions(+), 32 deletions(-)

diff --git a/drivers/gpu/drm/drm_print.c b/drivers/gpu/drm/drm_print.c
index 86cef1a37678..82d199ffadbc 100644
--- a/drivers/gpu/drm/drm_print.c
+++ b/drivers/gpu/drm/drm_print.c
@@ -187,24 +187,26 @@ static void __drm_dev_vprintk(const struct device *dev, const char *level,
 			      struct va_format *vaf)
 {
 	const char *prefix_pad = prefix ? " " : "";
+	const char *err_prefix = (level && level[0] == KERN_SOH_ASCII &&
+				  level[1] == '3') ? "*ERROR* " : "";
 
 	if (!prefix)
 		prefix = "";
 
 	if (dev) {
 		if (origin)
-			dev_printk(level, dev, "[" DRM_NAME ":%ps]%s%s %pV",
-				   origin, prefix_pad, prefix, vaf);
+			dev_printk(level, dev, "[" DRM_NAME ":%ps]%s%s %s%pV",
+				   origin, prefix_pad, prefix, err_prefix, vaf);
 		else
-			dev_printk(level, dev, "[" DRM_NAME "]%s%s %pV",
-				   prefix_pad, prefix, vaf);
+			dev_printk(level, dev, "[" DRM_NAME "]%s%s %s%pV",
+				   prefix_pad, prefix, err_prefix, vaf);
 	} else {
 		if (origin)
-			printk("%s" "[" DRM_NAME ":%ps]%s%s %pV",
-			       level, origin, prefix_pad, prefix, vaf);
+			printk("%s" "[" DRM_NAME ":%ps]%s%s %s%pV",
+			       level, origin, prefix_pad, prefix, err_prefix, vaf);
 		else
-			printk("%s" "[" DRM_NAME "]%s%s %pV",
-			       level, prefix_pad, prefix, vaf);
+			printk("%s" "[" DRM_NAME "]%s%s %s%pV",
+			       level, prefix_pad, prefix, err_prefix, vaf);
 	}
 }
 
@@ -331,6 +333,22 @@ void drm_dev_printk(const struct device *dev, const char *level,
 }
 EXPORT_SYMBOL(drm_dev_printk);
 
+void __drm_dev_printk(const struct device *dev, const char *level,
+		      const char *format, ...)
+{
+	struct va_format vaf;
+	va_list args;
+
+	va_start(args, format);
+	vaf.fmt = format;
+	vaf.va = &args;
+
+	__drm_dev_vprintk(dev, level, NULL, NULL, &vaf);
+
+	va_end(args);
+}
+EXPORT_SYMBOL(__drm_dev_printk);
+
 void __drm_dev_dbg(struct _ddebug *desc, const struct device *dev,
 		   enum drm_debug_category category, const char *format, ...)
 {
@@ -360,7 +378,7 @@ void __drm_err(const char *format, ...)
 	vaf.fmt = format;
 	vaf.va = &args;
 
-	__drm_dev_vprintk(NULL, KERN_ERR, __builtin_return_address(0), "*ERROR*", &vaf);
+	__drm_dev_vprintk(NULL, KERN_ERR, __builtin_return_address(0), NULL, &vaf);
 
 	va_end(args);
 }
diff --git a/include/drm/drm_print.h b/include/drm/drm_print.h
index 0805903c093b..f6a51bf9d0d8 100644
--- a/include/drm/drm_print.h
+++ b/include/drm/drm_print.h
@@ -507,6 +507,9 @@ static inline struct drm_printer drm_line_printer(struct drm_printer *p,
 __printf(3, 4)
 void drm_dev_printk(const struct device *dev, const char *level,
 		    const char *format, ...);
+__printf(3, 4)
+void __drm_dev_printk(const struct device *dev, const char *level,
+		      const char *format, ...);
 struct _ddebug;
 __printf(4, 5)
 void __drm_dev_dbg(struct _ddebug *desc, const struct device *dev,
@@ -521,7 +524,7 @@ void __drm_dev_dbg(struct _ddebug *desc, const struct device *dev,
  * @fmt: printf() like format string.
  */
 #define DRM_DEV_ERROR(dev, fmt, ...)					\
-	drm_dev_printk(dev, KERN_ERR, "*ERROR* " fmt, ##__VA_ARGS__)
+	__drm_dev_printk(dev, KERN_ERR, fmt, ##__VA_ARGS__)
 
 /**
  * DRM_DEV_ERROR_RATELIMITED() - Rate limited error output.
@@ -546,7 +549,7 @@ void __drm_dev_dbg(struct _ddebug *desc, const struct device *dev,
 
 /* NOTE: this is deprecated in favor of drm_info() or dev_info(). */
 #define DRM_DEV_INFO(dev, fmt, ...)				\
-	drm_dev_printk(dev, KERN_INFO, fmt, ##__VA_ARGS__)
+	__drm_dev_printk(dev, KERN_INFO, fmt, ##__VA_ARGS__)
 
 /* NOTE: this is deprecated in favor of drm_info_once() or dev_info_once(). */
 #define DRM_DEV_INFO_ONCE(dev, fmt, ...)				\
@@ -611,41 +614,59 @@ static inline struct device *__drm_to_dev(const struct drm_device *drm)
 }
 
 /* Helper for struct drm_device based logging. */
-#define __drm_printk(drm, level, type, fmt, ...)			\
-	dev_##level##type(__drm_to_dev(drm), "[drm] " fmt, ##__VA_ARGS__)
+#define __drm_printk(drm, level, fmt, ...)                        \
+	__drm_dev_printk(__drm_to_dev(drm), KERN_##level, fmt, ##__VA_ARGS__)
+
+#define drm_info(drm, fmt, ...)                                 \
+	__drm_printk((drm), INFO, fmt, ##__VA_ARGS__)
 
+#define drm_notice(drm, fmt, ...)                               \
+	__drm_printk((drm), NOTICE, fmt, ##__VA_ARGS__)
 
-#define drm_info(drm, fmt, ...)					\
-	__drm_printk((drm), info,, fmt, ##__VA_ARGS__)
+#define drm_warn(drm, fmt, ...)                                 \
+	__drm_printk((drm), WARNING, fmt, ##__VA_ARGS__)
 
-#define drm_notice(drm, fmt, ...)				\
-	__drm_printk((drm), notice,, fmt, ##__VA_ARGS__)
+#define drm_err(drm, fmt, ...)                                  \
+	__drm_printk((drm), ERR, fmt, ##__VA_ARGS__)
 
-#define drm_warn(drm, fmt, ...)					\
-	__drm_printk((drm), warn,, fmt, ##__VA_ARGS__)
 
-#define drm_err(drm, fmt, ...)					\
-	__drm_printk((drm), err,, "*ERROR* " fmt, ##__VA_ARGS__)
+#define __drm_printk_once(drm, level, fmt, ...)                 \
+({                                                              \
+	static bool __print_once __read_mostly;                 \
+	if (!__print_once) {                                    \
+		__print_once = true;                            \
+		__drm_printk(drm, level, fmt, ##__VA_ARGS__);   \
+	}                                                       \
+})
 
+#define drm_info_once(drm, fmt, ...)                            \
+	__drm_printk_once((drm), INFO, fmt, ##__VA_ARGS__)
 
-#define drm_info_once(drm, fmt, ...)				\
-	__drm_printk((drm), info, _once, fmt, ##__VA_ARGS__)
+#define drm_notice_once(drm, fmt, ...)                          \
+	__drm_printk_once((drm), NOTICE, fmt, ##__VA_ARGS__)
 
-#define drm_notice_once(drm, fmt, ...)				\
-	__drm_printk((drm), notice, _once, fmt, ##__VA_ARGS__)
+#define drm_warn_once(drm, fmt, ...)                            \
+	__drm_printk_once((drm), WARNING, fmt, ##__VA_ARGS__)
 
-#define drm_warn_once(drm, fmt, ...)				\
-	__drm_printk((drm), warn, _once, fmt, ##__VA_ARGS__)
+#define drm_err_once(drm, fmt, ...)                             \
+	__drm_printk_once((drm), ERR, fmt, ##__VA_ARGS__)
 
-#define drm_err_once(drm, fmt, ...)				\
-	__drm_printk((drm), err, _once, "*ERROR* " fmt, ##__VA_ARGS__)
 
+#define __drm_printk_ratelimited(drm, level, fmt, ...)                  \
+({                                                                      \
+	static DEFINE_RATELIMIT_STATE(_rs,                              \
+				      DEFAULT_RATELIMIT_INTERVAL,       \
+				      DEFAULT_RATELIMIT_BURST);         \
+				                                        \
+	if (__ratelimit(&_rs))                                          \
+		__drm_printk(drm, level, fmt, ##__VA_ARGS__);           \
+})
 
-#define drm_err_ratelimited(drm, fmt, ...)				\
-	__drm_printk((drm), err, _ratelimited, "*ERROR* " fmt, ##__VA_ARGS__)
+#define drm_err_ratelimited(drm, fmt, ...)                              \
+	__drm_printk_ratelimited((drm), ERR, fmt, ##__VA_ARGS__)
 
 #define drm_warn_ratelimited(drm, fmt, ...)				\
-	__drm_printk((drm), warn, _ratelimited, fmt, ##__VA_ARGS__)
+	__drm_printk_ratelimited((drm), WARNING, fmt, ##__VA_ARGS__)
 
 
 #define drm_dbg_core(drm, fmt, ...)					\

---
base-commit: a7adef83e9f82291b13f1fa9b6effbb06c2d925d
change-id: 20261215-drm-err-shrink-cc08d75a433c

Best regards,
-- 
Jim Cromie <jim.cromie@gmail.com>


