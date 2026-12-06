Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 692C7606A326
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 08:51:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OoQprz1+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA99E10E73D;
	Sun,  6 Dec 2026 08:51:07 +0000 (UTC)
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com
 [74.125.82.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6A2B310E2DB
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 08:51:01 +0000 (UTC)
Received: by mail-dy1-f176.google.com with SMTP id
 5a478bee46e88-387486ad5abso3871814eec.0
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 00:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796547061; x=1797151861; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=esaepCumoB9ApicWO//R0waopYTDgQb4t7zGOw3j7bI=;
 b=OoQprz1+FVIJmY55qA/thdq7uiaMBsPTQFwHheJbbsnhJleH95VhhkP8AfQ8W+P8ol
 cGalrGB+7YwXaoI/11DRDcNk7q3ZgdP+C0V25MHGNNHzHMDVBBien3LHyFiDV40P4INP
 RJ0oUPzl9RejxAgQnUyaXbgFV8S6/iC0hSZv3Utp9hgU+y9ndQrAW94fEQp6UMUS+Mzg
 aa7A1UX1zyH0BlvJUYnj8dfKDF4dWyVx9SgBr2HebcyO1OQ0HiTZJTCNjJOLDtlG/j4N
 k4IU+2X3JoXcFJemvAAiTOuEb9K06pqq/IUQmG0kroqM9qZJRNYlpDPe2SACTHZTevd5
 Ju2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796547061; x=1797151861;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=esaepCumoB9ApicWO//R0waopYTDgQb4t7zGOw3j7bI=;
 b=FCvi3jWwSK9lNJWqggr8wkSGsaBLBzTh8h2LUiJBY8+8+BCu07zLAJRQuSrcu9oZWZ
 l2fKFmzUjPz9eOv+6H5+T7UFXXsdSaqwJims5T7p2j5oZQKVCLzAwe9wPMYFBAlQJ8mn
 0nginuFPSVMY8UDOqsxXPrVZAOCmXJ3MT4bCxX7gpnjp7r1NJkng9kc3YJ9l/d64KCOJ
 Ac8+7ZlbfKCz7HDOMh5MLDLVANCmfsrLR+/eECDNaJuOa4XCGnh9gHahm2gL2JQPUOGS
 NOeqB/Gtj+oDNeA6C8+bEtkcWGdDLTbA19WYo9fN3KCzyyBrTk8ueNNcTnMlSFay7gnp
 5Jrw==
X-Forwarded-Encrypted: i=1;
 AL+hErFsh6codPT/Cv1b8wR4z5AA/Oill0u+XZmRO0JA2b2O/ulzzIA66Jxe1NeQz4Klz+cE2M6yr1ct95c=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGQAMUIoklUf+0TuXEKODqenWwVfke8WvcRgIYK4mTQK6HbxwgN
 huKnmaYyUwTBVpM266glOkqP/Xf/VhCnEcn1g2qwta5cZC+rYItz23Bs
X-Gm-Gg: AZFdTZe2/B/TZiuEmlSBMThMHhxK0tBPUGmjzoAA9ANo9GQMpWGQhHOC0ciuc1g9H9r
 qu7rXHkL3pUoWyFsxyVcKosKxkpV9/DVKHvVddD1B234+9963+UTKgFvi1Hwme2ZSJ+/VYUGNlC
 l+jcJKLQ6K6MbNGAFHyjRjq4mF9MMwuIuhb4jGz6e6i9fUpnCWoUzC5bTktbenNgy/qo6m9hk50
 IpJqX6kI9QGJH2IFWfjzFLade+U73+3j94VmSTTBPVu7vwZKC3FuNSDSk1Srq33xEDnYfr8kfIC
 oE8POXLqzq/AJhl42II5dc6noLoWGlcS4DS0oSz6biAOBvEbuIf1zqairXsiIRwBndFbY+v2QBN
 FPSo9QisJySKtrf7RedB+qb6pgkx7L/w2Py+S1jLba9RMEl6yb65UIonsO04U2oiAgn6hWLu+vw
 B/aQMpbPPjqoz9ZVamMJ0/2TY1toS3cXIihIcYqJGvBmFl3TO+23DUebTdvoLkfPSkUKeZVtDca
 hsGb9DlIGKK9UljJgzcowdFlSE+UbUIwy3XyqP3MifoegROubPiIdpDAaYw3FrjSdyp7dk8KEj4
 BWMqEFi5E6p1gtM5tbrfNmu4jX6x/qCxHRQVu2eHL7JbLfxLs2JeUS31/PI=
X-Received: by 2002:a05:7300:fe45:b0:387:58bf:9f7f with SMTP id
 5a478bee46e88-38758bfa0f9mr5621644eec.35.1796547060428; 
 Sun, 06 Dec 2026 00:51:00 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38752211137sm29570328eec.23.2026.12.06.00.50.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 00:51:00 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, nouveau@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, kunit-dev@googlegroups.com,
 linux-kernel@vger.kernel.org, Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH 2/2] drm/nouveau: add KUnit tests for gt215_pll_calc()
