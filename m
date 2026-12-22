Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A0AB606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 05:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r/V0SlJI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8DDC110E004;
	Tue, 22 Dec 2026 05:19:00 +0000 (UTC)
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com
 [209.85.214.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0BC8D10E004
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 05:18:54 +0000 (UTC)
Received: by mail-pl1-f178.google.com with SMTP id
 d9443c01a7336-2f09190e85fso358925ad.3
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 21:18:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797916733; x=1798521533; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=F/5I5STObX5NwLb9Gwhk4+QoCOAPgkaCR/as3AeJ/7Y=;
 b=r/V0SlJI4sAMx0udQkvRBgcwVeiE0pl4a1RXcY3nudxI+IKQfSBZnnMSY2Cn/aSGh1
 eI0fjWa0TtRu9qiyZULNzcg+4/7jlY2J/qMjiaMI1wum+KQkhyGtlbkqEGnb0OXAYPbA
 65kZyyATe2YD0dYM8b2qGbw8MxFG4zqu73I1rMbA15PViptTki9yoz92NBJDhOYvqCH1
 g/LIyWaI/TJIWP/LAEVH6gB1zDIbAQyIk4R//pC4LH60Jb2vkItM45plIdn3m4beNZTH
 8qrspqmJVhGoieuRL1fVs/5RWHMbTYvdjK3MmJIx4Y1xXpm2qqttHl4tp9wn4QZyRCYF
 EI3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797916733; x=1798521533;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=F/5I5STObX5NwLb9Gwhk4+QoCOAPgkaCR/as3AeJ/7Y=;
 b=BB/uVrAu17GqSKz+MGaS0w6WN+QnuxCjvc17K38+1gnpjwKAil2RcxMzuUJVoFxzVG
 RXMUZbzYZtHTlSxG++fS6V6/o7yUq1adIs/I6oBmwCNu0MoKrUBYao+q1EILe7yC7xNm
 qiX6kW7oh0Cae5vHTgg6swPzKDob+TBauDBRC8gJKeOEYt2wyi6H3mlKB8hlWmOPi0mc
 C1fbqoBySvIuouXB2/xYy4rAcqqy951GYCfTkeePgzAPnPFIdpCWOLIRzF5dfIjRS8fS
 JUuzaGiIUi9426BKJUlExNzBBHh5a49G9d1sZAPtp+SS7eZ8J0PleIxliajUgajRubXG
 OEBg==
X-Forwarded-Encrypted: i=1;
 AL+hErFMK+7nSuyFRzIIqVDNB5Ilo9tTIjPnTUIj9zFByy6BRQ7hl0hONGr8fkjqujdBZN/Td2iCtVfjuw8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFd4Jbi3K9axw/mOok+Mumj4DF42KSxWVmiRu0Qan2Y8OKJ6HXK
 SR96YYPTStiuO5cyj+mXxFFOnPkEvgzE5kc/72R8MGAAj/gjgxeBbQQq
X-Gm-Gg: AZFdTZcAiiOSF1BNLlTFNfJEQTKnkAHSp++F/r3U+SThtowK3ByX+YbC/26JNIoJiIm
 Ku1cs02wCUGqhtcAKeX/g29HYvFWJCc9LMBcEMgNKxVEo0tDCxaak2+utBTfE7vjoJ4oAC/MGQt
 i8JADKS7eejHEz9gBWRJae1yyCq3JLv8dmLzIwtsz8E7wNOoutlF3e/A6+DYoA13BncbVSG0o4m
 qq+WEru7YfwecN7xZGbqtLdLfHdFBnZMYkP6iwTT2ZTr2kBVRNOgPOm69iFit26OCiak3V8T5Z3
 aSOhSwLMunjBSdP79WwgeVNoCdVcP/D9oVxHbmGxQyH3a9nAd5lNVxp7mvVl90NDN4k9Ab2g0UE
 wGBZKSySkospJeVPJmNoRItDiWMFosptKWpKjMZQ+nt2QW7X72co6Yy/+0RoNK3i763OybRRTFv
 u2smg1MpHCLkrlXN/lMgSEjBsWUG767Wcmk+jVJU98P5s8Dv+ufmtCTuVGAk9uqfU5iTFNtBlD5
 SYLZ3nw61X+tA9X5gKFvWF1059kL1l8NWewVR6RbFEYZMk69bhN+pxKCBFqTjBmWhA/Id7kLF4g
 mjv7Kiwyw/qI0oca7mfHbtfljgR3RNV055uLqRgMJhmnSPNu/WklPeIlKXpdBTyQtFk=
X-Received: by 2002:a17:902:e5c4:b0:2f7:6c4b:e07e with SMTP id
 d9443c01a7336-2f771d4e23amr12187175ad.1.1797916733500; 
 Mon, 21 Dec 2026 21:18:53 -0800 (PST)
Received: from [127.0.0.1] ([204.152.208.132])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f245d9c3a2sm7101311b3a.0.2026.12.21.21.18.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 21:18:41 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Konstantin Sinyuk <ksinyuk@kernel.org>, Koby Elbaz <elbaz.koby@gmail.com>
Cc: Oded Gabbay <ogabbay@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] accel/habanalabs: fix offset + size overflow in
 validate_export_params()
