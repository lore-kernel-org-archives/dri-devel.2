Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE4A606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:44:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=fo+c1JkO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BAEE010FC0A;
	Tue,  8 Dec 2026 15:44:01 +0000 (UTC)
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com
 [45.254.49.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9173710FA96
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 13:29:19 +0000 (UTC)
Received: from localhost.localdomain (unknown [120.234.36.158])
 by smtp.qiye.163.com (Hmail) with ESMTP id 702b4362e;
 Tue, 8 Dec 2026 21:29:16 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Johan Hovold <johan@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH v2 1/4] misc: fastrpc: reject zero-size and
 PAGE_ALIGN-overflow buffer allocations
Date: Tue,  8 Dec 2026 21:29:04 +0800
Message-ID: <20261208132907.25686-2-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208132907.25686-1-hujt25@mail2.sysu.edu.cn>
References: <20261208132907.25686-1-hujt25@mail2.sysu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa255d81eec03a1kunmcb9b9216115d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGENIVh9KTxoZQ0oeHxlCGFYeHw
 5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUtVSUhPVUhNVUpOQ1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
 Y+
DKIM-Signature: a=rsa-sha256;
 b=fo+c1JkO9YLLAxHj6g5P/NfADqMiWhF3BAFbDmZTIoVa6b7vWrzNDYog82GtalJSFotPdKsNSJ27LQcHVt/xDLr7B5pM9zE4kWAn2OXlX+yWnXb0UdtuUfXIOSBUxIO/LBI12LxjDPWl7fwnNAuFBd9R3OKrgJIO9WddqQy/3eg=;
 s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1; 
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

