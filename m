Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B575606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:23:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dtjrw+nt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6489710F872;
	Mon, 14 Dec 2026 17:23:41 +0000 (UTC)
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com
 [209.85.215.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 803C610EAEB
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 00:56:04 +0000 (UTC)
Received: by mail-pg1-f172.google.com with SMTP id
 41be03b00d2f7-cc4be0e5351so1604174a12.0
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 16:56:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797123364; x=1797728164; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=zsJbjHv8QmFmb3uv91fcryEK4uhSKLPjYNcrAnRb4vU=;
 b=dtjrw+ntS2ON572HE6WlVCYPoszM4pjpN8ASiw9KYWCI8erHKujM4ho+XNmyTAyYa0
 JMsTCdmBkdTSgzoTf730gIoGEPgFPV/272APnVUh6ll7l772ckfpByrYJN2FW1engWeu
 a9ClMWaqD4tGV3pwAFCXCdPj/M8lEdUprGsekUCz9aUPYDql2+dLpoTlXnyTRO/ZapQP
 nFrPHDh9ZHKdOiwdG7IIG4Tx1r/W0sNtyojMWWYTz9P+getATAnIr4JK/7ocHkJKqLvK
 T2vC/ecjq/oTymLi9nwF9SqAo1OAZW/8acV5QGhQMItT8/eC8+X1Y0s7/kOqgpJv/05q
 sYew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797123364; x=1797728164;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zsJbjHv8QmFmb3uv91fcryEK4uhSKLPjYNcrAnRb4vU=;
 b=wbvuLXemZZFgxmeG1DbRgosCcmOlInixt1gEv3fGgTGtlun/qUzCbtQPegEaXnqmHt
 PjV/0gPo5WZmo4Zg8gRn9Lr20Pk5v30LnG7IHCyqji25g6KybevTl0Y23ebyhDXoFuZ8
 ZIAiQbtt57k1V4LOszJ83geB+wgdHNfST5Oom0ZYo99AYOyPrBlPUXq5xYyG8Ja67kE5
 5Jwcfr6HspwXs+mH1A0HSxwmbcIsRDVNM63S8sRAQVf+AM/C/i5C/It5SYaW4ChttaxJ
 hzWsygqloVo4R9m2yf2CoBV7jsxZ7J3ww4ttL0CAKAJFYI45SipmRbYF6ke5lG7v2pH1
 vkug==
X-Forwarded-Encrypted: i=1;
 AL+hErGoSmDxzCwrxPh1bQurHUcGZnbiyBs4ASFrWYQF67GsiYT00iN4UZokAFlYFQMsWLsUEhVT3IBsC2A=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHujbX2SDcBxkpXXPOcUp+DMltY0HDTflFH8/O/rooe8Mi+m+CI
 Ba1rPsmfBFhH16kHGzTLmD2UWNOBa/6LcuhHvfsj6WJEZN+XKcCPGoxp
X-Gm-Gg: AZFdTZdLLGURpF8aqtT0BHCOZXvTBMM4SrLPknVyCtv9NaX98VgMXrQUccCHA0o6/GI
 pn6ZmcEB6VcebZFxCZpp0L8bSHDtGuLlGMv5qaJ4Sdu0kQCrEPl3luvyzsi5y5nWwB0xKjqqFhF
 W93IjTRuFXvmD/QHfcT7GzE790RzWC6tCHzFe+veKfeFQerWEmAvucFG9EwK2XQ8B4NazlmgRb4
 SHM/IJIaEP9ZR9rwcAjjWoNctXR/jjs8yMnkjJ/pihan6CTyRxnYDPYBOXC7ICOJoeKB2OsvbkM
 F91kXyCF1kL/OfsWt3eJOqF89jCHc5GCUco6539T18XkUgQTjT7C26IRJtZZ4uhkJ1bdTOUeKwO
 dm4r9UWyf7j+XtMrkw6dwTVTfntJdKLIOm/52iepTVkcT3HYZATnTWn7ETciem6noiKQ5Q+yOQK
 veDfdY4v8VWpEG7ytsm7I3IELjy0RuyTQH7ZlJkiaLzYhsNNi7RoSFJUY+DLap7SLneDtrzawDm
 CU5ArApbD4i1NHqaceM1cyfTzoX76IaUThFipU/GOduT9EjukdUVvivIOdk+iu3bEhRvAlw2JcM
 l6Bpc242NAtz0zXLpQuQRgIxBLLvnu9MGTFYSmHEe5GrYwtl
X-Received: by 2002:a17:90a:e70f:b0:3b0:9f53:e8a8 with SMTP id
 98e67ed59e1d1-3b8ea00e80dmr1651850a91.52.1797123363837; 
 Sat, 12 Dec 2026 16:56:03 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:18be::277:27])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf4d7b7dsm10377833a91.11.2026.12.12.16.55.52
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 12 Dec 2026 16:56:03 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
 David Hildenbrand <david@kernel.org>, Jason Gunthorpe <jgg@nvidia.com>
