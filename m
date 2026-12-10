Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C5D2606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 22:19:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DdokuBHx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B282A10E0CA;
	Thu, 10 Dec 2026 22:19:43 +0000 (UTC)
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com
 [74.125.82.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A843410E0CA
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 22:19:34 +0000 (UTC)
Received: by mail-dy1-f172.google.com with SMTP id
 5a478bee46e88-389c0b3ede3so15623eec.2
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 14:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796941174; x=1797545974; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=yYAzbyxUm3uji0WsdZooVdyj7Yz6FzLLDJ/8fUCfotU=;
 b=DdokuBHxp7QhK+FcYqvc9/lQ+AhgKPRmfTa5nzLf8mfxJ12FbzrBEO2YFlWIXaZR7H
 EvyilhlNTZZE9b/BjRyArQXrc0bvqUcYzPeQb4CSFBc9wDLK9iqn6AWE9twn4jSCEwd9
 p/C8lhEbrr+3k9TU0m9Z46fOEzzuKXSbUE3EqSWmGMlrgi6eDOlwmzajW/aEEWqmI3EF
 9TsTMQ7zr95CIzDiyFhaDxiOEOPpOK9OKiiddvUEwe8hvNSEuoOkoNlOgYqvj/Jot2/D
 09uX4zIEzmdwlVsntkKby1sUzYP+IeYSNByuVB6/gtJwyaelSfSEJpNQT7NFbG9K1Wc2
 rQoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796941174; x=1797545974;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yYAzbyxUm3uji0WsdZooVdyj7Yz6FzLLDJ/8fUCfotU=;
 b=l+KAHrJRCDmmR3lVWwaRzEftchaCg6pJpSyXgYHctMpa49VGiQinjw8jZhcCuqu7o0
 ZZui/pWF7OQxc1WgqTY005qCzFApOck+znM8qbTj6SXs7orQaDH1tq6kTm1UrfGujhUY
 SK+E5v3BJXvTAZF5RerFxbodnErE8RLXq+ws1cfuoMj32jJkI8xfcyMMQFI1gDtio6DN
 HlErzvbIkHYSN3kUoYCEGFDoPHg4OVV6xtLkSwecMvaKYR6KZHw1pemdICaNkoI3354l
 4JEZ+l6c+RX8sgWydy0RXLQE833O3PV/0e2B95efWZgMwaX8aawUISQVc2+YtI1ixbwW
 KWXQ==
X-Gm-Message-State: AB4q+uFwxLI/AgSGrQL/3BXVLHonwF3JSY/+hTdsGVhMrdHGvC6J1e1G
 0DciAwmEbzUT9hDSWmKNn3lTgaW6oJkAIbCDEHVOpP8uEPYvaxd8mCYE
X-Gm-Gg: AZFdTZdcWVizFcgDFBzG5Zg7guAvJOLEFtskCMwQ1EJtkqrExq2TWGUG268rvxgzpnZ
 HjaeplTmLTNhqb9RM/uvQXrWYU0gszqtcEeTkcJxYY3tClhDLPfMgroroCdUVvPHr4NSzwCXI1+
 WfNNZteQCV9zCCMNEYW3vuV6HWgefRw6fMygoFNk2MAV6VlrzP/XzJ3i4qjYpussBDH82r4Yzrr
 35+2nQ5TwxuvHAP+f5EZEyWN92PxUILBxu7Tpf/Ypn41Oj0ufT6USbwlzhLfH2J+eUBqh2G6+4X
 gbpWBm94vrg1PD1tUagXWI9e9RUF8k83rXOjxYXkirQkuW8/zFPOzP+CIfmMpyfGFCyFnxWvXGk
 jloKGc2ySZoFl3hig7d5kriyqzC4J6ZdPjfhl+qTkUxVKDcgr1V3ANBkA5rZUQC4BvgimGcQRnw
 gRMcpxlFc2jlY/9Eh+YO/1wUZmom4GCpPyf2Qla0CvOMe5+DmEQVruiP1oqX0lkICFcS7+kmZiq
 ItV8ttdHoM3oWPzVqMFzoIz1auKXvGiBNFioJIT30idfzY8iyndWi7355JS/nIPW05f9/3TeNH5
 /FnqE+BzFJYbKJC2S5h6RfjKLt0rMFcWwbu5bO2t1hxUiutZvUqU1sG5bs9Dpiu8/z+Lx08pd84
 x9PUC4XGZ1en1QSkHc71lHDWuluoaQYuTo1I=
X-Received: by 2002:a05:7301:6195:20b0:386:a8e0:ac22 with SMTP id
 5a478bee46e88-389e33650a5mr742891eec.0.1796941173652; 
 Thu, 10 Dec 2026 14:19:33 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389e463ec3fsm828077eec.6.2026.12.10.14.19.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:19:33 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org,
 linaro-mm-sig@lists.linaro.org
Subject: [PATCH v6] dma-buf/sync_file: don't truncate the size of the fence
 info array
Date: Fri, 11 Dec 2026 06:55:18 +0900
Message-ID: <20261210221918.58930-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <20261210140551.48711-1-z2ad0nam@gmail.com>
References: <20261210140551.48711-1-z2ad0nam@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

sync_file_ioctl_fence_info() counts the fences with
dma_fence_unwrap_for_each() and stores num_fences * sizeof(*fence_info)
in a __u32. The iterator returns the entries of a dma_fence_array again
for every dma_fence_chain link that contains it, so the count is not
limited by the number of fences that exist, and a user with access to a
render node can make it large enough for the multiplication to wrap.
kzalloc() then returns a buffer much smaller than num_fences entries,
and the second loop writes fence info past its end, an out-of-bounds
write on the kernel heap:

  BUG: KASAN: slab-out-of-bounds in sync_file_ioctl+0x9eb/0xaf0
  Write of size 4 at addr ffff888013a84c40 by task python3/115
  [...]
  The buggy address is located 0 bytes to the right of
   allocated 64-byte region [ffff888013a84c00, ffff888013a84c40)

Keep the count in a u64, which does not wrap around in practice, also
on 32-bit. A count too large for kmalloc() whose size did not wrap
already failed with -ENOMEM, but only after a warning in the allocator,
and the num_fences = 0 size query reported such a count although it
could not be retrieved, wrapped to 32 bits once it passed U32_MAX.
Check the count against KMALLOC_MAX_SIZE right after counting, so both
fail with -ENOMEM without the warning, and allocate the array with
kcalloc() instead of computing its size by hand.

The copy to userspace also used the size from the first loop. Signaled
chain links can be garbage collected before the second loop, which
then fills fewer entries, so copy only the entries that were filled.

The problem was found, and this change and its tests were prepared,
with the help of an AI coding assistant (Claude).

Fixes: 519f490db07e ("dma-buf/sync-file: fix warning about fence containers")
Cc: stable@vger.kernel.org
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
Changes in v6:
- Drop the comment above the counting loop, as requested by Christian
  König in his review of v5.

Changes in v5:
- Count in a u64 again, incremented with ++, instead of a size_t with
  size_add(), as suggested by Christian König in his review of v3.

Changes in v4:
- Check the count against KMALLOC_MAX_SIZE before the num_fences = 0
  size query, so the query no longer returns a truncated count (pointed
  out by the Sashiko review of v3).

Changes in v3 (v1 and v2 were not posted to a list):
- Don't use __GFP_NOWARN. kcalloc() still warns on 64-bit for a size
  above KMALLOC_MAX_SIZE, so check the count against that first.
- Drop the u64 count and the U32_MAX check. Count in a size_t and
  leave the multiplication to kcalloc(). size_add() keeps the count
  from wrapping on 32-bit.

v5: https://lore.kernel.org/dri-devel/20261210140551.48711-1-z2ad0nam@gmail.com/
v4: https://lore.kernel.org/dri-devel/20261210041432.5286-1-z2ad0nam@gmail.com/
v3: https://lore.kernel.org/dri-devel/20261210002201.1967-1-z2ad0nam@gmail.com/

Runtime tested on v4 with QEMU/KVM, x86_64 and KASAN. v5 and v6 only
change the counter type and drop a comment, and were compile tested on
x86_64 and i386 with W=1, with no new warnings.

 drivers/dma-buf/sync_file.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/dma-buf/sync_file.c b/drivers/dma-buf/sync_file.c
index 2166bbdf7..5c451782e 100644
--- a/drivers/dma-buf/sync_file.c
+++ b/drivers/dma-buf/sync_file.c
@@ -298,10 +298,9 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
 	struct sync_fence_info *fence_info = NULL;
 	struct dma_fence_unwrap iter;
 	struct sync_file_info info;
-	unsigned int num_fences;
 	struct dma_fence *fence;
+	u64 num_fences;
 	int ret;
-	__u32 size;
 
 	if (copy_from_user(&info, (void __user *)arg, sizeof(info)))
 		return -EFAULT;
@@ -313,6 +312,9 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
 	dma_fence_unwrap_for_each(fence, &iter, sync_file->fence)
 		++num_fences;
 
+	if (num_fences > KMALLOC_MAX_SIZE / sizeof(*fence_info))
+		return -ENOMEM;
+
 	/*
 	 * Passing num_fences = 0 means that userspace doesn't want to
 	 * retrieve any sync_fence_info. If num_fences = 0 we skip filling
@@ -329,8 +331,7 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
 	if (info.num_fences < num_fences)
 		return -EINVAL;
 
-	size = num_fences * sizeof(*fence_info);
-	fence_info = kzalloc(size, GFP_KERNEL);
+	fence_info = kcalloc(num_fences, sizeof(*fence_info), GFP_KERNEL);
 	if (!fence_info)
 		return -ENOMEM;
 
@@ -342,8 +343,9 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
 		info.status = info.status <= 0 ? info.status : status;
 	}
 
+	/* Signaled chain links can be garbage collected between the loops. */
 	if (copy_to_user(u64_to_user_ptr(info.sync_fence_info), fence_info,
-			 size)) {
+			 num_fences * sizeof(*fence_info))) {
 		ret = -EFAULT;
 		goto out;
 	}
