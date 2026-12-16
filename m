Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CFCD606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:04:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pfiBCsi3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C7D56112D78;
	Thu, 17 Dec 2026 08:04:40 +0000 (UTC)
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com
 [209.85.215.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2627B10E2FC
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 18:11:57 +0000 (UTC)
Received: by mail-pg1-f177.google.com with SMTP id
 41be03b00d2f7-cd60c5da24cso1482682a12.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:11:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797444717; x=1798049517; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=wVUJcXdFCASIixozb5wwxpQHMr6jBrxQ25ArEpW3RTM=;
 b=pfiBCsi3dTl60n5jXvH/FEOb1Eieuj6E9gdKixWT8rTdKxfK6LUqz+RfqMIR250Yby
 R/YSetw3ldbWsMguE7pktzHV2N6b5ny1G4j0rJ5WyDf9lMoonKBj5xbFn+kb8TzuDuUW
 nnyheJcGUtFccxFOjaLeJCpPvvqAxzMPvuwhMSgIZLhHWx8AUtbsEvYeTcGP0syV2Nos
 xgIyfvhSox7Tln5gq1Ne0BDEVD36PoZ7TrA+1iTm3cQpsxBZIxL/XLyGtTb0W2gKbb7I
 JQKJquDcTKYPpqg3p/G3iqOjGH/28pgjqtzZwfsF4b/3eYOEW8T/EvN9KW4mR0Kmj8v8
 +bMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797444717; x=1798049517;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wVUJcXdFCASIixozb5wwxpQHMr6jBrxQ25ArEpW3RTM=;
 b=qdNrzuj01EzNaiBSqQ1FaxmUsws1tofgeHWgv774q8jkKKBu+VqnztdPlk4ZG6+gUW
 Cf+j/jyluO/XscU3iZ9ds4+tU/f0U3gyuZB5bdthWbQ9vSEMZLs+iqkZlClRWHiPxSPg
 /2C0BAlPs8sFZRCm9DDGKBxtXdLZ27XdFIko5FOigJm237qclirfCg0M1kPSYX9NQtH+
 AfxNcRNcoxggbHfjxrJuuHiwKNP6axXu3rme1qa5kbOsZNxFaCn9e4Z6FnsumdjI7Lfw
 lLj142uCTTkiXqRC/I/byXlGeeHTXaut16fuMtMbstJZg+EopPI2V0YeRhUh+OEDqe+f
 nmYw==
X-Forwarded-Encrypted: i=1;
 AL+hErFqzLJ54713+kFT7uYTL0jfui0Wtbg2/kOFM7Q06+wtJuEdb7naTccT7seBgmTkXOB17GuyizrguAo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGWsQsLNdyEJSIPg0vT4z2w2uQQ5N5/1d643q57rhpu86Dz3gxg
 TmYsCPpfWMZKHtgDSqXQxXLsghvL4pYkm7/2x2MhyCz0ls3z7NUSINPU
X-Gm-Gg: AZFdTZft1FpRQixGjOfFXIcG0mX7OddYKRpji+BqTAPiJx6yjwIiQrjfgtzMnu8y/fp
 iLi+X3W4pRpsOZ4e3tzB55xmwpuYHMQt+3GlooLf2l9FcwmaxiRO0+cHA3DTSNxWM5uaqvX9mWd
 LG/g11Z2xLrDlR+yQ2dX+hBI5qCAJJBJ6caoc9NQigAl6r1wtz/kFjDcYVPzVA1tq0THvLIYxt3
 xJ72rHSHd2Z5HsMs7XIFLvbfPflFm9dSzKB74SEn+FMjB7dFtbjTv2f1ZoCfvuxbFRRV34Oa6F2
 o/VZax5JzdNGj/zEqNeHW03mcVvRJtLY9Zpvacn2eKKvMpOac1+ET3UAYRcB1d/zF2sMaEgrRW5
 /XD3nXR2V2rEj2SS3Y52CII0cpcCEOUSUUSrsMctsxrERzbEMzefX7XfN83TDhASFLPF5jO5XEA
 Z+7FdWrCed3gUbJD739QXIrrfH3Bp4DDrQiscOzrBmdoMAzLUsTzZuckSoONo8bnr7G68EW4YXn
 6ozEC4XoDGHZ+KAwWTK7RFjxMgCQjV9dDorwXZOgmUXZqJyyFzabuVLXMwrUWZ0zdqp5iV1YAZs
 j0XnDKPZpSOSyAJ11/y9djs73hQXjIG6n/srVdAYRwUwT5av
X-Received: by 2002:a17:90b:1c07:b0:3b5:c67f:1aad with SMTP id
 98e67ed59e1d1-3b94c96d77bmr2798874a91.21.1797444716492; 
 Wed, 16 Dec 2026 10:11:56 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:25cd::3c4:16])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9352ef7e7sm11611360a91.13.2026.12.16.10.11.45
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 10:11:56 -0800 (PST)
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
Subject: [PATCH v3] mm/gup: check write access in memfd_pin_folios()
Date: Thu, 17 Dec 2026 02:11:36 +0800
Message-ID: <20261216181137.9736-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:04:22 +0000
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

