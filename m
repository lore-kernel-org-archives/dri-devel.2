Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49FD5606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:33:21 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A925A10E4AE;
	Fri, 25 Dec 2026 09:33:17 +0000 (UTC)
X-Greylist: delayed 605 seconds by postgrey-1.36 at gabe;
 Thu, 24 Dec 2026 02:24:48 UTC
Received: from mail.linx-info.com (mail.linx-info.com [114.247.232.78])
 by gabe.freedesktop.org (Postfix) with ESMTP id 58DBA10E779
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 02:24:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by mail.linx-info.com (Postfix) with ESMTP id D93E43211E9;
 Thu, 24 Dec 2026 10:14:40 +0800 (CST)
Received: from mail.linx-info.com ([127.0.0.1])
 by localhost (mail.linx-info.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id 23Pyz28d-SmG; Thu, 24 Dec 2026 10:14:40 +0800 (CST)
Received: from mail.linx-info.com (mail.linx-info.com [172.31.255.7])
 by mail.linx-info.com (Postfix) with ESMTPSA id BB117320E2E;
 Thu, 24 Dec 2026 10:14:40 +0800 (CST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 10:14:40 +0800
From: zhangting <dev03303@linx-info.com>
To: Sumit Semwal <sumits@kernel.org>, =?UTF-8?Q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>
Cc: Benjamin Gaignard <benjamin.gaignard@collabora.com>, Brian Starkey
 <Brian.Starkey@arm.com>, John Stultz <jstultz@google.com>, "T.J. Mercier"
 <tjmercier@google.com>, linux-media@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org
Subject: [PATCH] dma-buf: dma-heap: validate full ioctl command
Message-ID: <2168f42a0cb844b9f71d09741cf3a964@linx-info.com>
X-Sender: dev03303@linx-info.com
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:33:16 +0000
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dma_heap_ioctl() dispatches commands using only _IOC_NR(ucmd) and does
not check the remaining command bits. A _IOW command with the same
number and size as DMA_HEAP_IOCTL_ALLOC is therefore accepted, but
out_size is derived from ucmd and becomes zero. copy_to_user() then
succeeds without copying the allocated fd number back to userspace,
while the fd is still installed in the caller's fd table. Each call
leaks one fd and one dma-buf reference.

Reject commands that do not exactly match the kernel command with
-ENOTTY before performing any allocation.

Fixes: c02a81fba74f ("dma-buf: Add dma-buf heaps framework")
Signed-off-by: zhangting <dev03303@linx-info.com>
---
The issue was reproduced on Arch Linux (kernel 7.3.9-arch1-1) and
openEuler. This patch applies on current mainline, which already
includes commit 30d0aff2c65a ("dma-buf: dma-heap: don't publish fd
before copy_to_user() succeeds"). Kernels without that commit should
backport it together with this change.

Reproducer summary:
- open("/dev/dma_heap/system", O_RDWR)
- call ioctl(heap_fd, _IOW('H', 0, struct dma_heap_allocation_data), &a)
   with a.len = 4096 and the other fields zero
- each call returns 0 with a.fd still zero, while /proc/self/fd shows 
one
   additional fd whose link points to /dmabuf
- repeating the ioctl leaks one fd and one dma-buf reference per call

A minimal reproducer is:

         struct dma_heap_allocation_data a = { .len = 4096 };
         #define DMA_HEAP_IOCTL_ALLOC_IOW \
                 _IOW('H', 0, struct dma_heap_allocation_data)

         ret = ioctl(heap_fd, DMA_HEAP_IOCTL_ALLOC_IOW, &a);

  drivers/dma-buf/dma-heap.c | 3 +++
  1 file changed, 3 insertions(+)

diff --git a/drivers/dma-buf/dma-heap.c b/drivers/dma-buf/dma-heap.c
index 8a6c2b6e0cc60..90ac19bcf19a5 100644
--- a/drivers/dma-buf/dma-heap.c
+++ b/drivers/dma-buf/dma-heap.c
@@ -134,6 +134,9 @@ static long dma_heap_ioctl(struct file *file, 
unsigned int ucmd,
         /* Get the kernel ioctl cmd that matches */
         kcmd = dma_heap_ioctl_cmds[nr];

+       if (ucmd != kcmd)
+               return -ENOTTY;
+
         /* Figure out the delta between user cmd size and kernel cmd 
size */
         drv_size = _IOC_SIZE(kcmd);
         out_size = _IOC_SIZE(ucmd);