Date: Tue, 22 Dec 2026 13:18:20 +0800
Message-ID: <20261222051820.2519693-1-wirsbf@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

validate_export_params() checks (offset + size) >
phys_pg_pack->total_size without checking for 64-bit unsigned addition
overflow (unlike validate_export_params_no_mmu() right above it).

A page-aligned offset and size whose sum wraps modulo 2^64 (for example
offset = 0xfffffffffffff000 and size = 0x2000) pass validation and reach
alloc_sgt_from_device_pages(). There, the start_page loop runs until
start_page == npages, causing page_size - offset to underflow, an 8-byte
out-of-bounds read of pages[npages] at device_address = pages[curr_page]
+ offset, and a zero-length dma_map_resource() call with a corrupted BAR
address before failing with -ENOMEM.

Use check_add_overflow(offset, size, &end) before comparing against
phys_pg_pack->total_size.

Fixes: d70885800c4b ("habanalabs: modify export dmabuf API")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
Compile-tested drivers/accel/habanalabs/common/memory.o (x86_64 gcc, W=1);
not tested on Habana hardware.

 drivers/accel/habanalabs/common/memory.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/habanalabs/common/memory.c b/drivers/accel/habanalabs/common/memory.c
index 361cff577..4be2e9b4b 100644
--- a/drivers/accel/habanalabs/common/memory.c
+++ b/drivers/accel/habanalabs/common/memory.c
@@ -9,6 +9,7 @@
 #include "habanalabs.h"
 #include "../include/hw_ip/mmu/mmu_general.h"
 
+#include <linux/overflow.h>
 #include <linux/uaccess.h>
 #include <linux/slab.h>
 #include <linux/vmalloc.h>
@@ -1957,14 +1958,15 @@ static int validate_export_params(struct hl_device *hdev, u64 device_addr, u64 s
 					struct hl_vm_phys_pg_pack *phys_pg_pack)
 {
 	struct asic_fixed_properties *prop = &hdev->asic_prop;
-	u64 bar_address;
+	u64 bar_address, end;
 	int i, rc;
 
 	rc = validate_export_params_common(hdev, device_addr, size, offset);
 	if (rc)
 		return rc;
 
-	if ((offset + size) > phys_pg_pack->total_size) {
+	if (check_add_overflow(offset, size, &end) ||
+	    end > phys_pg_pack->total_size) {
 		dev_dbg(hdev->dev, "offset %#llx and size %#llx exceed total map size %#llx\n",
 			offset, size, phys_pg_pack->total_size);
 		return -EINVAL;

base-commit: 55a36ac33a2cf0f64477c5d51d10a70b7a7e39df
-- 
2.56.1