Cc: Yiming Qian <yimingqian591@gmail.com>,
 Keenan Dong <keenanat2000@gmail.com>, John Hubbard <jhubbard@nvidia.com>,
 Peter Xu <peterx@redhat.com>, "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, Kevin Tian <kevin.tian@intel.com>,
 Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, linux-mm@kvack.org,
 iommu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] mm/gup: check write access in memfd_pin_folios()
Date: Sun, 13 Dec 2026 08:55:48 +0800
Message-ID: <20261213005548.9685-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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

memfd_pin_folios() pins the folios of a shmem or hugetlbfs file, but does not
know whether its caller is going to write to them. udmabuf does, and so does
iommufd for a writable IOMMU_IOAS_MAP_FILE. Neither of them checks that the
file is open for writing, and iommufd does not check the write seals.

Add a flag, MEMFD_PIN_WRITE, for callers that write. With it, the rules of a
new shared writable mapping apply: the call fails with EACCES if the file is
not open for writing, and with EPERM if it is sealed against writing.

Raising i_mmap_writable during the call keeps F_SEAL_WRITE from being added
before the folios are pinned. After that, memfd_add_seals() sees the pins.

Both users now refuse a file that is open read-only. iommufd still accepts
one for a mapping that is only readable.

Yiming Qian and Keenan Dong reported this for iommufd and sent a fix there.
In that thread Jason Gunthorpe asked for the check to be in
memfd_pin_folios(), and David Hildenbrand suggested a flag for it.

The udmabuf part was found with the AI coding assistant Claude. Claude was
also used to write the patch and this text.

Fixes: fbb0de795078 ("Add udmabuf misc device")
Fixes: f4986a72d6e4 ("iommufd: Add IOMMU_IOAS_MAP_FILE")
Reported-by: Yiming Qian <yimingqian591@gmail.com>
Closes: https://ratatoskr.run/linux-iommu/2026/06/17098367/t
Reported-by: Keenan Dong <keenanat2000@gmail.com>
Closes: https://ratatoskr.run/linux-iommu/2026/06/17098367/t
Suggested-by: Jason Gunthorpe <jgg@nvidia.com>
Suggested-by: David Hildenbrand <david@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Ding Feng <dingf3ng@gmail.com>
---
Yiming, Keenan, are you still working on this? I did not find a v2. If you
have one, please ignore this patch.

Based on next-20261211. Tested in QEMU with the udmabuf and iommufd
selftests. The results are the same with and without the patch: udmabuf
passes tests 1 to 5 and then stops in the hugetlb test, and iommufd passes
236 tests, including all that map a file, and fails 5 (area_auto_iova in
four variants and reserved_overflow).

I also have a test case for each of the two, which check that a read-only
file is refused with EACCES. Both pass with the patch. I can send them to the
maintainers privately. The check for write seals in iommufd is not tested.

The check runs when the folios are pinned. From reading the code, an
IOMMU_IOAS_MAP_FILE on an IOAS without a domain still succeeds for a
read-only file, and the error comes when a domain is attached. If you prefer
the error in the ioctl, iommufd needs a check of its own as well.

Kernels before v6.11 have no memfd_pin_folios(), so udmabuf needs a
different patch there.

 drivers/dma-buf/udmabuf.c     |  3 ++-
 drivers/iommu/iommufd/pages.c |  6 +++++-
 include/linux/mm.h            |  6 +++++-
 mm/gup.c                      | 34 ++++++++++++++++++++++++++++++----
 4 files changed, 42 insertions(+), 7 deletions(-)

