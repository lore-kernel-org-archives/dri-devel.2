Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4522C606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 23:45:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L6sQ2zAc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A1BED10F11C;
	Thu, 17 Dec 2026 23:45:49 +0000 (UTC)
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F028B10EFB7
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 23:45:42 +0000 (UTC)
Received: by mail-dl1-f71.google.com with SMTP id
 a92af1059eb24-1b5d5f5190fso627283c88.1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 15:45:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797551142; x=1798155942;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OF8/0qc+SeQqsqU1lCSX3URD0Hw+b61NetdAj9dMbbU=;
 b=L6sQ2zAcnReLObYE1WNTVhCbPDCFpyaYFxUYIGkclQO4N8JvXtw0nhuvoQPh6FMtHd
 NDByyin9TdCMdkqHWAhlzHjcYXpMOxQ7HSjwjl+Wzin25aOIujJRJ5bVnXrHC7y5p1Kg
 rg0cYp+3u6/I1XtUMQCTs4CXyIC7xvbzQRvPj+FcFbwrk9CkmaNvzXgoACYvgTUNOgJ/
 ZcxcqRh2Y7iXVdG4vnDu8WoEKhobRwJw8X0OxCS3ZL05/qZxGeIEt1c/gkR+1ml2aXkU
 hskfmc1TB/qZvfCI5PxzA1jvskLoyCnwEx6GhNtuu6CiGh/o6txkBKg+zlzI80dVAyBp
 jaCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797551142; x=1798155942;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OF8/0qc+SeQqsqU1lCSX3URD0Hw+b61NetdAj9dMbbU=;
 b=YnnHFrCxAXuwE/F8aUc4v6DRzlIEiGHwHLaZeY4/bwBNsszWabxvQoGcpDVVcV4iOW
 /gf/Mq4phs0kub7/gwE9rkOLu7blpZesMKzaitMRRyAihzM4sswiLp23cz6ET8PFol+y
 ZT/64JN3XcLjQ1InWqkv3uTtselC3nB+kR2qotIEAIL4glgcNYMjgE4rQ8vGC6RJv+I8
 Af+PQI0sy7HtaQWewd0XXkAZltFLkpIyVOae6fktgHZ0ab55Azy38i4LSLLu8P4W8zSL
 qW+QehlMgTm46fzySfkWvPwCeu7nZ/9zAj1/Yh/7FwwHh5L7WMHDsrkDjg5g3pNxDr5u
 ACMQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGfZlvlltNsyY3SVobwakX27mCUZfQCW7s4O1Z/o8Ql5I+DN+oAmKUU/oLhoSEEkUIumLzKaoBpJME=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGSzN/EGu0E9ASj9ZcH8iv7ZB8oPs8us7Ov9vSL3veO3tDsUBll
 ZVihV61gUFa76h9UtDHYGTRd3TqhN0ScCymY5kIVn98GetcsWiTMq5LbwS1XfaOVMNomN4zAYkS
 0cFADTghO7vJX2g==
X-Received: from dlbqw30-n1.prod.google.com
 ([2002:a05:701a:815e:10b0:1bd:8a3e:f72a])
 (user=cmllamas job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:cc9c:10b0:1b6:2f33:5344 with SMTP id
 a92af1059eb24-1be9a489ee8mr206030c88.30.1797551141910; 
 Thu, 17 Dec 2026 15:45:41 -0800 (PST)
Date: Thu, 17 Dec 2026 23:45:36 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217234536.2274583-1-cmllamas@google.com>
Subject: [PATCH] dma-buf: system_heap: unmap with DMA_ATTR_CC_SHARED
From: Carlos Llamas <cmllamas@google.com>
To: Sumit Semwal <sumit.semwal@linaro.org>, 
 "=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, 
 Jiri Pirko <jiri@resnulli.us>, Marek Szyprowski <m.szyprowski@samsung.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, "T.J. Mercier" <tjmercier@google.com>
Cc: kernel-team@android.com, linux-kernel@vger.kernel.org, 
 Carlos Llamas <cmllamas@google.com>, Leon Romanovsky <leon@kernel.org>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>,
 Brian Starkey <Brian.Starkey@arm.com>, John Stultz <jstultz@google.com>, 
 "open list:DMA-BUF HEAPS FRAMEWORK" <linux-media@vger.kernel.org>, 
 "open list:DMA-BUF HEAPS FRAMEWORK" <dri-devel@lists.freedesktop.org>, 
 "moderated list:DMA-BUF HEAPS FRAMEWORK" <linaro-mm-sig@lists.linaro.org>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In system_heap_map_dma_buf() the cc_shared buffers are mapped with flag
DMA_ATTR_CC_SHARED but system_heap_unmap_dma_buf() unmaps these without
attribute flags. The DMA API expects the flags to match as explained in
commit a34bd60bdaeb ("dma-debug: Ensure mappings are created and
released with matching attributes") so pass DMA_ATTR_CC_SHARED to unmap
as well to silence any "device driver frees DMA memory with different
attributes" warnings reported with CONFIG_DMA_API_DEBUG.

Cc: Jiri Pirko <jiri@resnulli.us>
Cc: Leon Romanovsky <leon@kernel.org>
Fixes: 78b30c50a7ac ("dma-buf: heaps: system: add system_cc_shared heap for explicitly shared memory")
Signed-off-by: Carlos Llamas <cmllamas@google.com>
---
 drivers/dma-buf/heaps/system_heap.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/dma-buf/heaps/system_heap.c b/drivers/dma-buf/heaps/system_heap.c
index c8959eadc71d..0690a85625aa 100644
--- a/drivers/dma-buf/heaps/system_heap.c
+++ b/drivers/dma-buf/heaps/system_heap.c
@@ -178,9 +178,11 @@ static void system_heap_unmap_dma_buf(struct dma_buf_attachment *attachment,
 				      enum dma_data_direction direction)
 {
 	struct dma_heap_attachment *a = attachment->priv;
+	unsigned long attrs;
 
 	a->mapped = false;
-	dma_unmap_sgtable(attachment->dev, table, direction, 0);
+	attrs = cc_shared_buffer(a) ? DMA_ATTR_CC_SHARED : 0;
+	dma_unmap_sgtable(attachment->dev, table, direction, attrs);
 }
 
 static int system_heap_dma_buf_begin_cpu_access(struct dma_buf *dmabuf,
-- 
2.98.0.rc1.299.g237ac43ce3-goog

