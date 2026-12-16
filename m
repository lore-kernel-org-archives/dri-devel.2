Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C47E606A681
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 19:11:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GgqlKwcu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0CCD4112BBC;
	Wed, 16 Dec 2026 19:10:57 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B40BA112BBC
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 19:10:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A5BD6632AD;
 Wed, 16 Dec 2026 19:10:49 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797448249;
 b=0OHt7CsXka7jdhX6/WCZlERY+Q5aOOXU2yTVrWKSyHe8MCQGbVg82C8fcL5L55+Fn9Lr
 16mPW7mnb6mLE94D7uX1hRW/3gSOH2x6pwsNMA8iVv+5DTiwhuu1I3eg8L6lenSuGN6sK
 dy+LT/+3h+ukyvNaMUv96X6fO148lR7NW6nQmuH7pQtsep+DLKtCmNJ5mxojzjCRz2I3U
 zU3/rVoct41ZlQ+cukahiSgp6lVRlXpNF9nF8VayQbNv0fLm71anSM8tHPFfTZztRfpIO
 vTdo3yEVgjrSnFWsJ4B9jqBbVBTCSflzPYVTpD6lGVubek6RgvBps+/egAZf+l7MVpg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797448249;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=3NiLb9/c+f51hR31m3knH4KMNncT6lczIg3rl0NV2es=;
 b=z8m0XENt8SD2o1fZgFy5KGRLdSm5vhgxSlLp1HKdv8KMBWwHYWKm+oaAs9jZbnra4Jas
 Ej9u6uJR8gF2bN9VqDRNxgBS3Fimvh/ToPSlRSVOOXJBtvKxeBKzvdxtQYoYvdGIL24i+
 0b01Q+Vl1QVuyfAQ67lR3SrYDbL18+bHqsXr2/aGjCwwlgPcD5X713LziMoWs+Us45q4w
 AUC6k9tpy2AsTjBb/bxqX/09ScY60fNa+tF1WgSAEV1dEKs5mAtbiaQcJ664++4ri3s6s
 i/joVl3f0eCcvfw/F6IZCAirMuNnutNBqtP71Q4dRViqRpqW04tJSprnsTEWuZNiDZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 558D01F01567;
 Wed, 16 Dec 2026 19:10:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797448249;
 bh=3NiLb9/c+f51hR31m3knH4KMNncT6lczIg3rl0NV2es=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=GgqlKwcu/ag0nnZ6ROxUzwTQIxorB6UWlAh9nRL089SN4W3terEzAhKxbVD3FFEe+
 4CdoWP+0qKBThhDL6DC1IkPYADQRi1VngS0BuRPWnXQhxwAHZ1aYQw7nASgy4xmniu
 mI+FJI3xRAk2X7GkXUKLd2EPwJJtLblei1+9AwzZNefmI6NWI08Bc+aNQgDRpwEfSf
 KiDPx8cAIHd2AkiBET/gKqzgbRvfch1eRqXPYHoFrCtMqrX8st+xqMP2rgs/3rlc4Y
 rZXgqWACqGx1tklblf10U9MwIMd0nYNVQH0wEGcJwLmL/4wwgHSohTx1Q4haqBudcs
 0kvmHhlXqVhLw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id AA6AC54886;
 Wed, 16 Dec 2026 19:10:47 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 12:10:30 -0700
Subject: [PATCH v4] include/drm/drm_print.h: Consolidate printk prefixes at
 runtime to save rodata
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-drm-err-shrink-v4-1-3cceb6433dfb@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XMTQqDMBBA4auEWTulyRj/Vr1H6SLEqEOrlkkJL
 eLdi66E0u2D9y0Qg3CI0KgFJCSOPE/QqDxT4Ac39QG5hUaBOZtCG22xlRGDCMZBeLqj9+eqLa3
 LiTxkCp4SOn7v4PWWKRg4vmb57H7SW/1LJY0arasrGzpNVNaXfnT8OPl5hI1KdNyLn51QI5Wu8
 GRsl9fVcV/X9QuzwsvE6wAAAA==