diff --git a/drivers/dma-buf/udmabuf.c b/drivers/dma-buf/udmabuf.c
index 0189374..b77ad3c 100644
--- a/drivers/dma-buf/udmabuf.c
+++ b/drivers/dma-buf/udmabuf.c
@@ -320,7 +320,8 @@ static long udmabuf_pin_folios(struct udmabuf *ubuf, struct file *memfd,
 
 	pgcnt = size >> PAGE_SHIFT;
 	end = start + (pgcnt << PAGE_SHIFT) - 1;
-	nr_folios = memfd_pin_folios(memfd, start, end, folios, pgcnt, &pgoff);
+	nr_folios = memfd_pin_folios(memfd, start, end, folios, pgcnt, &pgoff,
+				     MEMFD_PIN_WRITE);
 	if (nr_folios <= 0)
 		return nr_folios ? nr_folios : -EINVAL;
 
diff --git a/drivers/iommu/iommufd/pages.c b/drivers/iommu/iommufd/pages.c
index 7187a3f..096fc54 100644
--- a/drivers/iommu/iommufd/pages.c
+++ b/drivers/iommu/iommufd/pages.c
@@ -836,6 +836,10 @@ static long pin_memfd_pages(struct pfn_reader_user *user, unsigned long start,
 	struct page **upages = user->upages;
 	unsigned long end = start + (npages << PAGE_SHIFT) - 1;
 	long nfolios = user->ufolios_len / sizeof(*user->ufolios);
+	unsigned int pin_flags = 0;
+
+	if (user->gup_flags & FOLL_WRITE)
+		pin_flags |= MEMFD_PIN_WRITE;
 
 	/*
 	 * todo: memfd_pin_folios should return the last pinned offset so
@@ -843,7 +847,7 @@ static long pin_memfd_pages(struct pfn_reader_user *user, unsigned long start,
 	 * if upages == NULL.
 	 */
 	nfolios = memfd_pin_folios(user->file, start, end, user->ufolios,
-				   nfolios, &offset);
+				   nfolios, &offset, pin_flags);
 	if (nfolios <= 0)
 		return nfolios;
 
diff --git a/include/linux/mm.h b/include/linux/mm.h
index f5c9519..b4323c8 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -3637,9 +3637,13 @@ long get_user_pages_unlocked(unsigned long start, unsigned long nr_pages,
 		    struct page **pages, unsigned int gup_flags);
 long pin_user_pages_unlocked(unsigned long start, unsigned long nr_pages,
 		    struct page **pages, unsigned int gup_flags);
+
+/* memfd_pin_folios(): the folios will be written to through the pins */
+#define MEMFD_PIN_WRITE		0x1
+
 long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 		      struct folio **folios, unsigned int max_folios,
-		      pgoff_t *offset);
+		      pgoff_t *offset, unsigned int pin_flags);
 bool file_is_memfd_compatible(struct file *file);
 int folio_add_pins(struct folio *folio, unsigned int pins);
 
diff --git a/mm/gup.c b/mm/gup.c
index ace9e68..2b73e8e 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -3606,6 +3606,7 @@ EXPORT_SYMBOL_GPL(file_is_memfd_compatible);
  * @folios:     array that receives pointers to the folios pinned
  * @max_folios: maximum number of entries in @folios
  * @offset:     the offset into the first folio
+ * @pin_flags:  MEMFD_PIN_WRITE if the folios will be written to, or 0
  *
  * Attempt to pin folios associated with a memfd in the contiguous range
  * [start, end]. Given that a memfd is either backed by shmem or hugetlb,
@@ -3620,13 +3621,17 @@ EXPORT_SYMBOL_GPL(file_is_memfd_compatible);
  * would be controlled by the userspace. This behavior is effectively the
  * same as using FOLL_LONGTERM with other GUP APIs.
  *
+ * With MEMFD_PIN_WRITE, the rules of a new shared writable mapping apply:
+ * @memfd must be open for writing (-EACCES) and must not be sealed against
+ * writing (-EPERM).
+ *
  * Returns number of folios pinned, which could be less than @max_folios
  * as it depends on the folio sizes that cover the range [start, end].
  * If no folios were pinned, it returns -errno.
  */
 long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 		      struct folio **folios, unsigned int max_folios,
-		      pgoff_t *offset)
+		      pgoff_t *offset, unsigned int pin_flags)
 {
 	unsigned int flags, nr_folios, nr_found;
 	unsigned int i, pgshift = PAGE_SHIFT;
@@ -3648,6 +3653,23 @@ long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 	if (end >= i_size_read(file_inode(memfd)))
 		return -EINVAL;
 
+	if (pin_flags & MEMFD_PIN_WRITE) {
+		int seals = memfd_get_seals(memfd);
+
+		if (!(memfd->f_mode & FMODE_WRITE))
+			return -EACCES;
+		if (seals > 0 && (seals & F_SEAL_FUTURE_WRITE))
+			return -EPERM;
+		/*
+		 * Fails if F_SEAL_WRITE is set, and keeps it from being added
+		 * until the folios are pinned. From then on memfd_add_seals()
+		 * sees the pins.
+		 */
+		ret = mapping_map_writable(memfd->f_mapping);
+		if (ret)
+			return ret;
+	}
+
 	if (is_file_hugepages(memfd)) {
 		h = hstate_file(memfd);
 		pgshift = huge_page_shift(h);
@@ -3745,11 +3767,15 @@ long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 		ret = check_and_migrate_movable_folios(nr_folios, folios);
 	} while (ret == -EAGAIN);
 
-	memalloc_pin_restore(flags);
-	return ret ? ret : nr_folios;
+	if (!ret)
+		ret = nr_folios;
+	goto out;
 err:
-	memalloc_pin_restore(flags);
 	unpin_folios(folios, nr_folios);
+out:
+	memalloc_pin_restore(flags);
+	if (pin_flags & MEMFD_PIN_WRITE)
+		mapping_unmap_writable(memfd->f_mapping);
 
 	return ret;
 }
-- 
2.56.1

