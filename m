Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11FB9606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=tsPL5JD9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 348B810F299;
	Mon,  7 Dec 2026 12:02:55 +0000 (UTC)
Received: from out30-97.freemail.mail.aliyun.com
 (out30-97.freemail.mail.aliyun.com [115.124.30.97])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E438010F297
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 12:02:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linux.alibaba.com; s=default;
 t=1796644957; h=From:To:Subject:Date:Message-ID:MIME-Version;
 bh=2d+ulzjgu4ykjBhj2JbEXIbutyW/5fVZJHg8XWqNoOA=;
 b=tsPL5JD9UdNDN4gjWkUN5DgGU1tlgA5/QCBONOyyrfTASBlVqQIK0BDpuR6cKfy2ZR0xMoKXL/LPgND7XwFVl1q/g5vvmEUg1qrGjL8l2LEfva8Dh/SJgWSrHfclp405RE2J/wj/eb7bZF7Wrnekhd+aqwk2Ovu6xyWLCn1rrhA=
X-Alimail-AntiSpam: AC=PASS; BC=-1|-1; BR=01201311R741e4; CH=green; DM=||false|;
 DS=||; FP=0|-1|-1|-1|0|-1|-1|-1; HT=maildocker-contentspam033037033178;
 MF=guanghuifeng@linux.alibaba.com; NM=1; PH=DS; RN=29; SR=0;
 TI=SMTPD_---0XGVptvZ_1796644652; 
Received: from
 VM20241011-104.tbsite.net(mailfrom:guanghuifeng@linux.alibaba.com
 fp:SMTPD_---0XGVptvZ_1796644652 cluster:ay36) by smtp.aliyun-inc.com;
 Mon, 07 Dec 2026 19:57:32 +0800
From: Guanghui Feng <guanghuifeng@linux.alibaba.com>
To: guanghuifeng@linux.alibaba.com
Cc: adrian.larumbe@collabora.com, airlied@gmail.com, alex@shazbot.org,
 alikernel-developer@linux.alibaba.com, baolu.lu@linux.intel.com,
 boris.brezillon@collabora.com, dri-devel@lists.freedesktop.org,
 dwmw2@infradead.org, iommu@lists.linux.dev, jgg@ziepe.ca, joro@8bytes.org,
 kevin.tian@intel.com, kvm@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 liviu.dudau@arm.com, maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 oliver.yang@linux.alibaba.com, robh@kernel.org, robin.murphy@arm.com,
 shiyu.zsq@linux.alibaba.com, steven.price@arm.com,
 suravee.suthikulpanit@amd.com, tzimmermann@suse.de,
 wei.guo.simon@linux.alibaba.com, will@kernel.org, xlpang@linux.alibaba.com
Subject: [PATCH v4 01/33] iommu: introduce iova_to_phys_length in
 iommu_domain_ops
Date: Mon,  7 Dec 2026 19:56:19 +0800
Message-ID: <20261207115651.989223-2-guanghuifeng@linux.alibaba.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the iova_to_phys_length callback to struct iommu_domain_ops
alongside the existing iova_to_phys. The new callback translates the
range starting at @iova and ending at @last_iova (inclusive) and
returns both the physical address and the length of the physically
contiguous mapping in a single page table walk:

- The returned physical address corresponds to @iova, including any
  offset of @iova within its mapping granularity, or PHYS_ADDR_MAX if
  there is no translation.
- When @mapped_length is non-NULL it is set to the number of bytes
  starting at @iova that map physically contiguously, up to the first
  physical discontiguity or @last_iova, whichever comes first. When
  @mapped_length is NULL the accumulation is skipped and only a single
  entry is translated.
- Drivers that cannot accumulate internally may report the length of
  only the entry translating @iova, the core code continues to
  accumulate on top of that.

Add the iommu_iova_range_len() helper that computes the length of an
inclusive [@iova, @last_iova] range, saturating at SIZE_MAX so that a
range spanning the whole address space cannot wrap around to 0 on
32 bit where size_t is narrower than dma_addr_t.

Add the iommu_iova_to_phys_length() core function that:
- Checks ops->iova_to_phys_length first (preferred path) and falls
  back to ops->iova_to_phys with a PAGE_SIZE length for unmigrated
  drivers, so all the non-iommupt paths get the accumulation for free.
