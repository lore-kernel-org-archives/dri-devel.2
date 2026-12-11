Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAEBF606A325
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:29:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wAr8ppP+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D79D10E9C4;
	Fri, 11 Dec 2026 15:29:33 +0000 (UTC)
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com
 [209.85.214.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0519011348B
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 15:29:27 +0000 (UTC)
Received: by mail-pl1-f181.google.com with SMTP id
 d9443c01a7336-2f45de3b78eso3351095ad.2
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 07:29:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797002966; x=1797607766; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=7ysBYnh3rSVMIjW2Hnkyz+1pJG8OYROA4rF+I6RNLJY=;
 b=wAr8ppP+h1pYeoUorY6jsukRu9dwKkctvENFZmN9CKVPsdGIP0D8LPrRV5l/H8iIwo
 r5Z9Wzit1mLWVx9MQc+2X+65VUqoGT4SKwJ3s9QWrpkX478honGX3UeTguY11w5DXI2J
 WCKytLTUIDKY62RA5nF2oKlaiFMyt6q2HKfUzrxV8QvofXH/fEfFWLlpLVMEP3KXFLmp
 8MYGIsdvvUOwEjcA4V3ooYvbaJf6zk+ruLtKuNyjliarBVF43p08gmzBmmZC3EPiRNny
 mZE1yKbZKcO6m2pJKh+gzzNQ+n6BPYNFLk+XLnWkNyZ/RRPmIWRDsdSAwwF/vMjCHr9z
 4yAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797002966; x=1797607766;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7ysBYnh3rSVMIjW2Hnkyz+1pJG8OYROA4rF+I6RNLJY=;
 b=doVcFEpYwWQuH2E7Y0t0t+jslRB3C2dCCwS6V0yOMFfFZZf/mnSOjooPr1cH5+fZ0T
 MikyD82OLriIsyH12HUTMJzWJeJPrBUJ1MBK26VB28fh9+mK5amlLikuviiYexwU2LUm
 IgVT9eD+oFSRzN8IFG2RxaE48urfiUMqFhJ9/p0SQr/MFAECQQxDEGRsX/eRUd238/cp
 swVbAUtQI/DZ4FvstQo82P8S3GfA3/4yMrCTqLN26Nz85Nuj0EaCneYhat7oeDzlFxNC
 eyrvrOH5qZH4vid3vsP9qbAZ0VmSX9q1XHzXJmvCWtE5P/Xnohi4F04C2MLucU/uPNDS
 5O3Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGgMhyMY4gXwaZN1gvmF0ZMn4m2aQLOYqtW+C6XNauAJAGZtTYmOkwnDU4pFA9jE+hFBUm+wL6kI4M=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH/8kvu2AzJ+84hUxwqMe1OO4yAxo0KUyp0Hkr6UhE64V/YLv+H
 +4ZMStDXLiG4iNSCyLph7hBpQa7rb0eh5oaS+0SLEf5QSpSC76IogHHl
X-Gm-Gg: AZFdTZcUWMdwdFRfYXjwC/SMQ7A3qiOPMh2ivIFoOIAU2W+21pR0XYLEs7kI9L06mL1
 V+h8pkEI0k23Cwiswu/t4noTSWsYriWlZoAtRqd2IAw60/5H3xHZMVNciMWbi1lOvOuTeXZBoe3
 K7DtTfFmfV8jsu/Tt7B8VDPclPmzTUbhCJfzJ604ch2X0DvtyBMVwCoGHPQt0bE8TTJiR40cGEh
 eQXdw9kAzfFjRMUTRzwXVcTQ2UpcG954Li4JOn0DjBGseowPbjWZCi+gAYz7DJgzfDWZ08NQOK0
 9Z7QamEwyBzA89InjRz2Lblbn92lHbU3AxBH/PgvWSCjhZAfQwtzWKbAhvFUHIKq6nZXHbg36/t
 tg3P3bW87TdgN7swa+lkaGviSaHalhzUxNihLYZBlcqVQKxA7CnBESbKV/KKcvrRDw5gCpFcKTg
 6/B5MuTllog23L436B/xv721/QOz7McqXGxYGM0eULPEJHvWMiGFib5deG8DlOfyVE2DI/D1Zaf
 oAPYTsCNE7IP1l3zbR6S1tvlWeuTNRr+gDf7Y89PuAnC9BTy54VXpleTxks1sVwsA8+RjoTacTY
 V+kviOGvDGz3D+zHWBmRP4hkfg==
X-Received: by 2002:a17:902:d2c2:b0:2ef:d8ce:83e6 with SMTP id
 d9443c01a7336-2f47b4caec2mr52412965ad.0.1797002966250; 
 Fri, 11 Dec 2026 07:29:26 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f47d9a1d23sm21109695ad.43.2026.12.11.07.29.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 07:29:25 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Konstantin Sinyuk <ksinyuk@kernel.org>, Koby Elbaz <elbaz.koby@gmail.com>
Cc: Oded Gabbay <ogabbay@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Li Sheng <wirsbf@gmail.com>
Subject: [PATCH] accel/habanalabs: reject oversized VMA in hl_hw_block_mmap()
Date: Fri, 11 Dec 2026 23:29:21 +0800
Message-ID: <20261211152921.3704854-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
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

hl_hw_block_mmap() truncates both vma->vm_pgoff (up to 33 bits after
HL_MMAP_OFFSET_VALUE_GET()) and (vma->vm_end - vma->vm_start) when
assigning them to u32 block_id and block_size. On 64-bit kernels, a
MAP_SHARED mmap() request of size (1ULL << 32) + hw_block_size passes
the exact-size check in gaudi2_block_mmap(), which passes the truncated
u32 block_size to remap_pfn_range() (mapping PTEs only for the first
block_size bytes) while establishing an oversized VMA spanning
(1ULL << 32) + hw_block_size with vma->vm_private_data = lnode and
lnode->mapped_size = block_size.

A subsequent partial munmap() calls hw_block_vm_close(), where
lnode->mapped_size - (vma->vm_end - vma->vm_start) becomes <= 0,
freeing lnode and dropping a context reference via hl_ctx_put() while
the remaining split VMA still retains vma->vm_private_data pointing to
the freed lnode, leading to a slab use-after-free, double list_del(),
and ctx reference underflow when closed.

Reject vma->vm_pgoff > U32_MAX and (vma->vm_end - vma->vm_start) > U32_MAX
with -EINVAL before modifying vma->vm_pgoff or truncating to u32.

Fixes: d00697fbe13c ("habanalabs: add new mem ioctl op for mapping hw blocks")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
 drivers/accel/habanalabs/common/memory.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/accel/habanalabs/common/memory.c b/drivers/accel/habanalabs/common/memory.c
index 361cff577..e6b77f454 100644
--- a/drivers/accel/habanalabs/common/memory.c
+++ b/drivers/accel/habanalabs/common/memory.c
@@ -1462,9 +1462,14 @@ int hl_hw_block_mmap(struct hl_fpriv *hpriv, struct vm_area_struct *vma)
 	struct hl_vm_hw_block_list_node *lnode;
 	struct hl_device *hdev = hpriv->hdev;
 	struct hl_ctx *ctx = hpriv->ctx;
+	unsigned long vma_size;
 	u32 block_id, block_size;
 	int rc;
 
+	vma_size = vma->vm_end - vma->vm_start;
+	if (vma->vm_pgoff > U32_MAX || vma_size > U32_MAX)
+		return -EINVAL;
+
 	/* We use the page offset to hold the block id and thus we need to clear
 	 * it before doing the mmap itself
 	 */
@@ -1472,7 +1477,7 @@ int hl_hw_block_mmap(struct hl_fpriv *hpriv, struct vm_area_struct *vma)
 	vma->vm_pgoff = 0;
 
 	/* Driver only allows mapping of a complete HW block */
-	block_size = vma->vm_end - vma->vm_start;
+	block_size = vma_size;
 
 	if (!access_ok((void __user *) (uintptr_t) vma->vm_start, block_size)) {
 		dev_err(hdev->dev,
-- 
2.56.1

