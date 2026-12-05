Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A477606A32F
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 15:16:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eTDOOTNz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C114E10ECC5;
	Sat,  5 Dec 2026 15:16:46 +0000 (UTC)
Received: from mta0.migadu.com (out-168.mta0.migadu.com [91.218.175.168])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1B64710ECC5
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 15:16:39 +0000 (UTC)
X-Envelope-To: dri-devel@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=j0rwb9srUT4rOB2+44gaUbASetHwwktZranJ8zH1Qwg=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796483798; v=1; x=1797088598;
 b=eTDOOTNznhQ7HRIqjnSQF2do8kvX9s7j5L6ficISXTs4QtGD/1pGgxZ6qtzCmqJNsKoRZN1H
 Rvsmw4KpCIHQWo78wTgxywpjdMHfLSt5lesKm86BOPiEDrdGrsh4rGjLLm8OQAL6ifLE7AcLteK
 9M7eCdZRU0WXO1Z0zk0wcSDg=
X-Envelope-To: dri-devel@lists.freedesktop.org
Received: by smtp.migadu.com with ESMTPS id fd8e9a6d093d4066;
 Sat, 05 Dec 2026 15:16:38 +0000
X-Mizu-Trace-ID: fd8e9a6d093d4066
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Sat, 05 Dec 2026 10:16:08 -0500
Subject: [PATCH v4 2/3] udmabuf: map huge page backed ranges with PMDs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-feat-udmabuf-huge-pfnmap-v4-2-c1e1a1d22e27@linux.dev>
References: <20261205-feat-udmabuf-huge-pfnmap-v4-0-c1e1a1d22e27@linux.dev>
In-Reply-To: <20261205-feat-udmabuf-huge-pfnmap-v4-0-c1e1a1d22e27@linux.dev>
To: Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Shuah Khan <shuah@kernel.org>
Cc: =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 "T.J. Mercier" <tjmercier@google.com>, Philip Yang <Philip.Yang@amd.com>, 
 linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linaro-mm-sig@lists.linaro.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>, 
 Natalie Vock <nat@pixelcluster.dev>
X-Mailer: b4 0.13.0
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QEMU and crosvm hand guest memory to the host renderer and display as
udmabufs for virtio-gpu blob resources. The guest memory is a memfd that
is often backed by 2 MiB huge pages, and the host process mmap()s the
dma-buf to access it with the CPU.

udmabuf maps every page with its own PTE: the first fault inserts a PFN
for each 4 KiB page of the whole VMA. Mapping and touching 4 GiB this way
takes over 200 ms and a million PTEs, although the memory behind it is
2048 huge pages.

Add a ->huge_fault() handler that maps a PMD-sized range with one PMD when
it is backed by an aligned run of contiguous PFNs, and falls back to PTEs
otherwise. Limit the pre-mapping on a fault to the PMD-sized range of the
fault, so that it stays within one page table and never covers a range that
is mapped with a PMD. Buffers backed by 4 KiB pages now take a fault for
each PMD-sized range rather than one for the whole VMA, about 1.5 us each,
or under 1 ms per GiB. The THP settings in sysfs don't apply to VM_PFNMAP
mappings, so only MADV_NOHUGEPAGE and PR_SET_THP_DISABLE stop the PMD
mappings.

This depends on the series "mm: fix races between huge and non-huge
faults in PFN mappings", which keeps a PTE fault that races with a PMD
fault on the same range, after THP was disabled, from hitting a
VM_BUG_ON or failing with VM_FAULT_OOM.

Mapping a udmabuf over a memfd filled with data and reading a byte of
each 4 KiB page through the mapping, base and patched kernels alternating
over 6 rounds of 5 runs (7 runs for shmem 4K), median of the per-round
medians and range in parentheses; nothp marks a task with
PR_SET_THP_DISABLE set:

  backing         size         before (ms)         after (ms)   change
  hugetlb         256M    12.7 (12.6-13.9)      0.9 (0.9-0.9)     -93%
  hugetlb           1G    50.5 (50.5-50.9)      3.7 (3.6-3.7)     -93%
  hugetlb           4G       201 (201-202)   13.8 (13.5-13.9)     -93%
  hugetlb           8G       402 (402-403)   26.8 (26.3-27.0)     -93%
  shmem THP         1G    50.6 (50.6-50.8)      3.7 (3.6-3.7)     -93%
  shmem THP         4G       201 (199-203)   13.7 (13.3-13.8)     -93%
  shmem 4K          1G    50.5 (50.0-50.6)   51.4 (51.2-52.1)      +2%
  shmem 4K nothp    1G    50.5 (50.2-50.7)   51.4 (51.1-51.5)      +2%
  shmem 4K          4G       202 (201-202)      204 (204-205)      +1%

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 drivers/dma-buf/udmabuf.c | 71 +++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 66 insertions(+), 5 deletions(-)