memfd_pin_folios() pins the folios of a shmem or hugetlbfs file without
checking that its caller may write to them. udmabuf and a writable
IOMMU_IOAS_MAP_FILE both let the pinned folios be written, yet neither
checks that the file is open for writing, and iommufd ignores the write
seals.

Treat every pin as a write and apply the checks of a new shared writable
mapping: EACCES if the file is not open for reading and writing or is
append-only, EPERM if it is sealed against writing. i_mmap_writable
stays raised for the duration of the call, so F_SEAL_WRITE cannot be
added before the folios are pinned. After that, memfd_add_seals() sees
the pins.

udmabuf exports a dma-buf that its importers may write, and already
refuses write-sealed memfds. For iommufd, a read-only
IOMMU_IOAS_MAP_FILE of a file that is not open for writing, is
append-only or is write-sealed now fails too.

memfd_luo_preserve_folios() does not use memfd_pin_folios(). It takes
its own references to hand the contents to the next kernel and never
writes through them.

Yiming Qian and Keenan Dong reported the iommufd case and sent a fix
there, where Jason Gunthorpe asked for the check to live in
memfd_pin_folios(). David Hildenbrand and Christian König asked for
every pin to count as a write.

The udmabuf case was found with the AI coding assistant Claude, which
was also used to write the patch and this text.

Fixes: fbb0de795078 ("Add udmabuf misc device")
Fixes: f4986a72d6e4 ("iommufd: Add IOMMU_IOAS_MAP_FILE")
Reported-by: Yiming Qian <yimingqian591@gmail.com>
Closes: https://ratatoskr.run/linux-iommu/2026/06/17098367/t
Reported-by: Keenan Dong <keenanat2000@gmail.com>
Closes: https://ratatoskr.run/linux-iommu/2026/06/17098367/t
Suggested-by: Jason Gunthorpe <jgg@nvidia.com>
Suggested-by: David Hildenbrand <david@kernel.org>
Suggested-by: Christian König <christian.koenig@amd.com>
Cc: stable@vger.kernel.org # 6.11.x
Signed-off-by: Ding Feng <dingf3ng@gmail.com>
---
v3:
- no flag: every pin is checked as a write, so udmabuf, iommufd and
  include/linux/mm.h are unchanged (Christian, David)
- EACCES for an append-only file (Sashiko) and, as in do_mmap(), for a
  file not open for reading
- argument checks run first (Sashiko)
- v2: https://lore.kernel.org/all/20261215142008.23424-1-dingf3ng@gmail.com/
- v1: https://lore.kernel.org/all/20261213005548.9685-1-dingf3ng@gmail.com/

Jason, this means a read-only IOMMU_IOAS_MAP_FILE fails for a file that
is not open for writing, is append-only or is write-sealed. QEMU's
iommufd backend maps every shared, fd-backed RAM block with
IOMMU_IOAS_MAP_FILE, readable only for read-only sections, so a guest
with memory-backend-file,share=on,readonly=on on tmpfs or hugetlbfs
would fail to map its devices. If that has to keep working, I'll bring
back v2's flag.

