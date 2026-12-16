Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAB10606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WxzPQARO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 35C7F112943;
	Wed, 16 Dec 2026 14:05:00 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 819E5112943
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 14:04:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 44FDD40029;
 Wed, 16 Dec 2026 14:04:54 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797429894;
 b=lzi6oMlEnrN58ciycFiHwKEA3M9o4uQbYCryBwtg+Ldq2rn78lrPbOxX8WlRrfCMu7NG
 uz8TAIVuYeBfQmeBlZ8L7mUzqs5xrEFyClHFePPuS5TtZ51/XLwZEkYKMTmiAIDJJiT4H
 +uVgHjP06Qfyj4euQCYSG5PHYDdMYK3Qsm02JxOdMQshrP6XwToZutO5EC59gV/kOs12f
 A3a3RZbuMpWC2nUl3avT/YQxZDw5z+suhg6xJfOdV+bWmeHtIvcan4mIQs/Yen4NjBpZZ
 RPchlAqhRyA5fkRHVqk9hjZCCSt/auL5dwUJTbVQMxMcMDS7/R2nCOWGnqHcNUUB53g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797429894;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=8P8GDlU0mVOkA7CnrB4A0GicrNvNYUZdOfUJ2cWmaf8=;
 b=0X8TQbBH8op9WZPtmpn5rQPiOGYk0JsWaKgYhyTcHY+2OtmN8UtzOe/l5rSsJIqkzM9x
 6sSg8hAa3eePzkErLn1NqFvlHwGALK4y+gHb122CJ3bhP04Tl809HmQKVzbtwjLaI1IZh
 M9n0Vxpbd9JAttNB7dXHudm6lG5LPyZ9xPHQugQ5eDm5WoIbyR1+8qMh3/UbhyrliqDgB
 Kz/6186OOJjQoE44GiKTKA18pu+7BjshrfYKzYs2Agd+psXKsCgafLEweReK1EnkMjemJ
 nB3KrVI+qI5qy2nsYkQa75Kb0S1J3ytN6ZHUWRs+NKLMWsz2xQGxahgdXnNCm9x6ynA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 4E6F61F00936;
 Wed, 16 Dec 2026 14:04:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797429894;
 bh=8P8GDlU0mVOkA7CnrB4A0GicrNvNYUZdOfUJ2cWmaf8=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=WxzPQAROTJVtGSeJPV1U+Wsxdm7F2ndiRAg2w8T0QlAwJ4MGK/RnxubKELeas/ga1
 q6GAr4I3S2TRv7MkI4AsNLH8cd6IWgeSw5rqxlAppG/bjZ03VdXDzTnhLqnF3WCW7F
 AZZnnOiP51C3A0CavFzyQf8TL1g7vsriG0BADbdWvWXA+PrFvcgkTLCkvPR8EYCmql
 SkgeWLFzCH76vGQNYuGRbggMREwss0xxAWCWGJATp3sWrTWqjPi9wI4ujMmOhlJr8o
 v5wtzs/bJLI/MCLOUKYWfm3KakpHrX65jGgyLKb4Ke2FzI2trcSr6HSkazzjToPWG3
 VONqjsSz+ftqA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id D0A1E54738;
 Wed, 16 Dec 2026 14:04:52 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 07:04:40 -0700
Subject: [PATCH v2] include/drm/drm_print.h: Consolidate printk prefixes at
 runtime to save rodata
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-drm-err-shrink-v2-1-64fc9aba139b@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XMsQ6CMBAA0F9pbuYMba1AJ//DMDTtARcFzNU0G
 sK/G9ld3/A2yCRMGbzaQKhw5nUBr0ylIE5hGQk5gVdganPRRjtMMiOJYJ6ElzvGWLepceFsbYR
 KwVNo4PcR3vpKwcT5tcrn+Iv+6d+qaNToQtc6GrS1TXcd58CPU1xn6Pd9/wLSM7uzrAAAAA==
