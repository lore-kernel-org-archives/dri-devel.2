Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86BDE606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 05:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mc9UmcON
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E236810EDFA;
	Wed, 16 Dec 2026 05:42:44 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 288DB10EDFA
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 05:42:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 965A761EB4;
 Wed, 16 Dec 2026 05:42:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9ADB31F01565;
 Wed, 16 Dec 2026 05:42:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797399757;
 bh=+ydKeO5dix/NkvbeZhzTxlFyVk1+fcLs6+s7LyVWrv8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Mc9UmcON/dd7jsfrdS6tWS4LP5UivYlxQBuXUxmcByX/FwaDOpXq2MmZO77tBLA6L
 Bfkhx6eh/OSwWthxjOBPh8nE8DJKMFiP3VvCWZpWt4nAyhvGGwif/1+hJhHoa2sp3B
 png24Bb1cR4qehpvt+IsaQRAnjCdQKgJsodG8EJjZI1oNyQC+MQxFRVVhYYPnfSj61
 AdWhBbZELZjgea9MkQcDWFp7nAqJUxt8Mym1IAJ2kchwYYU/UmUdkhJ/IRyvU8KPw+
 EN8QQAG4nL6a8WuiXW/+nJpcdjVuE2iKSYf75Bx5eAQDK75SYdE2eA0eTu1EiERlIB
 n5r83cxKXkOXw==
From: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
To: linux-coco@lists.linux.dev
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Catalin Marinas <catalin.marinas@arm.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
 Marc Zyngier <maz@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>,
 Robin Murphy <robin.murphy@arm.com>, Steven Price <steven.price@arm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Will Deacon <will@kernel.org>,
 "T.J. Mercier" <tjmercier@google.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Heiko Carstens <hca@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 Kiryl Shutsemau <kas@kernel.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Dexuan Cui <decui@microsoft.com>, Andy Lutomirski <luto@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
 dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
 linaro-mm-sig@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
 linux-media@vger.kernel.org, linux-mm@kvack.org, kvmarm@lists.linux.dev,
 patches@lists.linux.dev
Subject: [PATCH v12 17/37] ptp: kvm: Allocate clock pairing buffer with
 alloc_cc_shared
Date: Wed, 16 Dec 2026 11:07:47 +0530
Message-ID: <20261216053807.127524-18-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use alloc_cc_shared() and free_cc_shared() to handle allocation, zeroing
and the shared/private transitions.

Keep the CC_ATTR_GUEST_MEM_ENCRYPT checks, so ordinary KVM guests
continue to use the static clock pairing buffer. A sharing failure now
returns -ENOMEM through the allocator rather than propagating the
transition error.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 drivers/ptp/ptp_kvm_x86.c | 23 +++++++----------------
 1 file changed, 7 insertions(+), 16 deletions(-)

diff --git a/drivers/ptp/ptp_kvm_x86.c b/drivers/ptp/ptp_kvm_x86.c
index 811758bd8b0d..27ac0617b55b 100644
--- a/drivers/ptp/ptp_kvm_x86.c
+++ b/drivers/ptp/ptp_kvm_x86.c
@@ -5,8 +5,11 @@
  * Copyright (C) 2017 Red Hat Inc.
  */
 
+#include <linux/cc_platform.h>
+#include <linux/cc_shared.h>
 #include <linux/device.h>
 #include <linux/kernel.h>
+#include <linux/pgtable.h>
 #include <asm/pvclock.h>
 #include <asm/kvmclock.h>
 #include <linux/module.h>
@@ -14,7 +17,6 @@
 #include <uapi/linux/kvm_para.h>
 #include <linux/ptp_clock_kernel.h>
 #include <linux/ptp_kvm.h>
-#include <linux/set_memory.h>
 
 static phys_addr_t clock_pair_gpa;
 static struct kvm_clock_pairing clock_pair_glbl;
@@ -22,24 +24,15 @@ static struct kvm_clock_pairing *clock_pair;
 
 int kvm_arch_ptp_init(void)
 {
-	struct page *p;
 	long ret;
 
 	if (!kvm_para_available())
 		return -EOPNOTSUPP;
 
 	if (cc_platform_has(CC_ATTR_GUEST_MEM_ENCRYPT)) {
-		p = alloc_page(GFP_KERNEL | __GFP_ZERO);
-		if (!p)
+		clock_pair = alloc_cc_shared(GFP_KERNEL, sizeof(*clock_pair));
+		if (!clock_pair)
 			return -ENOMEM;
-
-		clock_pair = page_address(p);
-		ret = set_memory_decrypted((unsigned long)clock_pair, 1);
-		if (ret) {
-			/* The page may be left shared, so leak it. */
-			clock_pair = NULL;
-			goto nofree;
-		}
 	} else {
 		clock_pair = &clock_pair_glbl;
 	}
@@ -61,16 +54,14 @@ int kvm_arch_ptp_init(void)
 
 err:
 	kvm_arch_ptp_exit();
-nofree:
 	return ret;
 }
 
 void kvm_arch_ptp_exit(void)
 {
 	if (cc_platform_has(CC_ATTR_GUEST_MEM_ENCRYPT)) {
-		/* Leak the page if it cannot be made private again. */
-		if (!WARN_ON(set_memory_encrypted((unsigned long)clock_pair, 1)))
-			free_page((unsigned long)clock_pair);
+		free_cc_shared(clock_pair);
+
 		clock_pair = NULL;
 	}
 }
-- 
2.43.0