X-Change-ID: 20261215-drm-err-shrink-cc08d75a433c
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Jim Cromie <jim.cromie@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797448247; l=13577;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=L/kCr7Ds+I4SLFh5ocRmG5+bIhXOV/kfHUsqfGMOkvI=;
 b=ISjPweW46PzxgYEKoya3iJPH8Bj2HkEn1dHYvdnj+Eq1z1F9yf9P9qnAVE6RqQbpUcIMqY7mD
 1SHLOtIK2vsAFol8PAdwErqnPtSjBJN6ZBIqoBRjDb+T6WNEEw3YAPB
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jim Cromie <jim.cromie@gmail.com>

Measured before/after on x86_64 (drm-misc-next a7adef83e9f8,
CONFIG_DRM=y, CONFIG_DRM_AMDGPU=m, CONFIG_DRM_I915=m, CONFIG_DRM_XE=m,
CONFIG_DRM_NOUVEAU=m, CONFIG_DRM_RADEON=m, CONFIG_DRM_ACCEL=y):

  drivers/gpu/drm + drivers/accel (2,804 leaf objs):
    .rodata: 4898191 -> 4859958 (-38233, -37.3 KB)
    .text:  16762813 -> 16763645 (+832, all in drm_print.o .text.unlikely)
    net (.text + .rodata): -37401 (-36.5 KB)
  key modules (.rodata / .text / net):
    i915.o:      -11149 /   +0 / -11149
    xe.o:        -10976 /   +0 / -10976
    amdgpu.o:     -6495 /   +0 /  -6495
    intel_vpu.o:  -2752 /   +0 /  -2752
    radeon.o:      -642 /   +0 /   -642
    drm.o:         -477 / +832 /   +355

And for vmlinux (CONFIG_DRM=y, CONFIG_DRM_I915=y, CONFIG_DRM_BOCHS=y,
CONFIG_DRM_VIRTIO_GPU=y, CONFIG_DYNAMIC_DEBUG=y,
CONFIG_CC_OPTIMIZE_FOR_PERFORMANCE=y):

  vmlinux `size`:
    text: 28437750 -> 28438172 (+422)
    data:  8677454 ->  8665198 (-12256)
    bss:   1221800 ->  1221800 (+0)
    dec:  38337004 -> 38325170 (-11834, -11.6 KB)
  vmlinux ELF .rodata: 7133166 -> 7120878 (-12288, -12.0 KB)

In non-debug DRM logging (drm_info, drm_notice, drm_warn, drm_err,
their _once and _ratelimited variants, and DRM_DEV_ERROR), the
preprocessor prepends "[drm] " and "*ERROR* " to the format string at
every callsite. Because concatenation happens at compile time, those
prefix strings are replicated across object files. Across
drivers/gpu/drm/, there are 2,432 non-debug callsites, with 656 (27.0%)
in drivers/gpu/drm/i915/.

Eliminate compile-time prefix concatenation by passing raw format
strings to four new __cold 2-argument helpers (__drm_dev_info,
__drm_dev_notice, __drm_dev_warn, __drm_dev_err) that omit the caller
origin and call __drm_dev_vprintk(), keeping the 2-argument callsite ABI
with zero per-callsite .text growth. Preserve CONFIG_PRINTK_INDEX
registration via printk_index_subsys_emit() (including "*ERROR* " for
drm_err*) and provide !CONFIG_PRINTK if (0) stubs so disabled printk
builds drop format strings, argument evaluation, and static state.
Prepend "*ERROR* " once at runtime inside __drm_dev_vprintk() when the
level parameter is KERN_ERR. Add __drm_printk_once() and
__drm_printk_ratelimited() wrappers, update drm_warn_ratelimited() to use
the ratelimited wrapper, and drop the now-redundant error prefix from
DRM_DEV_ERROR() and __drm_err() to avoid duplicate prefixes while
keeping DRM_DEV_ERROR() and DRM_DEV_INFO() on drm_dev_printk().

This preserves existing "[drm] " and "[drm] *ERROR* " dmesg formatting
without adding caller symbol suffixes.

Acked-by: Thomas Zimmermann <tzimmermann@suse.de>
Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
Build-tested on x86_64 (vmlinux with CONFIG_DRM=y and CONFIG_DRM_I915=y,
and DRM/accel modules including amdgpu, i915, xe, nouveau, radeon, and
ivpu).
---
Changes in v4:
- Use statement expression ({ if (0) ...; }) instead of do { ... }
  while (0) in the !CONFIG_PRINTK __drm_printk() stub so
  expression-context callers still build (per sashiko v3).
