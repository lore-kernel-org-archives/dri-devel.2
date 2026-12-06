Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A22606A321
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 16:42:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9rXNDhl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E449610EE26;
	Sun,  6 Dec 2026 16:42:34 +0000 (UTC)
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 64BD610EE41
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 16:42:26 +0000 (UTC)
Received: by mail-dl1-f43.google.com with SMTP id
 a92af1059eb24-1b5d5f0ba39so2911349c88.0
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 08:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796575346; x=1797180146; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tlf20MwAmG5WgLbPSaEtQZZcIqlTXbjBtvdJAHOjnuk=;
 b=L9rXNDhlydFPHxrggxATZlfa9YhuTFYpOknSoUJN/BVRd+YwQa+IDutCetHFz0Kkmp
 aeVHWlnhnOTmkn5jyHo4bBsVF4VS82YVqpdo+MYhpkLQ7TJki0bnwbE/jLzTOn3TFaMV
 ltIug4TT0cNUHr6VFVs3+D6tRQ5tPbzMCfMuUucJQV2eXTzSH8eay+Bdt3CixH81tU63
 VyaZ3Kj3/9sDIt+MYhNKc9WHCZlgioW4AH0BuGLE58bg3R+LSZGY/ZjcfxStsQrMK9dZ
 90oOb96Ygmg2GuOfPsJec8q4Xmr+C0QBOCXFviSbdi33d67sfcXgaeFIPgTxLnTxUK5f
 Vq8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796575346; x=1797180146;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=tlf20MwAmG5WgLbPSaEtQZZcIqlTXbjBtvdJAHOjnuk=;
 b=0YHbGRL5gjWWfWreC7J3VLnL/Xsfi/iJQLsxZxUR9SS5wC3ee387YbjbCzJsrBH0J6
 PketfYelrRmNub1D3Q3nMBOm4XcYS7hcIUHGOSNLDZinac1TQycW+KmrO/DPp7bpLEGZ
 YEaCyagpL4b8K1a4F3Q9bhVuaClOufghT5ZzwZsR18qxik7zb+kBNjQgIGec5PZNslTS
 Nw7cLtUkHwMHa3tRMJLBjuqNzTZYiiw7+KEVCC7vNLTZ4jvxgnALwz2wzlkoUwFChheJ
 hc/kz3+Q+hyRFEd8raiwSltTJ1E2vnbQ3XJuXXiaZPhrT987eimRJYP5XVIcFADtxXh3
 9M/g==
X-Forwarded-Encrypted: i=1;
 AL+hErHIk2nfBOcE0HeGMwooalQixu9STCbsmhqRZEqXURDGOH5vf+CNlg+ToxA3i6LIo2n4f8TsUphazGA=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9UF9ksV8s5Qr/bDQPeaF2DJTSK6RguD0FAVlJznXesbdfzYHJd
 rV7a7B9pIyAvdlA+IbcgWK+heRlF2UqfOUe+ybFqgiPXycCYwuPhx4J2
X-Gm-Gg: AZFdTZeyVK/7eWPb5jioyGMW0e0/U+YqCnBSauD8B5kzAUs0MwrwNWu/2fsE1Jcsdun
 1TlSuLB1uekNRpHVsHzIF7bVEQswFpHH8ZSnLCmxHOiVMFfDtF15D9yGUETFQe9WwH7SacHvJj/
 0X5OAR9YcVyzOlyJlmFfkKvCyT5Xpyr3sf2Tx143CjhSh1cado95lPUCrtJl3a3EDjA6P35UnXa
 ddDRxdfopyN316a2VVh8fZax5b5CdvkkwZBA1xLojFGtgH8b6XG6Df94QuX3ntOp/sTJCKw13Hy
 26UXCU1bLTh30INcSR1AmQGNd8YecML/LIYDDoex8ZpgVWTknt4offa5l4WSfYIjTIKkT+PD/lo
 9tqCXkHCqn7hQ0g+buFyPc08EUsPx3018ju7swwz+G8duUUmuRlo6MEMXHZ/ehpji9XyOZxm/VE
 F3aAhdiN9GX/mBYFqXLmoXiiik+6MFYaxe1xxGb3pyHEWJ/hPXMtiq6je5GdPKxCOl3oEy3LwYC
 U0tPiiTc7VVyNpQaN8VmGb643yGk3zX3cIvME7mOkLYHysTEmLY7sN088n7LYz2GcYOT3X9zZg1
 ywEgR+8eRLrkxfYVEwDZJHoN0z21yhVCjJhF98TscX1B+EhfxnTcaGndHUPx
X-Received: by 2002:a05:701a:844d:10b0:1b5:c7e9:9510 with SMTP id
 a92af1059eb24-1b5d70f3952mr7579615c88.22.1796575345359; 
 Sun, 06 Dec 2026 08:42:25 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387522491dasm34069654eec.28.2026.12.06.08.42.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 08:42:25 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, nouveau@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, kunit-dev@googlegroups.com,
 linux-kernel@vger.kernel.org, Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH v4 2/2] drm/nouveau: add KUnit tests for gt215_pll_calc()