- Accumulates across entries in the core until a physical
  discontiguity or @last_iova is reached, so a caller of this function
  always gets a maximal contiguous physical range as efficiently as
  possible.
- Returns a non-zero length for identity domains, the whole requested
  range is inherently contiguous.
- Determines validity of the domain through the domain ops instead of
  special-casing the domain type.
- Calls cond_resched() in the accumulation loop to prevent soft lockup
  or scheduler warnings when scanning large IOVA ranges. All callers
  (vfio holding iommu->lock mutex, iommufd holding pages->mutex) are
  in sleepable context, so cond_resched() is safe.

A zero mapped_length from a driver is a bug: it cannot make forward
progress, so iommu_iova_to_phys_length() emits WARN_ON_ONCE() and
fails the translation, returning PHYS_ADDR_MAX with *mapped_length
left at the 0 it was cleared to on entry. Guessing a PAGE_SIZE step
instead would silently report a contiguity the driver never claimed.
Non-zero lengths smaller than PAGE_SIZE are legitimate for
non-aligned iova (e.g. iova at the last byte of a 4K page).

iommu_iova_to_phys() is rewritten as a direct exported function that
checks identity domain and ops->iova_to_phys_length without going
through the full iommu_iova_to_phys_length() path, avoiding
unnecessary overhead on the DMA sync hot path while converting
PHYS_ADDR_MAX back to 0 to preserve the historical return convention.

On failure, *mapped_length is always set to 0 so that the output
parameter is defined on all paths.

This enables callers like VFIO to efficiently traverse the IOVA space
by the actual mapping granularity instead of fixed PAGE_SIZE steps.

Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
---
 drivers/iommu/iommu.c | 155 ++++++++++++++++++++++++++++++++++++++++--
 include/linux/iommu.h |  55 +++++++++++++++
 2 files changed, 205 insertions(+), 5 deletions(-)

diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
index b486b8bbd1fc..1d3570a77328 100644
--- a/drivers/iommu/iommu.c
+++ b/drivers/iommu/iommu.c
@@ -2544,15 +2544,160 @@ void iommu_detach_group(struct iommu_domain *domain, struct iommu_group *group)
 }
 EXPORT_SYMBOL_GPL(iommu_detach_group);
 
