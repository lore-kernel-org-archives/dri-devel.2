Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD66C606A327
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 05:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NfSZaCoL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2DF0510F488;
	Wed, 16 Dec 2026 05:43:00 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D96710F62C
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 05:42:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A0A0560D16;
 Wed, 16 Dec 2026 05:42:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 126D01F0156C;
 Wed, 16 Dec 2026 05:42:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797399772;
 bh=npQ5X00AIEWmZM8nWMFQpa2q39fnUNdAHxQD48jgONU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=NfSZaCoLLzGuMMLlbHH83Gecl+HAGy6P1vTuYrBCxMDv96joakX7n5AIRjZaD7uHC
 /4DFBVSdLKHCpMuT1++4E/NTTZxzOljs7PNxh1xnYN6U/cDTIKiVX11ufM7QNnNJeA
 +EaClfFj7kXyV2yKc/DRzQoaK8egw7nGGVyAMXLUzvzUk0FckWce5o3J8/CWL4aejj
 kQAT5vukGxb8IJ0rnBEPPXAD2cRM2/pfMsoMIrP4p3jJbsyAxQLYomWsEA24tGnQ/s
 AxSgzCcv59OuBl19czf4BI7q9SOssYcdtIXDGx3VKsT5n9hte2Fc3gINafFdbcdnwD
 kY218ar6M5gpg==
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
Subject: [PATCH v12 18/37] virt: sev-guest: Allocate certificate buffer with
 alloc_cc_shared
Date: Wed, 16 Dec 2026 11:07:48 +0530
Message-ID: <20261216053807.127524-19-aneesh.kumar@kernel.org>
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

Use alloc_cc_shared() and free_cc_shared() for the cert data buffer,
retaining GFP_KERNEL_ACCOUNT.

The allocator rounds the request up to a power-of-two page count and
retains the entire compound allocation until it is freed. Transition
failures now use the generic shared-allocation diagnostics instead of
snp_leak_pages() tracking. Allocation and sharing failures both return
-ENOMEM.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 drivers/virt/coco/sev-guest/sev-guest.c | 25 +++++--------------------
 1 file changed, 5 insertions(+), 20 deletions(-)

diff --git a/drivers/virt/coco/sev-guest/sev-guest.c b/drivers/virt/coco/sev-guest/sev-guest.c
index 5fade6cc1357..269e9a45c072 100644
--- a/drivers/virt/coco/sev-guest/sev-guest.c
+++ b/drivers/virt/coco/sev-guest/sev-guest.c
@@ -7,6 +7,7 @@
  * Author: Brijesh Singh <brijesh.singh@amd.com>
  */
 
+#include <linux/cc_shared.h>
 #include <linux/module.h>
 #include <linux/kernel.h>
 #include <linux/types.h>
@@ -14,7 +15,6 @@
 #include <linux/io.h>
 #include <linux/platform_device.h>
 #include <linux/miscdevice.h>
-#include <linux/set_memory.h>
 #include <linux/fs.h>
 #include <linux/tsm.h>
 #include <linux/psp-sev.h>
@@ -175,7 +175,6 @@ static int get_ext_report(struct snp_guest_dev *snp_dev, struct snp_guest_reques
 	struct snp_guest_req req = {};
 	int ret, npages = 0, resp_len;
 	sockptr_t certs_address;
-	u64 pfn;
 
 	if (sockptr_is_null(io->req_data) || sockptr_is_null(io->resp_data))
 		return -EINVAL;
@@ -210,19 +209,11 @@ static int get_ext_report(struct snp_guest_dev *snp_dev, struct snp_guest_reques
 	 * zeros to indicate that certificate data was not provided.
 	 */
 	npages = report_req->certs_len >> PAGE_SHIFT;
-	req.certs_data = alloc_pages_exact(npages << PAGE_SHIFT,
-					   GFP_KERNEL_ACCOUNT | __GFP_ZERO);
+	req.certs_data = alloc_cc_shared(GFP_KERNEL_ACCOUNT,
+					 report_req->certs_len);
 	if (!req.certs_data)
 		return -ENOMEM;
 
-	pfn = PHYS_PFN(virt_to_phys(req.certs_data));
-	ret = set_memory_decrypted((unsigned long)req.certs_data, npages);
-	if (ret) {
-		pr_err("failed to mark page shared, ret=%d\n", ret);
-		snp_leak_pages(pfn, npages);
-		return -EFAULT;
-	}
-
 cmd:
 	/*
 	 * The intermediate response buffer is used while decrypting the
@@ -272,14 +263,8 @@ static int get_ext_report(struct snp_guest_dev *snp_dev, struct snp_guest_reques
 e_free:
 	kfree(report_resp);
 e_free_data:
-	if (npages) {
-		if (set_memory_encrypted((unsigned long)req.certs_data, npages)) {
-			WARN_ONCE(ret, "failed to restore encryption mask (leak it)\n");
-			snp_leak_pages(pfn, npages);
-		} else {
-			free_pages_exact(req.certs_data, npages << PAGE_SHIFT);
-		}
-	}
+	free_cc_shared(req.certs_data);
+
 	return ret;
 }
 
-- 
2.43.0

