Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 565F2606A321
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:34:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MkFaC01v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6C473112553;
	Wed, 16 Dec 2026 08:34:38 +0000 (UTC)
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com
 [209.85.210.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 08CB310E983
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 14:20:23 +0000 (UTC)
Received: by mail-pf1-f178.google.com with SMTP id
 d2e1a72fcca58-8e647b688a3so724700b3a.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 06:20:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797344422; x=1797949222; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=4Qf+hP8VVbJcok98KdDOif9cAt6MUBhH468/IX9R+0g=;
 b=MkFaC01vNm5Y1xKjOby856YTaIRTy/emH9JLOgj2jeAQRn/DpaZV1z8oVgmYrlvujr
 ULorckT1SmVwy9sP2IRsHAD35jcoaocYQO1Ib2KHAHe0VyVbNjfAcB9/M1sqhCV6JwX5
 Sq0gvSRk5sjiZL3KNi6gj61KPsMPdy9AuhtYv02MLJLnixCaVD0skULYyXcLN85VMk38
 d/egqJVXuzHm6tTEUWJqwj8bIxg7rOLpDggb6iwx3UvbQQGih2+VRJg408nS9b1lineR
 GRK3SX4BWCznQ+aSKGzJbQ+ZxVgzqw+OpzNv7YtOedYGPuYKGRmYEk/LhRrVYU3A3dBR
 i1IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797344422; x=1797949222;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4Qf+hP8VVbJcok98KdDOif9cAt6MUBhH468/IX9R+0g=;
 b=XjUAWYg4A6BCsza90uRb3Q/uPD/8L/KtpoHoQRwV77sfusk2r/+AMlih8mtO5zX8F9
 5eah6V9OQXtsFpcSy4JuUPsn2v2uQ2YY2Iz1X2Vpj9i9geWwrPhvaU3QTHas3LZmtHkx
 TKBI127qVKryNtCSv66j1RvzLQgfDtdCidh7vV6RI8uaO8j+7CCv8nN3k7visBFuXX1O
 b8hhEvHE3g6gnYIrLUyKbCZhRcacp4JGVDf099095nQZrQMBGg/8fe2rRnGnYqVbDm0r
 IbXSjAHpw3d5Cby9KET02D80iHBlejOx7Sm2pVcfXALG3El1JikPBoxuJoGdgSH5h8tx
 t+gg==
X-Forwarded-Encrypted: i=1;
 AL+hErGIuJl5qjf05g88seryaB+npo/6EoLFxakAeLR9QXjksyTbv0ONrZbV3vMDSXaRVtFBMniFNnbqvaY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHTRjynhYp9iMQs3eAhC+40Ieo2/qs5mAds0MidwY91uKDgj/u5
 NMGuywsjUjXUjkgNe9IyTXx3s2hmzwDDLKSmyoYfPmoRM0R3a2FaB8YS
X-Gm-Gg: AZFdTZedyrbrjdOLndBabjE8MHj8y89qk+8Ap1NoJrDPULFMlWjOJVuI/tJr6u4FBKB
 Ub/+K8GFtQdksfF4lZD804LPXaE4r2rBb0fYjgx8o+z/gW2rQ5sj9bnxtB1fy3dTFom1h/2lLEO
 G6uKwVcfT4I0WJO3zY3n8P6yKWGamnmijvdy31UyRjfx7nWQjT7CtStQlIrynQd8NXnDua5JyX5
 MwhLItn3UwYYxTTI+RQh688wL/7NOeumMujl0xPr9cehlO4MbafynvXfTtjxe5HtKYIo8li20yb
 e1uAcx2gMYgxOnWDrrr404zibmWgyli/7u+UHsyfySX07yLKynLBViYQz4BtQdiXfBTs846Kk3a
 Sd0c2e09mCXYzpd3fNQY6VDZrHVXlkZpGOz9P1n6pgbdGtYRHaL//+pU1lkTmIrZNFeXykHmRLi
 4Zsvs/M9eT8IvdgOvmC0XzDCzwqlNsEHrcXeHv/gm90V9nGEFguA3ra+k2S80zOJCqeOm0xkRl5
 hipsl6mp1rQ+EeDrDfxJ3UO727Vfyx04d5pkGd9bZguVJUwO+QVwHbXd6n2fe/ngGgAqfhNcjxB
 uTyo+TILF5PYHGdvH055dr2SJNAk5nm5LQsvwzRfBulQddRQIJ8=
X-Received: by 2002:a17:90b:3ec8:b0:3ac:36c7:c144 with SMTP id
 98e67ed59e1d1-3b931cfded8mr1502508a91.28.1797344422039; 
 Tue, 15 Dec 2026 06:20:22 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:137d::1f1:1d1])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934dbba1asm4473302a91.15.2026.12.15.06.20.11
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 06:20:21 -0800 (PST)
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
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v2] mm/gup: check write access in memfd_pin_folios()
Date: Tue, 15 Dec 2026 22:20:06 +0800
Message-ID: <20261215142008.23424-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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