- Link to v3: https://lore.kernel.org/r/20261216-drm-err-shrink-v3-1-37a6c325f498@gmail.com
- sashiko v3: https://sashiko.dev/#/patchset/20261216-drm-err-shrink-v3-1-37a6c325f498%40gmail.com

Changes in v3:
- Replace 3-arg __drm_dev_printk(dev, level, fmt, ...) with per-level
  __cold 2-arg helpers (__drm_dev_{info,notice,warn,err}) via
  define_drm_dev_printk_level() in drm_print.c, eliminating the +24.6 KB
  module .text (+9.9 KB vmlinux) callsite register-shift overhead.
- Emit "*ERROR* " in printk_index_subsys_emit() for drm_err*() so
  CONFIG_PRINTK_INDEX entries match dmesg output.
- Wrap !CONFIG_PRINTK __drm_printk() in do { if (0) ...; } while (0) so
  non-pure arguments are not evaluated when printk is disabled.
- Update size measurements for v3.
- Link to v2: https://lore.kernel.org/r/20261216-drm-err-shrink-v2-1-64fc9aba139b@gmail.com
- sashiko v2: https://sashiko.dev/#/patchset/20261216-drm-err-shrink-v2-1-64fc9aba139b%40gmail.com

Changes in v2:
- Annotate __drm_dev_printk() with __cold.
- Keep DRM_DEV_ERROR() and DRM_DEV_INFO() on drm_dev_printk() so they
  retain their [drm:<func>] caller origin.
- Emit CONFIG_PRINTK_INDEX entries in __drm_printk() via
  printk_index_subsys_emit().
- Add !CONFIG_PRINTK inline stub for __drm_dev_printk() and guard
  __drm_printk_once() / __drm_printk_ratelimited() so !CONFIG_PRINTK
  builds drop format strings and static state.
- Fix tab/whitespace formatting in include/drm/drm_print.h.
- Re-measure size impact on drm-misc-next (a7adef83e9f8).
- Link to v1: https://lore.kernel.org/r/20261215-drm-err-shrink-v1-1-5a985ef13379@gmail.com
- sashiko v1: https://sashiko.dev/#/patchset/20261215-drm-err-shrink-v1-1-5a985ef13379%40gmail.com
---
 drivers/gpu/drm/drm_print.c |  43 +++++++++++++----
 include/drm/drm_print.h     | 111 +++++++++++++++++++++++++++++++++++---------
 2 files changed, 124 insertions(+), 30 deletions(-)

diff --git a/drivers/gpu/drm/drm_print.c b/drivers/gpu/drm/drm_print.c
index 86cef1a37678..2c0a9d038baf 100644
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
 
@@ -331,6 +333,29 @@ void drm_dev_printk(const struct device *dev, const char *level,
 }
 EXPORT_SYMBOL(drm_dev_printk);
 
+#ifdef CONFIG_PRINTK
+#define define_drm_dev_printk_level(func, kern_level)			\
+void __cold func(const struct device *dev, const char *format, ...)	\
+{									\
+	struct va_format vaf;						\
+	va_list args;							\
+									\
+	va_start(args, format);						\
+	vaf.fmt = format;						\
+	vaf.va = &args;							\
+									\
+	__drm_dev_vprintk(dev, kern_level, NULL, NULL, &vaf);		\
+									\
+	va_end(args);							\
+}									\
+EXPORT_SYMBOL(func)
+
+define_drm_dev_printk_level(__drm_dev_info, KERN_INFO);
+define_drm_dev_printk_level(__drm_dev_notice, KERN_NOTICE);
+define_drm_dev_printk_level(__drm_dev_warn, KERN_WARNING);
+define_drm_dev_printk_level(__drm_dev_err, KERN_ERR);
+#endif
+
 void __drm_dev_dbg(struct _ddebug *desc, const struct device *dev,
 		   enum drm_debug_category category, const char *format, ...)
 {
@@ -360,7 +385,7 @@ void __drm_err(const char *format, ...)
 	vaf.fmt = format;
 	vaf.va = &args;
 
-	__drm_dev_vprintk(NULL, KERN_ERR, __builtin_return_address(0), "*ERROR*", &vaf);
+	__drm_dev_vprintk(NULL, KERN_ERR, __builtin_return_address(0), NULL, &vaf);
 
 	va_end(args);
 }
