Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94405606A336
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 14:06:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EBDs5QQV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0DCC9112B24;
	Thu, 10 Dec 2026 14:06:14 +0000 (UTC)
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7DA4A112B24
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 14:06:08 +0000 (UTC)
Received: by mail-dl1-f54.google.com with SMTP id
 a92af1059eb24-1b3ae17c535so85308c88.2
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 06:06:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796911568; x=1797516368; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=h0rQ/pRmoomF1EmMRrVV7dL++O2/Y2xAwH3ZPzVGvAU=;
 b=EBDs5QQVelld40nyOI1KiAaU63Ttx6InVlWDwzOGqM+Hni/cn8lJVmpidIje9aFI6r
 x06gr4+6kEO8q9tFgDe+3ClNVvJcH3weNeJZfQHH39Vbae6iJklwwPfDOG0hQkB1lnt+
 fCPuONwdQPKp8Jyvis5nrVi1Giby0cU86hYWXxAqfJDM9R6OV32mEDQreoFgNndX6oXu
 xj9xPBY/sCv1fScqbN5sjB66JqUrpp/wD3FGym1k88ZasSYxu/tuOjj92ncs4Ebja0Y2
 lhXOgxpzqUMqIhM9NZk88+wHem38g82nnzY6SeHxTI7XIiYNvAuUG5YFenLzmoYrPFUG
 LCQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796911568; x=1797516368;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=h0rQ/pRmoomF1EmMRrVV7dL++O2/Y2xAwH3ZPzVGvAU=;
 b=WImqxHxgBQcl9nQNa6caX5D4as9Pxjd0oNHRbQ2y2qWgiGhNFb0AqJ9+n0R9wPgX7E
 B6FQm6iOpWreno4umHVz/3LMywKF4Xn98/N0LY5YM24rBzFcJ9GFWmOxmk/03xbG4vN3
 AQjuQWS94hqf9HlKOsLngZKoCGeFz6XZ8S6KT2vJUFi2itddBamPSrDtqVrH0FI4xrg3
 k+qDZk/6f7HxV5dZ9vnYYzKNsqBf7Xq79Ku9rU67uzNwCcHHmPlUW2/GSJAQbhM9ssbi
 w2oOIgeLDo4XiN6klLILIG/sAiSYXh7FOoXLGehcPcSk8klkfQs4C5AeX4pbPY9kMx4q
 T+0g==
X-Gm-Message-State: APuU4Z9ieUK+02cZtuVrokzRI4SwRHBXWuegymC+pcB6Q65wBBpnGH/l
 A9INYat47alqeTIxz8NjrdT1M6vD7pMV2Xd3v+GlM/Bdzb/mY1EdusKN
X-Gm-Gg: AZFdTZfEWeRXxfa2uBnvLS6OMfkxQt+j+VcI6jFL5cxblkHrqboddnlK87GW8KyCjZn
 n3NoW3++62+r8IT60H7whVB8jwKteFnj/lGt/kQnUVtBQVB3Fkv/8d+Mf60wdOhLm3YmrV6Jvcf
 mkktsO4hNwAanwiC55DvXsLHxU/zaxNkEIKHTVNgSYL6QZV9TNhO7J+yEuDfjJ6VWxtTfOfFPOT
 UsFh4Ttdms2PGDrG/iK2HvqniXHHlc/98o9hDeORAFzFgfbcQGbXOi+3XpwbXpMSbQIhp2pjk1l
 BgHtYMbeexOghFpkcy9W80JaIJOTSG8dkeSkPhviVy+yb1gzJQWhFeSLeOtfaK64AFyynnP7IaJ
 31aU+4GIxmYQv85mif+77w9VMn8sn91hui9iBJuKV+RpLmXmqC5dbk3TRcq9xXUhn8aWdQeJHcC
 +kqyEUb1T7/cc/PJAuP+F6B5a5KlKKSffeFpmokOFndDOMYS9FabS7h5UE3TfhVC/G3p4QV6PlI
 H1faGzcQvJQYppjcyF/Wr07CiTDQ5Q4JqqbiuO+XRfN+3fpL/o+7VpHlfbAJ6BS7cFH/7qRN4/B
 Lu2koweLsR6G+jYJZ8l3ku3+gFhAXVnpp0/UwFxE/B2qJXkoDaCiIsIKDvH5XzJIaLw73+pmH6+
 2VnDjjpEkJ5mM7HNkZ/05mGc3EqfICdRqRcKc8DOYkr+/hdgd9OMr5ZAG
X-Received: by 2002:a05:701a:ccd8:20b0:144:fd17:3b21 with SMTP id
 a92af1059eb24-1b601ae746dmr6642133c88.0.1796911567413; 
 Thu, 10 Dec 2026 06:06:07 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5fe5a16ccsm20295615c88.2.2026.12.10.06.06.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 06:06:06 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org,
 linaro-mm-sig@lists.linaro.org
Subject: [PATCH v5] dma-buf/sync_file: don't truncate the size of the fence
 info array
Date: Thu, 10 Dec 2026 23:05:27 +0900
Message-ID: <20261210140551.48711-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <20261210041432.5286-1-z2ad0nam@gmail.com>
References: <20261210041432.5286-1-z2ad0nam@gmail.com>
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

v4: https://lore.kernel.org/dri-devel/20261210041432.5286-1-z2ad0nam@gmail.com/
v3: https://lore.kernel.org/dri-devel/20261210002201.1967-1-z2ad0nam@gmail.com/

Runtime tested on v4 with QEMU/KVM, x86_64, KASAN and mainline
07aa4b02beee: the reproducer's call and the size query for its count
fail with -ENOMEM with no KASAN report or warning, a count at the limit
is still reported, and ordinary sync_files report the same counts and
entries as before. v5 only changes how the counter is kept and was
compile tested on x86_64 and i386 with W=1 and sparse, with no new
warnings. Not tested at runtime on 32-bit or on GPU hardware. A
reproducer is available.

 drivers/dma-buf/sync_file.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/dma-buf/sync_file.c b/drivers/dma-buf/sync_file.c
index 2166bbdf7e..b098d6434a 100644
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
@@ -309,10 +308,19 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
 	if (info.flags || info.pad)
 		return -EINVAL;
 
+	/*
+	 * The entries of a fence array are returned again for every chain
+	 * link which uses it, so this count is not limited by the number of
+	 * fences which exist. Refuse more entries than can be allocated
+	 * below, also for the size query.
+	 */
 	num_fences = 0;
 	dma_fence_unwrap_for_each(fence, &iter, sync_file->fence)
 		++num_fences;
 
+	if (num_fences > KMALLOC_MAX_SIZE / sizeof(*fence_info))
+		return -ENOMEM;
+
 	/*
 	 * Passing num_fences = 0 means that userspace doesn't want to
 	 * retrieve any sync_fence_info. If num_fences = 0 we skip filling
@@ -329,8 +337,7 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
 	if (info.num_fences < num_fences)
 		return -EINVAL;
 
-	size = num_fences * sizeof(*fence_info);
-	fence_info = kzalloc(size, GFP_KERNEL);
+	fence_info = kcalloc(num_fences, sizeof(*fence_info), GFP_KERNEL);
 	if (!fence_info)
 		return -ENOMEM;
 
@@ -342,8 +349,9 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
 		info.status = info.status <= 0 ? info.status : status;
 	}
 
+	/* Signaled chain links can be garbage collected between the loops. */
 	if (copy_to_user(u64_to_user_ptr(info.sync_fence_info), fence_info,
-			 size)) {
+			 num_fences * sizeof(*fence_info))) {
 		ret = -EFAULT;
 		goto out;
 	}