memfd_luo_preserve_folios() does not call memfd_pin_folios(). It takes its
own references to hand the contents to the next kernel, and nothing writes
to the file through them.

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
v2:
- memfd_pin_flags_t, a __bitwise type for the flag (David)
- the comment on MEMFD_PIN_WRITE says "may be written to" (David)
- the checks are in memfd_pin_writable(); the pinning code is unchanged,
  renamed to __memfd_pin_folios(), and memfd_pin_folios() wraps it. The
  kernel-doc moves down to the wrapper (David)
- the commit message says why memfd_luo needs no change (David)
- v1: https://lore.kernel.org/all/20261213005548.9685-1-dingf3ng@gmail.com/

Based on next-20261211. Tested in QEMU with the udmabuf and iommufd
selftests. With the selftests as they are, the results are the same with and
without the patch: udmabuf passes tests 1 to 5 and then stops in the hugetlb
test, and iommufd passes 236 tests, including all that map a file, and fails
5 (area_auto_iova in four variants and reserved_overflow).

I also have tests, which I can send to the maintainers privately. A read-only
file is refused with EACCES by udmabuf and, for a writable mapping, by
iommufd; iommufd still maps it readable. iommufd refuses a file with
F_SEAL_FUTURE_WRITE or F_SEAL_WRITE with EPERM for a writable mapping and maps
it readable, and F_SEAL_WRITE fails with EBUSY while a writable mapping pins
the file. All pass with the patch; without it, the read-only cases fail.

The check runs when the folios are pinned. From reading the code, an
IOMMU_IOAS_MAP_FILE on an IOAS without a domain still succeeds for a
read-only file, and the error comes when a domain is attached. If you prefer
the error in the ioctl, iommufd needs a check of its own as well.

Kernels before v6.11 have no memfd_pin_folios(), so udmabuf needs a
different patch there.

 drivers/dma-buf/udmabuf.c     |  3 +-
 drivers/iommu/iommufd/pages.c |  6 ++-
 include/linux/mm.h            |  8 ++-
 mm/gup.c                      | 98 ++++++++++++++++++++++++-----------
 4 files changed, 83 insertions(+), 32 deletions(-)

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
index 7187a3f..dff0f04 100644
--- a/drivers/iommu/iommufd/pages.c
+++ b/drivers/iommu/iommufd/pages.c
@@ -836,6 +836,10 @@ static long pin_memfd_pages(struct pfn_reader_user *user, unsigned long start,
 	struct page **upages = user->upages;
 	unsigned long end = start + (npages << PAGE_SHIFT) - 1;
 	long nfolios = user->ufolios_len / sizeof(*user->ufolios);
+	memfd_pin_flags_t flags = 0;
+
+	if (user->gup_flags & FOLL_WRITE)
+		flags |= MEMFD_PIN_WRITE;
 
 	/*
 	 * todo: memfd_pin_folios should return the last pinned offset so
@@ -843,7 +847,7 @@ static long pin_memfd_pages(struct pfn_reader_user *user, unsigned long start,
 	 * if upages == NULL.
 	 */
 	nfolios = memfd_pin_folios(user->file, start, end, user->ufolios,
-				   nfolios, &offset);
+				   nfolios, &offset, flags);
 	if (nfolios <= 0)
 		return nfolios;
 
diff --git a/include/linux/mm.h b/include/linux/mm.h
index f5c9519..c719aa3 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -3637,9 +3637,15 @@ long get_user_pages_unlocked(unsigned long start, unsigned long nr_pages,
 		    struct page **pages, unsigned int gup_flags);
 long pin_user_pages_unlocked(unsigned long start, unsigned long nr_pages,
 		    struct page **pages, unsigned int gup_flags);
+
+typedef unsigned int __bitwise memfd_pin_flags_t;
+
+/* The pinned folios may be written to. */
+#define MEMFD_PIN_WRITE		((__force memfd_pin_flags_t)(1 << 0))
+
 long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 		      struct folio **folios, unsigned int max_folios,
-		      pgoff_t *offset);
+		      pgoff_t *offset, memfd_pin_flags_t flags);
 bool file_is_memfd_compatible(struct file *file);
 int folio_add_pins(struct folio *folio, unsigned int pins);
 
diff --git a/mm/gup.c b/mm/gup.c
index ace9e68..1b98aa9 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -3598,35 +3598,9 @@ bool file_is_memfd_compatible(struct file *file)
 }
 EXPORT_SYMBOL_GPL(file_is_memfd_compatible);
 