-phys_addr_t iommu_iova_to_phys(struct iommu_domain *domain, dma_addr_t iova)
+/**
+ * iommu_iova_to_phys_length - Translate an IOVA range to a physical address
+ * @domain: IOMMU domain to query
+ * @iova: IO virtual address to translate
+ * @last_iova: Last IO virtual address of the range to translate (inclusive).
+ *             Must be >= @iova; violating this is a caller bug and triggers
+ *             WARN_ON_ONCE().
+ * @mapped_length: Output parameter for the contiguously mapped length.
+ *                 May be %NULL to request translation without length
+ *                 accumulation.
+ *
+ * Translate @iova within @domain and return the physical address it maps to,
+ * including any offset of @iova within its mapping granularity, together with
+ * the length of the physically contiguous mapping starting at @iova.
+ *
+ * When @mapped_length is non-NULL it is set to the number of bytes starting
+ * at @iova that map physically contiguously, up to the first physical
+ * discontiguity or @last_iova, whichever comes first. Callers stepping
+ * through the IOVA space by the returned length will visit every mapping
+ * exactly once, using the actual mapping granularity instead of fixed
+ * PAGE_SIZE steps. When @mapped_length is NULL the accumulation is skipped
+ * and only a single entry is translated.
+ *
+ * Drivers that cannot accumulate internally may report the length of only
+ * the entry translating @iova, this function continues to accumulate across
+ * entries on top of that, so the result is always a maximal contiguous
+ * physical range. For identity mappings the full requested range is
+ * inherently contiguous.
+ *
+ * Validity of the domain is determined through the domain ops, a domain
+ * without translation ops is simply untranslated.
+ *
+ * Return: The physical address corresponding to @iova, or PHYS_ADDR_MAX if
+ * the translation fails. On failure, @mapped_length is set to 0 and
+ * PHYS_ADDR_MAX is returned.
+ *
+ * Implementations must return a non-zero @mapped_length on success; a zero
+ * length is treated as a driver bug and the translation is failed.
+ */
+phys_addr_t iommu_iova_to_phys_length(struct iommu_domain *domain,
+				      dma_addr_t iova, dma_addr_t last_iova,
+				      size_t *mapped_length)
 {
-	if (domain->type == IOMMU_DOMAIN_IDENTITY)
+	size_t range_len, len;
+	phys_addr_t phys;
+
+	if (mapped_length)
+		*mapped_length = 0;
+
+	if (WARN_ON_ONCE(iova > last_iova))
+		return PHYS_ADDR_MAX;
+
+	/*
+	 * size_t can be narrower than dma_addr_t on 32 bit, the helper
+	 * clamps the length of the inclusive range to SIZE_MAX so that a
+	 * full 2^32 range does not compute as 0.
+	 */
+	range_len = iommu_iova_range_len(iova, last_iova);
+
+	if (domain->type == IOMMU_DOMAIN_IDENTITY) {
+		if (mapped_length)
+			*mapped_length = range_len;
 		return iova;
+	}
 
-	if (domain->type == IOMMU_DOMAIN_BLOCKED)
-		return 0;
+	if (domain->ops->iova_to_phys_length) {
+		size_t raw_len = 0;
+
+		phys = domain->ops->iova_to_phys_length(domain, iova,
+							last_iova,
+							mapped_length ? &raw_len :
+								NULL);
+		if (phys == PHYS_ADDR_MAX)
+			return PHYS_ADDR_MAX;
+		if (!mapped_length)
+			return phys;
+		/*
+		 * Commit the length only after success: the callback may
+		 * have written a non-zero length before failing, the
+		 * public interface guarantees *mapped_length is 0 on
+		 * failure.
+		 */
+		len = raw_len;
+	} else if (domain->ops->iova_to_phys) {
+		/* Legacy drivers can only translate a single entry */
+		phys = domain->ops->iova_to_phys(domain, iova);
+		if (!phys)
+			return PHYS_ADDR_MAX;
+		len = PAGE_SIZE;
+		if (mapped_length)
+			*mapped_length = len;
+		else
+			return phys;
+	} else {
+		return PHYS_ADDR_MAX;
+	}
 
-	return domain->ops->iova_to_phys(domain, iova);
+	if (WARN_ON_ONCE(!len))
+		return PHYS_ADDR_MAX;
+
+	/*
+	 * Keep extending the range while the physical addresses stay
+	 * contiguous, so that the caller gets a maximal contiguous physical
+	 * range as efficiently as possible.
+	 */
+	while (len < range_len) {
+		phys_addr_t next_phys;
+		size_t next_len = 0;
+		dma_addr_t next_iova = iova + len;
+
+		if (domain->ops->iova_to_phys_length) {
+			next_phys = domain->ops->iova_to_phys_length(domain,
+								     next_iova,
+								     last_iova,
+								     &next_len);
+			if (next_phys == PHYS_ADDR_MAX)
+				break;
+		} else {
+			next_phys = domain->ops->iova_to_phys(domain,
+							     next_iova);
+			if (!next_phys)
+				break;
+			next_len = PAGE_SIZE;
+		}
+
+		if (phys > PHYS_ADDR_MAX - len || next_phys != phys + len)
+			break;
+
+		if (WARN_ON_ONCE(!next_len))
+			break;
+
+		len += min(next_len, range_len - len);
+
+		cond_resched();
+	}
+
+	*mapped_length = min(len, range_len);
+	return phys;
+}
+EXPORT_SYMBOL_GPL(iommu_iova_to_phys_length);
+
+phys_addr_t iommu_iova_to_phys(struct iommu_domain *domain, dma_addr_t iova)
+{
+	phys_addr_t phys;
+
+	if (domain->type == IOMMU_DOMAIN_IDENTITY)
+		return iova;
+	if (domain->ops->iova_to_phys_length) {
+		phys = domain->ops->iova_to_phys_length(domain, iova, iova, NULL);
+		return (phys == PHYS_ADDR_MAX) ? 0 : phys;
+	}
+	if (domain->ops->iova_to_phys)
+		return domain->ops->iova_to_phys(domain, iova);
+	return 0;
 }
 EXPORT_SYMBOL_GPL(iommu_iova_to_phys);
 
diff --git a/include/linux/iommu.h b/include/linux/iommu.h
index ef5043752a36..1cc4b6a905fb 100644
--- a/include/linux/iommu.h
+++ b/include/linux/iommu.h
@@ -12,6 +12,7 @@
 #include <linux/types.h>
 #include <linux/errno.h>
 #include <linux/err.h>