Date: Sun,  6 Dec 2026 05:50:43 -0300
Message-ID: <20261206085043.76059-3-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206085043.76059-1-muniquefeitoz4@gmail.com>
References: <20261206085043.76059-1-muniquefeitoz4@gmail.com>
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
integer mode, fractional mode, and post-divider P clamping.

Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 .../drm/nouveau/nvkm/subdev/clk/pllgt215.c    |  2 +
 drivers/gpu/drm/nouveau/tests/Makefile        |  3 +-
 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c | 99 +++++++++++++++++++
 3 files changed, 103 insertions(+), 1 deletion(-)
 create mode 100644 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c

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
index e9e16933295a6a..d050e70fde61ad 100644
--- a/drivers/gpu/drm/nouveau/tests/Makefile
+++ b/drivers/gpu/drm/nouveau/tests/Makefile
@@ -6,6 +6,7 @@ ccflags-y += -I $(src)/../nvkm
 ccflags-y += -I $(src)/..
 
 nouveau-kunit-tests-y := \
-	nv50_head_test.o
+	nv50_head_test.o \
+	nvkm_pll_test.o
 
 obj-$(CONFIG_DRM_NOUVEAU_KUNIT_TEST) += nouveau-kunit-tests.o
diff --git a/drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c b/drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c
new file mode 100644
index 00000000000000..72ea1831deef6f
--- /dev/null
+++ b/drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c
@@ -0,0 +1,99 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <kunit/test.h>
+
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
+	struct nvbios_pll info = make_gf108_vpll();
+	int N = 0, M = 0, P = 0;
+	int ret;
+
+	ret = gt215_pll_calc(NULL, &info, 148500, &N, NULL, &M, &P);
+
+	KUNIT_EXPECT_GT(test, ret, 0);
+	KUNIT_EXPECT_GE(test, P, (int)info.min_p);
+	KUNIT_EXPECT_LE(test, P, (int)info.max_p);
+	KUNIT_EXPECT_GE(test, M, (int)info.vco1.min_m);
+	KUNIT_EXPECT_LE(test, M, (int)info.vco1.max_m);
+	KUNIT_EXPECT_GE(test, N, (int)info.vco1.min_n);
+	KUNIT_EXPECT_LE(test, N, (int)info.vco1.max_n);
+	KUNIT_EXPECT_EQ(test, ret, (int)(info.refclk * N / M / P));
+	/* 148500 kHz from 27000 kHz refclk: exact match with N=66, M=2, P=6 */
+	KUNIT_EXPECT_EQ(test, ret, 148500);
+}
+
+static void nvkm_pll_test_gt215_fractional(struct kunit *test)
+{
+	struct nvbios_pll info = make_gf108_vpll();
+	int N = 0, fN = 0, M = 0, P = 0;
+	int ret;
+
+	ret = gt215_pll_calc(NULL, &info, 106500, &N, &fN, &M, &P);
+
+	KUNIT_EXPECT_EQ(test, ret, 106500);
+	KUNIT_EXPECT_GE(test, P, (int)info.min_p);
+	KUNIT_EXPECT_LE(test, P, (int)info.max_p);
+	KUNIT_EXPECT_GE(test, M, (int)info.vco1.min_m);
+	KUNIT_EXPECT_LE(test, M, (int)info.vco1.max_m);
+	KUNIT_EXPECT_GE(test, N, (int)info.vco1.min_n);
+	KUNIT_EXPECT_LE(test, N, (int)info.vco1.max_n);
+}
+
+static void nvkm_pll_test_gt215_p_clamping(struct kunit *test)
+{
+	struct nvbios_pll info = make_gf108_vpll();
+	int N = 0, M = 0, P = 0;
+	int ret;
+
+	/* High frequency forces P down to min_p (1) */
+	ret = gt215_pll_calc(NULL, &info, 1200000, &N, NULL, &M, &P);
+	KUNIT_EXPECT_GT(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, P, (int)info.min_p);
+
+	/* Low frequency forces P up to max_p (16) */
+	ret = gt215_pll_calc(NULL, &info, 25175, &N, NULL, &M, &P);
+	KUNIT_EXPECT_GT(test, ret, 0);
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
+	.name = "nouveau-nvkm-pll",
+	.test_cases = nvkm_pll_test_cases,
+};
+
+kunit_test_suite(nvkm_pll_test_suite);
+
+MODULE_DESCRIPTION("KUnit tests for Nouveau nvkm PLL helpers");
+MODULE_LICENSE("GPL");
-- 
2.56.1