diff --git a/include/drm/drm_print.h b/include/drm/drm_print.h
index 0805903c093b..009739d363cd 100644
--- a/include/drm/drm_print.h
+++ b/include/drm/drm_print.h
@@ -507,6 +507,25 @@ static inline struct drm_printer drm_line_printer(struct drm_printer *p,
 __printf(3, 4)
 void drm_dev_printk(const struct device *dev, const char *level,
 		    const char *format, ...);
+#ifdef CONFIG_PRINTK
+__printf(2, 3) __cold
+void __drm_dev_info(const struct device *dev, const char *format, ...);
+__printf(2, 3) __cold
+void __drm_dev_notice(const struct device *dev, const char *format, ...);
+__printf(2, 3) __cold
+void __drm_dev_warn(const struct device *dev, const char *format, ...);
+__printf(2, 3) __cold
+void __drm_dev_err(const struct device *dev, const char *format, ...);
+#else
+static inline __printf(2, 3)
+void __drm_dev_info(const struct device *dev, const char *format, ...) {}
+static inline __printf(2, 3)
+void __drm_dev_notice(const struct device *dev, const char *format, ...) {}
+static inline __printf(2, 3)
+void __drm_dev_warn(const struct device *dev, const char *format, ...) {}
+static inline __printf(2, 3)
+void __drm_dev_err(const struct device *dev, const char *format, ...) {}
+#endif
 struct _ddebug;
 __printf(4, 5)
 void __drm_dev_dbg(struct _ddebug *desc, const struct device *dev,
@@ -521,7 +540,7 @@ void __drm_dev_dbg(struct _ddebug *desc, const struct device *dev,
  * @fmt: printf() like format string.
  */
 #define DRM_DEV_ERROR(dev, fmt, ...)					\
-	drm_dev_printk(dev, KERN_ERR, "*ERROR* " fmt, ##__VA_ARGS__)
+	drm_dev_printk(dev, KERN_ERR, fmt, ##__VA_ARGS__)
 
 /**
  * DRM_DEV_ERROR_RATELIMITED() - Rate limited error output.
@@ -611,41 +630,91 @@ static inline struct device *__drm_to_dev(const struct drm_device *drm)
 }
 
 /* Helper for struct drm_device based logging. */
-#define __drm_printk(drm, level, type, fmt, ...)			\
-	dev_##level##type(__drm_to_dev(drm), "[drm] " fmt, ##__VA_ARGS__)
+#define __drm_printk_pfx_info		"[" DRM_NAME "] "
+#define __drm_printk_pfx_notice		"[" DRM_NAME "] "
+#define __drm_printk_pfx_warn		"[" DRM_NAME "] "
+#define __drm_printk_pfx_err		"[" DRM_NAME "] *ERROR* "
+
+#define __drm_printk_kern_info		KERN_INFO
+#define __drm_printk_kern_notice	KERN_NOTICE
+#define __drm_printk_kern_warn		KERN_WARNING
+#define __drm_printk_kern_err		KERN_ERR
+
+#ifdef CONFIG_PRINTK
+#define __drm_printk(drm, level, fmt, ...)				\
+({									\
+	printk_index_subsys_emit("%s %s: " __drm_printk_pfx_##level,	\
+				 __drm_printk_kern_##level, fmt);	\
+	__drm_dev_##level(__drm_to_dev(drm), fmt, ##__VA_ARGS__);	\
+})
+#else
+#define __drm_printk(drm, level, fmt, ...)				\
+({									\
+	if (0)								\
+		__drm_dev_##level(__drm_to_dev(drm), fmt, ##__VA_ARGS__); \
+})
+#endif
+
+#define drm_info(drm, fmt, ...)						\
+	__drm_printk((drm), info, fmt, ##__VA_ARGS__)
 
+#define drm_notice(drm, fmt, ...)					\
+	__drm_printk((drm), notice, fmt, ##__VA_ARGS__)
 
-#define drm_info(drm, fmt, ...)					\
-	__drm_printk((drm), info,, fmt, ##__VA_ARGS__)
+#define drm_warn(drm, fmt, ...)						\
+	__drm_printk((drm), warn, fmt, ##__VA_ARGS__)
 
-#define drm_notice(drm, fmt, ...)				\
-	__drm_printk((drm), notice,, fmt, ##__VA_ARGS__)
+#define drm_err(drm, fmt, ...)						\
+	__drm_printk((drm), err, fmt, ##__VA_ARGS__)
 
-#define drm_warn(drm, fmt, ...)					\
-	__drm_printk((drm), warn,, fmt, ##__VA_ARGS__)
 
-#define drm_err(drm, fmt, ...)					\
-	__drm_printk((drm), err,, "*ERROR* " fmt, ##__VA_ARGS__)
+#ifdef CONFIG_PRINTK
+#define __drm_printk_once(drm, level, fmt, ...)				\
+({									\
+	static bool __print_once __read_mostly;				\
+	if (!__print_once) {						\
+		__print_once = true;					\
+		__drm_printk(drm, level, fmt, ##__VA_ARGS__);		\
+	}								\
+})
+#else
+#define __drm_printk_once(drm, level, fmt, ...)				\
+	__drm_printk(drm, level, fmt, ##__VA_ARGS__)
+#endif
 
+#define drm_info_once(drm, fmt, ...)					\
+	__drm_printk_once((drm), info, fmt, ##__VA_ARGS__)
 
-#define drm_info_once(drm, fmt, ...)				\
-	__drm_printk((drm), info, _once, fmt, ##__VA_ARGS__)
+#define drm_notice_once(drm, fmt, ...)					\
+	__drm_printk_once((drm), notice, fmt, ##__VA_ARGS__)
 
-#define drm_notice_once(drm, fmt, ...)				\
-	__drm_printk((drm), notice, _once, fmt, ##__VA_ARGS__)
+#define drm_warn_once(drm, fmt, ...)					\
+	__drm_printk_once((drm), warn, fmt, ##__VA_ARGS__)
 
-#define drm_warn_once(drm, fmt, ...)				\
-	__drm_printk((drm), warn, _once, fmt, ##__VA_ARGS__)
+#define drm_err_once(drm, fmt, ...)					\
+	__drm_printk_once((drm), err, fmt, ##__VA_ARGS__)
 
-#define drm_err_once(drm, fmt, ...)				\
-	__drm_printk((drm), err, _once, "*ERROR* " fmt, ##__VA_ARGS__)
 
+#ifdef CONFIG_PRINTK
+#define __drm_printk_ratelimited(drm, level, fmt, ...)			\
+({									\
+	static DEFINE_RATELIMIT_STATE(_rs,				\
+				      DEFAULT_RATELIMIT_INTERVAL,	\
+				      DEFAULT_RATELIMIT_BURST);		\
+									\
+	if (__ratelimit(&_rs))						\
+		__drm_printk(drm, level, fmt, ##__VA_ARGS__);		\
+})
+#else
+#define __drm_printk_ratelimited(drm, level, fmt, ...)			\
+	__drm_printk(drm, level, fmt, ##__VA_ARGS__)
+#endif
 
 #define drm_err_ratelimited(drm, fmt, ...)				\
-	__drm_printk((drm), err, _ratelimited, "*ERROR* " fmt, ##__VA_ARGS__)
+	__drm_printk_ratelimited((drm), err, fmt, ##__VA_ARGS__)
 
 #define drm_warn_ratelimited(drm, fmt, ...)				\
-	__drm_printk((drm), warn, _ratelimited, fmt, ##__VA_ARGS__)
+	__drm_printk_ratelimited((drm), warn, fmt, ##__VA_ARGS__)
 
 
 #define drm_dbg_core(drm, fmt, ...)					\

---
base-commit: a7adef83e9f82291b13f1fa9b6effbb06c2d925d
change-id: 20261215-drm-err-shrink-cc08d75a433c

Best regards,
-- 
Jim Cromie <jim.cromie@gmail.com>