diff --git a/drivers/dma-buf/udmabuf.c b/drivers/dma-buf/udmabuf.c
index 018937435356e..60b16f8cd266f 100644
--- a/drivers/dma-buf/udmabuf.c
+++ b/drivers/dma-buf/udmabuf.c
@@ -44,12 +44,64 @@ struct udmabuf {
 	struct miscdevice *device;
 };
 
+#ifdef CONFIG_ARCH_SUPPORTS_PMD_PFNMAP
+/*
+ * Return whether the PMD-sized range of @vma at @addr is backed by one aligned
+ * run of contiguous PFNs, which can then be mapped with a single PMD.
+ */
+static bool udmabuf_pmd_mappable(struct vm_area_struct *vma, unsigned long addr,
+				 unsigned long *pfn)
+{
+	struct udmabuf *ubuf = vma->vm_private_data;
+	const pgoff_t nr = PMD_SIZE >> PAGE_SHIFT;
+	unsigned long first;
+	pgoff_t pgoff, i;
+
+	if (!IS_ALIGNED(addr, PMD_SIZE) || addr < vma->vm_start ||
+	    vma->vm_end - addr < PMD_SIZE)
+		return false;
+
+	pgoff = linear_page_index(vma, addr);
+	if (pgoff >= ubuf->pagecount || ubuf->pagecount - pgoff < nr)
+		return false;
+
+	first = page_to_pfn(ubuf->pages[pgoff]);
+	if (!IS_ALIGNED(first, nr))
+		return false;
+
+	for (i = 1; i < nr; i++) {
+		if (page_to_pfn(ubuf->pages[pgoff + i]) != first + i)
+			return false;
+	}
+
+	*pfn = first;
+	return true;
+}
+
+/*
+ * The THP settings in /sys/kernel/mm/transparent_hugepage/ don't apply to
+ * VM_PFNMAP mappings, so this is called even when THP is set to "never".
+ * Only MADV_NOHUGEPAGE or PR_SET_THP_DISABLE keep it from being called.
+ */
+static vm_fault_t udmabuf_vm_huge_fault(struct vm_fault *vmf,
+					unsigned int order)
+{
+	unsigned long pfn;
+
+	if (order != PMD_ORDER ||
+	    !udmabuf_pmd_mappable(vmf->vma, vmf->address & PMD_MASK, &pfn))
+		return VM_FAULT_FALLBACK;
+
+	return vmf_insert_pfn_pmd(vmf, pfn, vmf->flags & FAULT_FLAG_WRITE);
+}
+#endif
+
 static vm_fault_t udmabuf_vm_fault(struct vm_fault *vmf)
 {
 	struct vm_area_struct *vma = vmf->vma;
 	struct udmabuf *ubuf = vma->vm_private_data;
 	pgoff_t pgoff = vmf->pgoff;
-	unsigned long addr, pfn;
+	unsigned long addr, end, pfn;
 	vm_fault_t ret;
 
 	if (pgoff >= ubuf->pagecount)
@@ -61,11 +113,17 @@ static vm_fault_t udmabuf_vm_fault(struct vm_fault *vmf)
 	if (ret & VM_FAULT_ERROR)
 		return ret;
 
-	/* pre fault */
-	pgoff = vma->vm_pgoff;
-	addr = vma->vm_start;
+	/*
+	 * Pre-fault the rest of the PMD-sized range of the fault. Staying
+	 * within its page table keeps the walk off the ranges that
+	 * udmabuf_vm_huge_fault() maps with a PMD.
+	 */
+	addr = vmf->address & PMD_MASK;
+	end = min(vma->vm_end, addr + PMD_SIZE);
+	addr = max(vma->vm_start, addr);
+	pgoff = linear_page_index(vma, addr);
 
-	for (; addr < vma->vm_end; pgoff++, addr += PAGE_SIZE) {
+	for (; addr < end; pgoff++, addr += PAGE_SIZE) {
 		if (addr == vmf->address)
 			continue;
 
@@ -89,6 +147,9 @@ static vm_fault_t udmabuf_vm_fault(struct vm_fault *vmf)
 
 static const struct vm_operations_struct udmabuf_vm_ops = {
 	.fault = udmabuf_vm_fault,
+#ifdef CONFIG_ARCH_SUPPORTS_PMD_PFNMAP
+	.huge_fault = udmabuf_vm_huge_fault,
+#endif
 };
 
 static int mmap_udmabuf(struct dma_buf *buf, struct vm_area_struct *vma)

-- 
2.43.0

