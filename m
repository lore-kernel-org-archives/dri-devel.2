Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D213606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=lPGPfo9Y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 01DBE10EB25;
	Sat,  2 Jan 2027 10:50:56 +0000 (UTC)
Received: from out203-205-221-247.mail.qq.com (out203-205-221-247.mail.qq.com
 [203.205.221.247])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 77D6A10E056
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 10:17:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1798625841; bh=OhrJSKDvr4tzggPgIQOKZ90TBJKAnjfV/Akm1QaCIGM=;
 h=From:To:Cc:Subject:Date;
 b=lPGPfo9Y9EnZpEc1ntcGb2OPS0gdFOQLKgbnJAZ0lizeT1XaUEe0CkpglqODV2cS4
 hUf6UuhwuPXlMRjqYDWZXh2dIrZCg16PTcNjR7WERrU8kXluY1XPgaNdy3+2tsYU4n
 +6SsJAODeHZnyqjYFHqzEELErLSxwSO8VgX+9iI8=
Received: from asop.lan ([240e:383:7e52:e920::29b])
 by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
 id 40A00609; Wed, 30 Dec 2026 18:16:10 +0800
X-QQ-mid: xmsmtpt1798625770t7sg5wo8k
Message-ID: <tencent_05D26A6B6EA666C612E56CD92A024ABCFD05@qq.com>
X-QQ-XMAILINFO: MllZffuBkEb5IvKQrojCDl/MM5S9WkLQ86I9GdRbnykJg2/fThaQojDhnwRLNm
 r4wLS1XiMYz3WzPt57Y/YD4Q82Q/Jni6k2iJJdevA18qlgtapsoE/aRpNjVr8N4ozFcSxqy/hqch
 7d/l6y4O8At9iyY62zqBBTBa8rmlzK1paMJVIWlrUUaK1OMna8IYW3F+dgUP86x1PazldxOB/a/b
 Yul7IZAC4dru8jq/V8bxnyJM232yvbhIAYlgbZa2baTTOCTm4AUsHAGj3VAeJA6lWU8a49T6U45d
 oT2hkuqZiJBTMjzv9HcjB4yLwvYsR1UHKcMfDuoAybyAmZp0TJKPCPaES4EFICSE0QL4DKyRjgZt
 rAth++11lJoJLgvKW996VdvhOojoXynvDiEi69PsfqCu7KbAXstiSeGdyoSp+rLsMfmJ2u9Il5Fm
 XdmoPpUcAkWUyeYdJbjgdDqpNpHk4Z7WDHNqEtz1zqWEe5THhwZJuFV1oQAXWShqa+T6RXSwEOaY
 ViMGjlNFB33XtHKCdTEkd/s4z7fSWaYgTRsO4Obfhy0hSwzgnc+dH+DvbuA5EM+AH9ARZbMSfK1r
 MVa4d5mnxR7Cbq2W91nKatyeQnRqGfC93l5DCDknC48N3HmjU7uXcPU1cX9GF/T/FmYnYwo17bbn
 bHbboJ8qs1vv0ZJSZvqcG+dWk2Sx8FduLGNrqmTvciAE08eSGS6Y0xNKmw4niKgCLUJVl1xR7LcN
 NUzTQ0itdDT1i9Nv8rJlPK8jzAr0sdCGShJmP5rbfQVVXGoST3GiWUrWOP+t0JJwmlst1Rhp12Dy
 AHG9sZZbxFEzbojB3Zdl6VKPbw0cgff35PBCCE7vmt8AFl988Ia5+5srTysdN0sCwZgGiDG3jFoC
 +rG3zNdaCL+u8y30NiZJehUdtcCi/ZgEQ2ENd8NwKXmdGOQ7IS65h08puzhFu41vF+vC6ly8dhbM
 OhEZZmBjyQQeqVOHLKaUKmNuLCkMmUdLCcpEp0dsGOUaFpkrGZYy6jmwx8BQiFU7my4JhgL5Z40V
 m16qHeEBJSwkESTvtY/Lw7DTGV+Zpi3Yg5RNknwZYPNDUrmDzo+PkK33ddSsx7TZBL5sHUDIY3oK
 cl7cPGIXB+enOXHUr/5rUJtRWvdF9VrB+oRgs0GPEgKNoalb8vgPxd55bxGkpPYvEFRSUgXIqWaP
 MEiA4=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-USESPAMBG: true
From: Zhenghong Liu <2393963330@qq.com>
To: robin.clark@oss.qualcomm.com,
	lumag@kernel.org
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH] drm/msm: Honor the caller's time namespace for absolute
 timeouts
Date: Wed, 30 Dec 2026 18:16:06 +0800
X-OQ-MSGID: <20261230101607.465479-1-2393963330@qq.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:58 +0000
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MSM_WAIT_FENCE and MSM_GEM_CPU_PREP take absolute CLOCK_MONOTONIC
deadlines. Userspace reads this clock with the time namespace offset
applied, but timeout_to_jiffies() compares the supplied deadline
directly with the host clock returned by ktime_get().

For example, with an unsignaled fence and a deadline 100 ms in the
future, a -1 s offset makes WAIT_FENCE time out immediately and
GEM_CPU_PREP return -EBUSY. A +1 s offset extends both waits to
about 1.1 s.

Convert the deadline to host time with timens_ktime_to_host() in
to_ktime(), which both ioctls share. The helper returns the original
deadline in the initial time namespace and when CONFIG_TIME_NS is
disabled.

Fixes: 5a590f35add9 ("posix-clocks: Wire up clock_gettime() with timens offsets")
Signed-off-by: Zhenghong Liu <2393963330@qq.com>
---

Notes:
    Built the arm64 msm-next driver objects with CONFIG_TIME_NS both
    on and off, and the MSM module for an arm64 6.18.67 kernel.
    
    An external test module ran the two wait functions with software
    fences under arm64 QEMU on 6.18.67. With a 100 ms deadline and a
    -1 s offset, both waits returned within 2 ms before the fix.
    With a +1 s offset they took 1.10-1.15 s. With the fix both timed
    out in 102-107 ms for either offset. Zero-offset, polling, NOSYNC,
    BOOST and signaled or retired fence checks also passed.
    
    These tests did not exercise the ioctls on Adreno hardware or
    inject signals. The standalone ioctl reproducer needs CONFIG_SW_SYNC,
    which was disabled in the test kernel.
    
    An LLM generated the patch and the test harness. It also helped
    diagnose the clock mismatch, run the tests, analyze the results,
    and draft this message.

 drivers/gpu/drm/msm/msm_drv.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index 42cf102e9fd5b4124663de929d4a56a03cf9b174..1f0db9ac2b73003777a10d0cd6ba166e88c4d5cb 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -10,6 +10,7 @@
 #include <linux/fault-inject.h>
 #include <linux/debugfs.h>
 #include <linux/of_address.h>
+#include <linux/time_namespace.h>
 #include <linux/uaccess.h>
 
 #include <drm/drm_drv.h>
@@ -468,7 +469,9 @@ static int msm_ioctl_gem_new(struct drm_device *dev, void *data,
 
 static inline ktime_t to_ktime(struct drm_msm_timespec timeout)
 {
-	return ktime_set(timeout.tv_sec, timeout.tv_nsec);
+	ktime_t deadline = ktime_set(timeout.tv_sec, timeout.tv_nsec);
+
+	return timens_ktime_to_host(CLOCK_MONOTONIC, deadline);
 }
 
 static int msm_ioctl_gem_cpu_prep(struct drm_device *dev, void *data,

base-commit: b1aa8624ea18f29fee8ce2f343071d7f7563c54f