+#include <linux/limits.h>
 #include <linux/of.h>
 #include <linux/iova_bitmap.h>
 #include <uapi/linux/iommufd.h>
@@ -778,6 +779,22 @@ struct iommu_ops {
  *                         op for the remainder. The driver data structure must
  *                         be defined in include/uapi/linux/iommufd.h
  * @iova_to_phys: translate iova to physical address
+ * @iova_to_phys_length: translate the iova range starting at @iova and ending
+ *                       at @last_iova (inclusive) to a physical address, and
+ *                       optionally report the contiguously mapped length.
+ *                       Returns the physical address corresponding to @iova,
+ *                       including any offset of @iova within its mapping
+ *                       granularity, or PHYS_ADDR_MAX if the translation
+ *                       fails. When @mapped_length is non-NULL it is set to
+ *                       the number of bytes starting at @iova that map
+ *                       physically contiguously, up to the first physical
+ *                       discontiguity or @last_iova, whichever comes first.
+ *                       When @mapped_length is NULL the accumulation is
+ *                       skipped and only a single entry is translated.
+ *                       Drivers that cannot accumulate internally may report
+ *                       the length of only the entry translating @iova, the
+ *                       IOMMU core code continues to accumulate on top of
+ *                       that.
  * @enforce_cache_coherency: Prevent any kind of DMA from bypassing IOMMU_CACHE,
  *                           including no-snoop TLPs on PCIe or other platform
  *                           specific mechanisms.
@@ -807,6 +824,10 @@ struct iommu_domain_ops {
 
 	phys_addr_t (*iova_to_phys)(struct iommu_domain *domain,
 				    dma_addr_t iova);
+	phys_addr_t (*iova_to_phys_length)(struct iommu_domain *domain,
+					   dma_addr_t iova,
+					   dma_addr_t last_iova,
+					   size_t *mapped_length);
 
 	bool (*enforce_cache_coherency)(struct iommu_domain *domain);
 	int (*set_pgtable_quirks)(struct iommu_domain *domain,
@@ -959,6 +980,26 @@ extern ssize_t iommu_map_sg(struct iommu_domain *domain, unsigned long iova,
 			    struct scatterlist *sg, unsigned int nents,
 			    int prot, gfp_t gfp);
 extern phys_addr_t iommu_iova_to_phys(struct iommu_domain *domain, dma_addr_t iova);
+extern phys_addr_t iommu_iova_to_phys_length(struct iommu_domain *domain,
+					     dma_addr_t iova,
+					     dma_addr_t last_iova,
+					     size_t *mapped_length);
+
+/**
+ * iommu_iova_range_len() - Compute the length of an inclusive IOVA range
+ * @iova: First IOVA of the range
+ * @last_iova: Last IOVA (inclusive), must be >= @iova
+ *
+ * Returns the number of bytes in [iova, last_iova], saturating at SIZE_MAX
+ * to avoid wraparound when the range spans the entire address space.
+ */
+static inline size_t iommu_iova_range_len(dma_addr_t iova, dma_addr_t last_iova)
+{
+	dma_addr_t distance = last_iova - iova;
+
+	return distance >= (dma_addr_t)SIZE_MAX ? SIZE_MAX : (size_t)(distance + 1);
+}
+
 extern void iommu_set_fault_handler(struct iommu_domain *domain,
 			iommu_fault_handler_t handler, void *token);
 
@@ -1312,6 +1353,20 @@ static inline phys_addr_t iommu_iova_to_phys(struct iommu_domain *domain, dma_ad
 	return 0;
 }
 
+/*
+ * Note: iommu_iova_to_phys() returns 0 on failure (legacy);
+ * iommu_iova_to_phys_length() returns PHYS_ADDR_MAX (new API).
+ */
+
+static inline phys_addr_t
+iommu_iova_to_phys_length(struct iommu_domain *domain, dma_addr_t iova,
+			  dma_addr_t last_iova, size_t *mapped_length)
+{
+	if (mapped_length)
+		*mapped_length = 0;
+	return PHYS_ADDR_MAX;
+}
+
 static inline void iommu_set_fault_handler(struct iommu_domain *domain,
 				iommu_fault_handler_t handler, void *token)
 {
-- 
2.43.7