-/**
- * memfd_pin_folios() - pin folios associated with a memfd
- * @memfd:      the memfd whose folios are to be pinned
- * @start:      the first memfd offset
- * @end:        the last memfd offset (inclusive)
- * @folios:     array that receives pointers to the folios pinned
- * @max_folios: maximum number of entries in @folios
- * @offset:     the offset into the first folio
- *
- * Attempt to pin folios associated with a memfd in the contiguous range
- * [start, end]. Given that a memfd is either backed by shmem or hugetlb,
- * the folios can either be found in the page cache or need to be allocated
- * if necessary. Once the folios are located, they are all pinned via
- * FOLL_PIN and @offset is populatedwith the offset into the first folio.
- * And, eventually, these pinned folios must be released either using
- * unpin_folios() or unpin_folio().
- *
- * It must be noted that the folios may be pinned for an indefinite amount
- * of time. And, in most cases, the duration of time they may stay pinned
- * would be controlled by the userspace. This behavior is effectively the
- * same as using FOLL_LONGTERM with other GUP APIs.
- *
- * Returns number of folios pinned, which could be less than @max_folios
- * as it depends on the folio sizes that cover the range [start, end].
- * If no folios were pinned, it returns -errno.
- */
-long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
-		      struct folio **folios, unsigned int max_folios,
-		      pgoff_t *offset)
+static long __memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
+			       struct folio **folios, unsigned int max_folios,
+			       pgoff_t *offset)
 {
 	unsigned int flags, nr_folios, nr_found;
 	unsigned int i, pgshift = PAGE_SHIFT;
@@ -3753,6 +3727,72 @@ err:
 
 	return ret;
 }
+
+/*
+ * Checks what a new shared writable mapping of @memfd would check. On success,
+ * i_mmap_writable is raised, so F_SEAL_WRITE cannot be added until the caller
+ * lowers it with mapping_unmap_writable(). Once the folios are pinned,
+ * memfd_add_seals() waits for the pins instead.
+ */
+static int memfd_pin_writable(struct file *memfd)
+{
+	int seals = memfd_get_seals(memfd);
+
+	if (!(memfd->f_mode & FMODE_WRITE))
+		return -EACCES;
+	if (seals > 0 && (seals & F_SEAL_FUTURE_WRITE))
+		return -EPERM;
+	return mapping_map_writable(memfd->f_mapping);
+}
+
+/**
+ * memfd_pin_folios() - pin folios associated with a memfd
+ * @memfd:      the memfd whose folios are to be pinned
+ * @start:      the first memfd offset
+ * @end:        the last memfd offset (inclusive)
+ * @folios:     array that receives pointers to the folios pinned
+ * @max_folios: maximum number of entries in @folios
+ * @offset:     the offset into the first folio
+ * @flags:      MEMFD_PIN_WRITE if the folios may be written to, or 0
+ *
+ * Attempt to pin folios associated with a memfd in the contiguous range
+ * [start, end]. Given that a memfd is either backed by shmem or hugetlb,
+ * the folios can either be found in the page cache or need to be allocated
+ * if necessary. Once the folios are located, they are all pinned via
+ * FOLL_PIN and @offset is populatedwith the offset into the first folio.
+ * And, eventually, these pinned folios must be released either using
+ * unpin_folios() or unpin_folio().
+ *
+ * It must be noted that the folios may be pinned for an indefinite amount
+ * of time. And, in most cases, the duration of time they may stay pinned
+ * would be controlled by the userspace. This behavior is effectively the
+ * same as using FOLL_LONGTERM with other GUP APIs.
+ *
+ * With MEMFD_PIN_WRITE, the rules of a new shared writable mapping apply:
+ * @memfd must be open for writing (-EACCES) and must not be sealed against
+ * writing (-EPERM).
+ *
+ * Returns number of folios pinned, which could be less than @max_folios
+ * as it depends on the folio sizes that cover the range [start, end].
+ * If no folios were pinned, it returns -errno.
+ */
+long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
+		      struct folio **folios, unsigned int max_folios,
+		      pgoff_t *offset, memfd_pin_flags_t flags)
+{
+	long ret;
+
+	if (!(flags & MEMFD_PIN_WRITE))
+		return __memfd_pin_folios(memfd, start, end, folios, max_folios,
+					  offset);
+
+	ret = memfd_pin_writable(memfd);
+	if (ret)
+		return ret;
+	ret = __memfd_pin_folios(memfd, start, end, folios, max_folios, offset);
+	mapping_unmap_writable(memfd->f_mapping);
+	return ret;
+}
 EXPORT_SYMBOL_GPL(memfd_pin_folios);
 
 /**
-- 
2.56.1

