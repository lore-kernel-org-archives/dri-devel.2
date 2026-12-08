Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71850606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:47:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=5qa+0rpV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A9FBC10FC7C;
	Tue,  8 Dec 2026 15:45:05 +0000 (UTC)
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com
 [45.254.49.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C324110F8EE
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 10:18:23 +0000 (UTC)
Received: from localhost.localdomain (unknown [120.234.36.158])
 by smtp.qiye.163.com (Hmail) with ESMTP id 7026cce70;
 Tue, 8 Dec 2026 18:18:20 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Johan Hovold <johan@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 1/4] misc: fastrpc: reject zero-size and PAGE_ALIGN-overflow
 buffer allocations
Date: Tue,  8 Dec 2026 18:16:38 +0800
Message-ID: <20261208101641.11732-2-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208101641.11732-1-hujt25@mail2.sysu.edu.cn>
References: <20261208101641.11732-1-hujt25@mail2.sysu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2552950fe03a1kunmb286684215b71c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTkJDVklDSklCGkMdSkkaTVYeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUtVSUhPVUhNVUpOQ1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
 Y+
DKIM-Signature: a=rsa-sha256;
 b=5qa+0rpVwRoC18YtbqQv4BDxbd1mz0H76MHPwme+gmGKenhUka8dQk3fwnnvZiFbPvCjjSKwxkSCFKVAQmXoN/OXULwn4v7yeYaMdduBfzfYVWr4+GcsOYIhL9tepW3buoLkGoS8lwH+LbXeh9FJC7sHO/xPDtfKwaOW+BedzHY=;
 c=relaxed/relaxed; s=default; d=mail2.sysu.edu.cn; v=1; 
 bh=BU5i0Yao81HyoN5ahXobpJYkU1CgEDLxM8kWGSUnspw=;
 h=date:mime-version:subject:message-id:from;
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

__fastrpc_buf_alloc() passes a user-controlled u64 size straight into
dma_alloc_coherent() without checking for zero or PAGE_ALIGN()
wraparound (and on 32-bit builds, truncation to size_t). Callers such
as fastrpc_req_mmap() (FASTRPC_IOCTL_MMAP) and fastrpc_dmabuf_alloc()
(FASTRPC_IOCTL_ALLOC_DMA_BUFF) forward unvalidated user sizes directly
into this path.

On IOMMU-backed FastRPC devices, dma_alloc_coherent(dev, 0, ...) or a
size that wraps PAGE_ALIGN() to 0 enters __iommu_dma_alloc_noncontiguous()
with count == 0, causing __iommu_dma_alloc_pages() to return
ZERO_SIZE_PTR (0x10) and triggering a deterministic kernel NULL pointer
dereference in sg_alloc_append_table_from_pages().

Validate that size is non-zero and will not overflow PAGE_ALIGN() or
size_t in __fastrpc_buf_alloc(), returning -EINVAL otherwise.

Fixes: c68cfb718c8f ("misc: fastrpc: Add support for context Invoke method")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/misc/fastrpc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index adc6f85..fb25cb0 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -8,6 +8,7 @@
 #include <linux/dma-mapping.h>
 #include <linux/dma-resv.h>
 #include <linux/idr.h>
+#include <linux/limits.h>
 #include <linux/list.h>
 #include <linux/miscdevice.h>
 #include <linux/module.h>
@@ -480,6 +481,9 @@ static int __fastrpc_buf_alloc(struct fastrpc_user *fl, struct device *dev,
 {
 	struct fastrpc_buf *buf;
 
+	if (!size || size > SIZE_MAX - PAGE_SIZE + 1)
+		return -EINVAL;
+
 	buf = kzalloc_obj(*buf);
 	if (!buf)
 		return -ENOMEM;
-- 
2.34.1