Based on next-20261211 and tested in QEMU. The udmabuf and iommufd
selftests give the same results with and without the patch: udmabuf
passes tests 1 to 5 and stops in the hugetlb test, and iommufd passes
236 tests, every file mapping test among them, and fails 5
(area_auto_iova in four variants and reserved_overflow).

I have more tests, which I can send privately. udmabuf refuses a file
not open for reading, a file not open for writing and an append-only
memfd with EACCES. iommufd refuses a read-only file with EACCES and a
file sealed with F_SEAL_FUTURE_WRITE or F_SEAL_WRITE with EPERM, and
F_SEAL_WRITE fails with EBUSY while a mapping pins the file. All pass
with the patch. Without it, the udmabuf cases and the read-only iommufd
case fail.

The check runs at pin time, so on an IOAS without a domain
IOMMU_IOAS_MAP_FILE still succeeds for a read-only file, and the error
comes when a domain is attached. An error from the ioctl itself would
need a separate check in iommufd.

Kernels before v6.11 have no memfd_pin_folios(), so udmabuf needs a
different fix there.

 mm/gup.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/mm/gup.c b/mm/gup.c
index ace9e68..6b920da 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -3598,6 +3598,24 @@ bool file_is_memfd_compatible(struct file *file)
 }
 EXPORT_SYMBOL_GPL(file_is_memfd_compatible);
 
+/*
+ * Applies the access and seal checks of a new shared writable mapping of
+ * @memfd. On success, i_mmap_writable is raised, so F_SEAL_WRITE cannot be
+ * added until the caller lowers it with mapping_unmap_writable(). After that,
+ * memfd_add_seals() fails with -EBUSY while the folios stay pinned.
+ */
+static int memfd_pin_writable(struct file *memfd)
+{
+	int seals = memfd_get_seals(memfd);
+
+	if (!(memfd->f_mode & FMODE_READ) || !(memfd->f_mode & FMODE_WRITE) ||
+	    IS_APPEND(file_inode(memfd)))
+		return -EACCES;
+	if (seals > 0 && (seals & F_SEAL_FUTURE_WRITE))
+		return -EPERM;
+	return mapping_map_writable(memfd->f_mapping);
+}
+
 /**
  * memfd_pin_folios() - pin folios associated with a memfd
  * @memfd:      the memfd whose folios are to be pinned
@@ -3620,6 +3638,11 @@ EXPORT_SYMBOL_GPL(file_is_memfd_compatible);
  * would be controlled by the userspace. This behavior is effectively the
  * same as using FOLL_LONGTERM with other GUP APIs.
  *
+ * The folios are pinned for writing, so the rules of a new shared writable
+ * mapping apply: the call fails with -EACCES if @memfd is not open for reading
+ * and writing or is append-only, and with -EPERM if it is sealed against
+ * writing.
+ *
  * Returns number of folios pinned, which could be less than @max_folios
  * as it depends on the folio sizes that cover the range [start, end].
  * If no folios were pinned, it returns -errno.
@@ -3648,6 +3671,10 @@ long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 	if (end >= i_size_read(file_inode(memfd)))
 		return -EINVAL;
 
+	ret = memfd_pin_writable(memfd);
+	if (ret)
+		return ret;
+
 	if (is_file_hugepages(memfd)) {
 		h = hstate_file(memfd);
 		pgshift = huge_page_shift(h);
@@ -3746,10 +3773,12 @@ long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 	} while (ret == -EAGAIN);
 
 	memalloc_pin_restore(flags);
+	mapping_unmap_writable(memfd->f_mapping);
 	return ret ? ret : nr_folios;
 err:
 	memalloc_pin_restore(flags);
 	unpin_folios(folios, nr_folios);
+	mapping_unmap_writable(memfd->f_mapping);
 
 	return ret;
 }
-- 
2.56.1