X-Change-ID: 20261215-drm-err-shrink-cc08d75a433c
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Jim Cromie <jim.cromie@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797429892; l=10645;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=Tob43x5Rsn2VF2jb4GAOmcUjxdWSl/VPx1mtE3eSW0c=;
 b=JD7gXRel3iuad4jh6lJD1gxXC/qlVMi5cMIJ/j2Wk9oiRZ4UuYETybuBLxe/9gKXPBbf+XfCn
 cCmthwVtBLQDk4Csh3ogNYkUE6NDzVn85/WC/gqE6Y8eKdJQHX6quR2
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
    .rodata: 4898191 -> 4862175 (-36016, -35.2 KB)
    .text:  16762813 -> 16787408 (+24595, +24033 in .text.unlikely)
    net (.text + .rodata): -11421 (-11.2 KB)
  key modules (.rodata / .text / net):
    i915.o:      -10564 / +6625 / -3939
    xe.o:        -10376 / +6983 / -3393
    amdgpu.o:     -5904 / +4531 / -1373
    intel_vpu.o:  -2680 / +1740 /  -940

And for vmlinux (CONFIG_DRM=y, CONFIG_DRM_I915=y, CONFIG_DRM_BOCHS=y,
CONFIG_DRM_VIRTIO_GPU=y, CONFIG_DYNAMIC_DEBUG=y,
CONFIG_CC_OPTIMIZE_FOR_PERFORMANCE=y):

  vmlinux `size`:
    text: 28437750 -> 28447679 (+9929)
    data:  8677454 ->  8665166 (-12288)
    bss:   1221800 ->  1221928 (+128)
    dec:  38337004 -> 38334773 (-2231, -2.2 KB)
  vmlinux ELF .rodata: 7133166 -> 7120878 (-12288, -12.0 KB)

In non-debug DRM logging (drm_info, drm_notice, drm_warn, drm_err,
their _once and _ratelimited variants, and DRM_DEV_ERROR), the
preprocessor prepends "[drm] " and "*ERROR* " to the format string at
every callsite. Because concatenation happens at compile time, those
prefix strings are replicated across object files. Across
drivers/gpu/drm/, there are 2,432 non-debug callsites, with 656 (27.0%)
in drivers/gpu/drm/i915/.

Eliminate compile-time prefix concatenation by passing raw format
strings to a new __cold __drm_dev_printk() helper that omits the caller
origin and calls __drm_dev_vprintk(), while preserving
CONFIG_PRINTK_INDEX registration via printk_index_subsys_emit() and
providing !CONFIG_PRINTK stubs so disabled printk builds drop format
strings and static state. Prepend "*ERROR* " once at runtime inside
__drm_dev_vprintk() when the level parameter is KERN_ERR. Add
__drm_printk_once() and __drm_printk_ratelimited() wrappers, update
drm_warn_ratelimited() to use the ratelimited wrapper, and drop the
now-redundant error prefix from DRM_DEV_ERROR() and __drm_err() to avoid
duplicate prefixes while keeping DRM_DEV_ERROR() and DRM_DEV_INFO() on
drm_dev_printk().

This preserves existing "[drm] " and "[drm] *ERROR* " dmesg formatting
without adding caller symbol suffixes.

Acked-by: Thomas Zimmermann <tzimmermann@suse.de>
Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
Build-tested on x86_64 (vmlinux with CONFIG_DRM=y and CONFIG_DRM_I915=y,
and DRM/accel modules including amdgpu, i915, xe, nouveau, radeon, and
ivpu).
---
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
 drivers/gpu/drm/drm_print.c | 38 +++++++++++++++-----
 include/drm/drm_print.h     | 86 ++++++++++++++++++++++++++++++++++-----------
 2 files changed, 94 insertions(+), 30 deletions(-)

diff --git a/drivers/gpu/drm/drm_print.c b/drivers/gpu/drm/drm_print.c
index 86cef1a37678..23907fbaddb9 100644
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
 
@@ -331,6 +333,24 @@ void drm_dev_printk(const struct device *dev, const char *level,
 }
 EXPORT_SYMBOL(drm_dev_printk);
 
+#ifdef CONFIG_PRINTK
+void __cold __drm_dev_printk(const struct device *dev, const char *level,
+			     const char *format, ...)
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
+#endif
+
 void __drm_dev_dbg(struct _ddebug *desc, const struct device *dev,
 		   enum drm_debug_category category, const char *format, ...)
 {
@@ -360,7 +380,7 @@ void __drm_err(const char *format, ...)
 	vaf.fmt = format;
 	vaf.va = &args;
 
-	__drm_dev_vprintk(NULL, KERN_ERR, __builtin_return_address(0), "*ERROR*", &vaf);
+	__drm_dev_vprintk(NULL, KERN_ERR, __builtin_return_address(0), NULL, &vaf);
 
 	va_end(args);
 }
