Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F32A4606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 00:22:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gwZ7q/lb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 62DDA10E8B5;
	Thu, 10 Dec 2026 00:22:22 +0000 (UTC)
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com
 [209.85.216.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 358A710E8B5
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 00:22:16 +0000 (UTC)
Received: by mail-pj1-f42.google.com with SMTP id
 98e67ed59e1d1-3b812ca755cso208311a91.3
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 16:22:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796862136; x=1797466936; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZI0GeRJVZwmV4a+dCNpW3YGtJftXuCvqsHhlUJzCYvY=;
 b=gwZ7q/lbj9b9gmpAAU1SR+1KtNCVpaYG+77Xi+TRMXmgo71+wNdjf3AFhJrYQmY/Rf
 60fzCE/C57QmW5vMOyibkO0H5twSj2+EX+bBAdMwhKHLm7qqVxpGsgra1hafUx2sFJxb
 B7PaUHUUKcd4CDNU0Xhot+zk06OWzpN90NFAHbDvLrqu/NhGtx8DdQN21ncVGWsyuGqu
 QfbksdKGuFf7vCQIBD/ZMUBVXXqcSp/srUK7a+u9qRIahzy+RSWXTXIPBQrgOeoAIooI
 5xC9R3Qb139s9QfqlVipqySGfshA5qk3Ubf/kLF7v5Wb9we/PCkJH4104sOlwzPBOuq2
 mo/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796862136; x=1797466936;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZI0GeRJVZwmV4a+dCNpW3YGtJftXuCvqsHhlUJzCYvY=;
 b=AV8LSoeoPIef1u8Drg4h7SyhtafmyHMbi50c5cD58b19PEZz+3Ze2kc8Y0jRqMZqj6
 oCZAoatoDHol1SC751O1Po7kjxyWbAg7eCXxdq554voDN38/HZMjr88WM44z6Kaho7pQ
 C8Btp4Nd4wWaT0wL00vAEM/s0l6wm6IwHMEpxwb2DjHuxpHAPB7IidtaGhpTyYtV5NHR
 lEiBjZ+bZBKWjyjalY12TPL/GFhhaSXsfmk2iCWFjGV9t+tb+H1FbncwUyLZ4UfeRp1I
 QgCwKiVUR7s2JM37O1odp5JA6XaZBEgEhw/6dYU0sREVZJ/X5fA3KxYoyP8diWm76pob
 1qQQ==
X-Gm-Message-State: AB4q+uFuGBi3xstLhfYtLuoQBWHJlo13PmpzuHHtxE5z9czfLNx11QGw
 YLOIe93QDQTtreu/MZf7tjEMvOdPoGGVjlv7znUhIKw6+bwQs93uTrZn
X-Gm-Gg: AZFdTZeoAaKMYE1alJiUegtpzZk3StOwYkbrtixvTB5ltfP3K+dnmkKyGoUt0ebh+Ya
 lhUi9rTfIUBOHoXP9IBOKcJCMJPO0LQk6VQA3KJKstXt0HOBJvg7FrPLGyV9wnScIUoCWFFzlEq
 6RANfG0RR+Sl9N5aFDscE1RIgOj+FVqNplfRR747Af5C1oK56KM1JI8B6dLuDUrszsR1kqcaQt2
 QgGFAJAEFxsLqauZAXeZoPZO+p/ciJrJ1wwaKg6Qwai4HWzevZ0BwhdsSkZNoCCfrPS8z5636Ir
 +bKboCagVSpJr9GH798NhIe4P1FbYLRphnNtu/uMQSYxTUrcqtvOprsGuer0ZiVSjmMnHDiS0g2
 8HBzHhP0QokVO/Nt7rIazq3eZPAwhXkyaAEJAVfsqeOA5U/kqiZSFX5mGdx2W/b2VbXfv8KL/AP
 URnSGch9NN28cVEkhJobYj0BNduvb7ct+1v2+gikvveIUDtt1apbGWjwvKCiOAfosSSXCAGwkQK
 DVni7EdSOXzqc4CiQol03w5PWdHUiWcRH1LnG7SgdOn4Wjrx8aQ87pYWilC9GovCyEYbpJPIJqJ
 CrlgPNhSwwMZHxIaixhOMB9jsIrV3IuBxwCVvuvCq39DK3hm/zz/cLE+m0yX7UR94qXYbFvflu3
 RaSVTJEIjHnFbH6j8WApx8jo3t4AaCerkxhg=
X-Received: by 2002:a17:90b:524f:b0:3b3:cb03:8740 with SMTP id
 98e67ed59e1d1-3b880af852emr4891048a91.5.1796862135596; 
 Wed, 09 Dec 2026 16:22:15 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b89d399203sm1253972a91.7.2026.12.09.16.22.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 16:22:15 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org,
 linaro-mm-sig@lists.linaro.org
Subject: [PATCH v3] dma-buf/sync_file: don't truncate the size of the fence
 info array
Date: Thu, 10 Dec 2026 09:22:01 +0900
Message-ID: <20261210002201.1967-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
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

Allocate the array with kcalloc() and keep the count in a size_t, so
the multiplication is checked. Increment the count with size_add(),
which saturates instead of wrapping around on 32-bit, where size_t is
no wider than the old counter. A count too large for kmalloc() already
failed with -ENOMEM, but only after a warning in the allocator, so
check it against KMALLOC_MAX_SIZE first and fail without the warning.

The copy to userspace also used the size from the first loop. Signaled
chain links can be garbage collected before the second loop, which
then fills fewer entries, so copy only the entries that were filled.

The problem was found, and this change and its tests were prepared,
with the help of an AI coding assistant (Claude).

Fixes: 519f490db07e ("dma-buf/sync-file: fix warning about fence containers")
Cc: stable@vger.kernel.org
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
Changes in v3 (v1 and v2 were not posted to a list):
- Don't use __GFP_NOWARN. kcalloc() still warns on 64-bit for a size
  above KMALLOC_MAX_SIZE, so check the count against that first.
- Drop the u64 count and the U32_MAX check. Count in a size_t and
  leave the multiplication to kcalloc(). size_add() keeps the count
  from wrapping on 32-bit.

Tested in QEMU/KVM on x86_64 with mainline b83b037f934e and KASAN.
Without this change the reproducer gives the report above. With it the
same call fails with -ENOMEM, with no KASAN report and no warning. A
count just above the new limit fails with -ENOMEM without the warning
the unpatched kernel prints, and a count at the limit is still
allocated. Ordinary sync_files (a single fence, 500 merged fences, a
timeline export of them, the num_fences = 0 size query) report the
same counts and entries as before. With a sleep added between the two
loops for testing only, and chain links signaled during it, the ioctl
copies only the entries it filled. Not tested on 32-bit or on GPU
hardware. A reproducer is available.

 drivers/dma-buf/sync_file.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/dma-buf/sync_file.c b/drivers/dma-buf/sync_file.c
index 2166bbdf7e..b84cc417fb 100644
--- a/drivers/dma-buf/sync_file.c
+++ b/drivers/dma-buf/sync_file.c
@@ -298,10 +298,9 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
 	struct sync_fence_info *fence_info = NULL;
 	struct dma_fence_unwrap iter;
 	struct sync_file_info info;
-	unsigned int num_fences;
 	struct dma_fence *fence;
+	size_t num_fences;
 	int ret;
-	__u32 size;
 
 	if (copy_from_user(&info, (void __user *)arg, sizeof(info)))
 		return -EFAULT;
@@ -309,9 +308,14 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
 	if (info.flags || info.pad)
 		return -EINVAL;
 
+	/*
+	 * The entries of a fence array are returned again for every chain
+	 * link which uses it, so this count is not limited by the number of
+	 * fences which exist. Saturate instead of wrapping around.
+	 */
 	num_fences = 0;
 	dma_fence_unwrap_for_each(fence, &iter, sync_file->fence)
-		++num_fences;
+		num_fences = size_add(num_fences, 1);
 
 	/*
 	 * Passing num_fences = 0 means that userspace doesn't want to
@@ -329,8 +333,10 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
 	if (info.num_fences < num_fences)
 		return -EINVAL;
 
-	size = num_fences * sizeof(*fence_info);
-	fence_info = kzalloc(size, GFP_KERNEL);
+	if (num_fences > KMALLOC_MAX_SIZE / sizeof(*fence_info))
+		return -ENOMEM;
+
+	fence_info = kcalloc(num_fences, sizeof(*fence_info), GFP_KERNEL);
 	if (!fence_info)
 		return -ENOMEM;
 
@@ -342,8 +348,9 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
 		info.status = info.status <= 0 ? info.status : status;
 	}
 
+	/* Signaled chain links can be garbage collected between the loops. */
 	if (copy_to_user(u64_to_user_ptr(info.sync_fence_info), fence_info,
-			 size)) {
+			 num_fences * sizeof(*fence_info))) {
 		ret = -EFAULT;
 		goto out;
 	}