Date: Sun,  6 Dec 2026 13:42:05 -0300
Message-ID: <20261206164205.172896-3-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206164205.172896-1-muniquefeitoz4@gmail.com>
References: <20261206162110.136454-1-muniquefeitoz4@gmail.com>
 <20261206164205.172896-1-muniquefeitoz4@gmail.com>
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

Export gt215_pll_calc() for KUnit testing and add unit tests covering
integer mode, fractional mode (including fN verification on both sides
of refclk / 2), and post-divider P clamping.

Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/gpu/drm/nouveau/Kconfig               |   7 +-
 .../drm/nouveau/nvkm/subdev/clk/pllgt215.c    |   2 +
 drivers/gpu/drm/nouveau/tests/Makefile        |   6 +-
 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c | 124 ++++++++++++++++++
 4 files changed, 135 insertions(+), 4 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c

diff --git a/drivers/gpu/drm/nouveau/Kconfig b/drivers/gpu/drm/nouveau/Kconfig
index 7bf606213a633b..3d723b1bcb9a6e 100644
--- a/drivers/gpu/drm/nouveau/Kconfig
+++ b/drivers/gpu/drm/nouveau/Kconfig
@@ -127,6 +127,7 @@ config DRM_NOUVEAU_KUNIT_TEST
 	default KUNIT_ALL_TESTS
 	help
 	  This builds KUnit unit tests for the Nouveau DRM driver, covering
-	  dispnv50 head mode and view calculations without requiring physical
-	  NVIDIA GPU hardware. This option is not useful for distributions
-	  or general kernels, only for kernel developers working on Nouveau.
+	  dispnv50 head mode/view calculations and nvkm PLL calculations
+	  without requiring physical NVIDIA GPU hardware. This option is not
+	  useful for distributions or general kernels, only for kernel
+	  developers working on Nouveau.
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/clk/pllgt215.c b/drivers/gpu/drm/nouveau/nvkm/subdev/clk/pllgt215.c
index c6fccd600db4d0..b236d50d627ffc 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/clk/pllgt215.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/clk/pllgt215.c
@@ -23,6 +23,7 @@
  */
 #include "pll.h"
 
+#include <kunit/visibility.h>
 #include <subdev/bios.h>
 #include <subdev/bios/pll.h>
 
@@ -85,3 +86,4 @@ gt215_pll_calc(struct nvkm_subdev *subdev, struct nvbios_pll *info,
 
 	return info->refclk * *pN / *pM / *P;
 }
+EXPORT_SYMBOL_IF_KUNIT(gt215_pll_calc);
diff --git a/drivers/gpu/drm/nouveau/tests/Makefile b/drivers/gpu/drm/nouveau/tests/Makefile
index a22e8e3a0df12f..a6ebf7712791be 100644
--- a/drivers/gpu/drm/nouveau/tests/Makefile
+++ b/drivers/gpu/drm/nouveau/tests/Makefile
@@ -5,4 +5,8 @@ ccflags-y += -I $(src)/../include/nvkm
 ccflags-y += -I $(src)/../nvkm
 ccflags-y += -I $(src)/..
 