diff --git a/include/drm/drm_print.h b/include/drm/drm_print.h
index 0805903c093b..b0cd801628bb 100644
--- a/include/drm/drm_print.h
+++ b/include/drm/drm_print.h
@@ -507,6 +507,17 @@ static inline struct drm_printer drm_line_printer(struct drm_printer *p,
 __printf(3, 4)
 void drm_dev_printk(const struct device *dev, const char *level,
 		    const char *format, ...);
+#ifdef CONFIG_PRINTK
+__printf(3, 4) __cold
+void __drm_dev_printk(const struct device *dev, const char *level,
+		      const char *format, ...);
+#else
+static inline __printf(3, 4)
+void __drm_dev_printk(const struct device *dev, const char *level,
+		      const char *format, ...)
+{
+}
+#endif
 struct _ddebug;
 __printf(4, 5)
 void __drm_dev_dbg(struct _ddebug *desc, const struct device *dev,
@@ -521,7 +532,7 @@ void __drm_dev_dbg(struct _ddebug *desc, const struct device *dev,
  * @fmt: printf() like format string.
  */
 #define DRM_DEV_ERROR(dev, fmt, ...)					\
-	drm_dev_printk(dev, KERN_ERR, "*ERROR* " fmt, ##__VA_ARGS__)
+	drm_dev_printk(dev, KERN_ERR, fmt, ##__VA_ARGS__)
 
 /**
  * DRM_DEV_ERROR_RATELIMITED() - Rate limited error output.
@@ -611,41 +622,74 @@ static inline struct device *__drm_to_dev(const struct drm_device *drm)
 }
 
 /* Helper for struct drm_device based logging. */
-#define __drm_printk(drm, level, type, fmt, ...)			\
-	dev_##level##type(__drm_to_dev(drm), "[drm] " fmt, ##__VA_ARGS__)
+#define __drm_printk(drm, level, fmt, ...)				\
+({									\
+	printk_index_subsys_emit("%s %s: [" DRM_NAME "] ",		\
+				 KERN_##level, fmt);			\
+	__drm_dev_printk(__drm_to_dev(drm), KERN_##level, fmt,		\
+			 ##__VA_ARGS__);				\
+})
 
+#define drm_info(drm, fmt, ...)						\
+	__drm_printk((drm), INFO, fmt, ##__VA_ARGS__)
 
-#define drm_info(drm, fmt, ...)					\
-	__drm_printk((drm), info,, fmt, ##__VA_ARGS__)
+#define drm_notice(drm, fmt, ...)					\
+	__drm_printk((drm), NOTICE, fmt, ##__VA_ARGS__)
 
-#define drm_notice(drm, fmt, ...)				\
-	__drm_printk((drm), notice,, fmt, ##__VA_ARGS__)
+#define drm_warn(drm, fmt, ...)						\
+	__drm_printk((drm), WARNING, fmt, ##__VA_ARGS__)
 
-#define drm_warn(drm, fmt, ...)					\
-	__drm_printk((drm), warn,, fmt, ##__VA_ARGS__)
+#define drm_err(drm, fmt, ...)						\
+	__drm_printk((drm), ERR, fmt, ##__VA_ARGS__)
 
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
+
+#define drm_info_once(drm, fmt, ...)					\
+	__drm_printk_once((drm), INFO, fmt, ##__VA_ARGS__)
 
-#define drm_info_once(drm, fmt, ...)				\
-	__drm_printk((drm), info, _once, fmt, ##__VA_ARGS__)
+#define drm_notice_once(drm, fmt, ...)					\
+	__drm_printk_once((drm), NOTICE, fmt, ##__VA_ARGS__)
 
-#define drm_notice_once(drm, fmt, ...)				\
-	__drm_printk((drm), notice, _once, fmt, ##__VA_ARGS__)
+#define drm_warn_once(drm, fmt, ...)					\
+	__drm_printk_once((drm), WARNING, fmt, ##__VA_ARGS__)
 
-#define drm_warn_once(drm, fmt, ...)				\
-	__drm_printk((drm), warn, _once, fmt, ##__VA_ARGS__)
+#define drm_err_once(drm, fmt, ...)					\
+	__drm_printk_once((drm), ERR, fmt, ##__VA_ARGS__)
 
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