-obj-$(CONFIG_DRM_NOUVEAU_KUNIT_TEST) += nv50_head_test.o
+nouveau_nv50_head_kunit-y := nv50_head_test.o
+nouveau_nvkm_pll_kunit-y := nvkm_pll_test.o
+
+obj-$(CONFIG_DRM_NOUVEAU_KUNIT_TEST) += nouveau_nv50_head_kunit.o
+obj-$(CONFIG_DRM_NOUVEAU_KUNIT_TEST) += nouveau_nvkm_pll_kunit.o
diff --git a/drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c b/drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c
new file mode 100644
index 00000000000000..85e17d7f312d62
--- /dev/null
+++ b/drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c
@@ -0,0 +1,124 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <kunit/test.h>
+
+#include <core/subdev.h>
+#include <subdev/bios.h>
+#include <subdev/bios/pll.h>
+#include <subdev/clk/pll.h>
+
+MODULE_IMPORT_NS("EXPORTED_FOR_KUNIT_TESTING");
+
+static struct nvbios_pll make_gf108_vpll(void)
+{
+	return (struct nvbios_pll) {
+		.refclk = 27000,
+		.min_p = 1,
+		.max_p = 16,
+		.vco1 = {
+			.min_freq = 400000,
+			.max_freq = 1000000,
+			.min_inputfreq = 1000,
+			.max_inputfreq = 27000,
+			.min_m = 1,
+			.max_m = 14,
+			.min_n = 8,
+			.max_n = 255,
+		},
+	};
+}
+
+static void nvkm_pll_test_gt215_integer(struct kunit *test)
+{
+	struct nvkm_subdev subdev = { };
+	struct nvbios_pll info = make_gf108_vpll();
+	int N = 0, M = 0, P = 0;
+	int ret;
+
+	ret = gt215_pll_calc(&subdev, &info, 148500, &N, NULL, &M, &P);
+
+	KUNIT_ASSERT_GT(test, ret, 0);
+	KUNIT_ASSERT_GE(test, P, (int)info.min_p);
+	KUNIT_ASSERT_LE(test, P, (int)info.max_p);
+	KUNIT_ASSERT_GE(test, M, (int)info.vco1.min_m);
+	KUNIT_ASSERT_LE(test, M, (int)info.vco1.max_m);
+	KUNIT_EXPECT_GE(test, N, (int)info.vco1.min_n);
+	KUNIT_EXPECT_LE(test, N, (int)info.vco1.max_n);
+	KUNIT_EXPECT_EQ(test, ret, (int)(info.refclk * N / M / P));
+	/* 148500 kHz from 27000 kHz refclk: exact match with N=66, M=2, P=6 */
+	KUNIT_EXPECT_EQ(test, ret, 148500);
+}
+
+static void check_fractional_freq(struct kunit *test, struct nvbios_pll *info,
+				  u32 freq)
+{
+	struct nvkm_subdev subdev = { };
+	int N = 0, fN = 0, M = 0, P = 0;
+	s64 num, den, actual_khz;
+	int ret;
+
+	ret = gt215_pll_calc(&subdev, info, freq, &N, &fN, &M, &P);
+
+	KUNIT_ASSERT_EQ(test, ret, (int)freq);
+	KUNIT_ASSERT_GE(test, P, (int)info->min_p);
+	KUNIT_ASSERT_LE(test, P, (int)info->max_p);
+	KUNIT_ASSERT_GE(test, M, (int)info->vco1.min_m);
+	KUNIT_ASSERT_LE(test, M, (int)info->vco1.max_m);
+	KUNIT_EXPECT_GE(test, N, (int)info->vco1.min_n);
+	KUNIT_EXPECT_LE(test, N, (int)info->vco1.max_n);
+	KUNIT_EXPECT_GE(test, fN, 0);
+	KUNIT_EXPECT_LE(test, fN, 0xffff);
+
+	/* Reconstruct frequency: refclk * (N + (s16)fN / 8192 + 0.5) / M / P */
+	num = (s64)info->refclk * (((s64)N << 13) + (s16)fN + 4096);
+	den = (s64)M * P << 13;
+	actual_khz = div64_s64(num + (den / 2), den);
+	KUNIT_EXPECT_LE(test, abs(actual_khz - (s64)freq), 1);
+}
+
+static void nvkm_pll_test_gt215_fractional(struct kunit *test)
+{
+	struct nvbios_pll info = make_gf108_vpll();
+
+	/* Exact integer multiple (remainder == 0) */
+	check_fractional_freq(test, &info, 106500);
+	/* Non-zero remainder below refclk / 2 */
+	check_fractional_freq(test, &info, 100000);
+	/* Non-zero remainder at/above refclk / 2 (107500 * 9 * 2 % 27000 = 18000) */
+	check_fractional_freq(test, &info, 107500);
+}
+
+static void nvkm_pll_test_gt215_p_clamping(struct kunit *test)
+{
+	struct nvkm_subdev subdev = { };
+	struct nvbios_pll info = make_gf108_vpll();
+	int N = 0, M = 0, P = 0;
+	int ret;
+
+	/* High frequency forces P down to min_p (1) */
+	ret = gt215_pll_calc(&subdev, &info, 1200000, &N, NULL, &M, &P);
+	KUNIT_ASSERT_GT(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, P, (int)info.min_p);
+
+	/* Low frequency forces P up to max_p (16) */
+	ret = gt215_pll_calc(&subdev, &info, 25175, &N, NULL, &M, &P);
+	KUNIT_ASSERT_GT(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, P, (int)info.max_p);
+}
+
+static struct kunit_case nvkm_pll_test_cases[] = {
+	KUNIT_CASE(nvkm_pll_test_gt215_integer),
+	KUNIT_CASE(nvkm_pll_test_gt215_fractional),
+	KUNIT_CASE(nvkm_pll_test_gt215_p_clamping),
+	{ }
+};
+
+static struct kunit_suite nvkm_pll_test_suite = {
+	.name = "nouveau_nvkm_pll",
+	.test_cases = nvkm_pll_test_cases,
+};
+
+kunit_test_suite(nvkm_pll_test_suite);
+
+MODULE_DESCRIPTION("KUnit tests for Nouveau nvkm PLL helpers");
+MODULE_LICENSE("GPL");
-- 
2.56.1

