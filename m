Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BA3C606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 04:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rXV2QsEe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CFAE510ECB0;
	Thu, 10 Dec 2026 04:14:53 +0000 (UTC)
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com
 [209.85.214.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9AE4110ED2D
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 04:14:47 +0000 (UTC)
Received: by mail-pl1-f179.google.com with SMTP id
 d9443c01a7336-2ed3df47bc7so5217745ad.0
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 20:14:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796876087; x=1797480887; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hMYPSsLw9C56gtPGCDCmi+X3eAoCkZ6JeSkh3Q9+m0E=;
 b=rXV2QsEeCnbtYMJWncGviXuPzOl8rW5EMTcjtYGlFBgrELAiIfew8dMK/Q+B9DZ/g8
 9HsAZ8eD3UF1tPfoOl70rJ0cwhAFE0vTGO/b+8xBSEY/vl+CiIBQMAu2D1ZtYBDtO0JF
 77oDUmBcTMkUj/pRy7fJaIlPHBVBDv0RJhKn1Splqa7OHVvyZtL2hoif3/muzvua+PTd
 B/cyjTRnuvxATTp/KGL7tgeh2OnXzy93juaoiQIgTuB9yMre2QSa+3pHekNIa+GCKbJp
 GcHilFW4rifDxk/nRJT1b7nZXzLyegGPwB/KE3ordBsHzVQtjlrmr427zFmtri7Bl4j2
 gttQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796876087; x=1797480887;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=hMYPSsLw9C56gtPGCDCmi+X3eAoCkZ6JeSkh3Q9+m0E=;
 b=pmoSPbUoJ18oEIdaF6Obb184194F5SasryeVTtmOR/rGUCUg9aGYYTMNr0g1b+ST2D
 fZpF3Ya6wctm3d1iJi90h4oW9KIVqVtnIykMANvvVwoC89QAxvghhaVAGgRg0mrz/wg8
 PixsJtoNkI2XutM+bRH7wxRF3H5MrHmVjedBap2vhSoc+tsVvKO+U/jbdJAcHjSyfWnH
 wtkaummp4cS0F1gvz1MWiy5qkXJNqhqZkDHbY/MKN2nJ6X7nH/oTkdbyyrZkBwJjjrx9
 v9IJhgkFyKHAmiHBX6d4IL4Mi2UwdJyr4153dhRXeQs8tyvshcpyyM9fy2MFu7/iAFH7
 mtMQ==
X-Gm-Message-State: APuU4Z+yis3CJ+MraOQ6Wheoh837ATY77JIAistau34Crb/laAj8I69O
 hpnjYWLcleNRcSDHN5N/X5paOlYYPHruCtO2sEjKfMTS4iWtvZoD1NSU
X-Gm-Gg: AZFdTZejrqORnPFyQ5Iu1895VqcD47E8gtQhjEWMH4zw3q8n1an/zLbJvePY6PiLuK6
 FbwRBNi2l1Bf4KK74FbpyVQpGQjG7XD2bKZctYoPvmkorqwcNJ1VMAf6Dme5rxw8vb+ds4H4MPQ
 4rACr/fl/x7MnUxe6d/bYi0avgeG7gMO+3Eh6zclbrv4VYx/pO1iYISl51V8ILBwVXR3oarzdiY
 7M02DZ/ho/QM2+rkAr5G3lxWij/X8ND5GC6+kKIVVk7JcKwggO44gufjGl4k/u/50uLHJTrKGJz
 FUXy33vmmAymjjcydyq/wGi6+Qv2xDQ2G5o39o3zM3lmNFxTM7Kq/+jmGlxdmC+P+iXYnMH+XBj
 oSfEdET+piTDc6caQpchk/qw/XDvlJIoB8dyGZLV0U025SB5Fh5sneiqxUjEelGtd4udzAJq3+Q
 wLkA9TgzO1dNUN9yyMNh4Oci8HNyGB5lfsZyc2LsWD6Vv/EIM05qxgLaL6s6KjssS+ovxKy4L/l
 WbhwqbVKEGTIq1zKCfW/v1XQRceKNGcjSZfe2gb7ldO5X9szgfPYCG906BRdM1xtXcbuP7DkAmc
 MEYV/Me/pT/KX566ALAFpyeeEc7wx/RYlpPbemXejvSZ0YCCiARHqj0ih48oCGCGeg1Esn0MUZE
 aiXXA7IE3s604zdnIYorCF0wMdOTyAUZ6/+s=
X-Received: by 2002:a05:6a21:a109:b0:3ef:2f72:c7e5 with SMTP id
 adf61e73a8af0-41cd6e944f4mr5533156637.2.1796876086947; 
 Wed, 09 Dec 2026 20:14:46 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce17473fde5sm2596436a12.21.2026.12.09.20.14.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 20:14:46 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org,
 linaro-mm-sig@lists.linaro.org
Subject: [PATCH v4] dma-buf/sync_file: don't truncate the size of the fence
 info array
Date: Thu, 10 Dec 2026 13:14:32 +0900
Message-ID: <20261210041432.5286-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <20261210002201.1967-1-z2ad0nam@gmail.com>
References: <20261210002201.1967-1-z2ad0nam@gmail.com>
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
Do this before the num_fences = 0 size query as well, which would
otherwise report a count that cannot be retrieved, truncated to the
__u32 in struct sync_file_info on 64-bit.

The copy to userspace also used the size from the first loop. Signaled
chain links can be garbage collected before the second loop, which
then fills fewer entries, so copy only the entries that were filled.

The problem was found, and this change and its tests were prepared,
with the help of an AI coding assistant (Claude).

Fixes: 519f490db07e ("dma-buf/sync-file: fix warning about fence containers")
Cc: stable@vger.kernel.org
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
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

v3: https://lore.kernel.org/dri-devel/20261210002201.1967-1-z2ad0nam@gmail.com/

Tested in QEMU/KVM on x86_64 with mainline 07aa4b02beee and KASAN.
The reproducer's call fails with -ENOMEM, with no KASAN report and no
warning. The size query now fails with -ENOMEM for a count one above
the limit and for the reproducer's count, and still reports a count at
the limit. Ordinary sync_files (a single fence, 500 merged fences, a
timeline export of them, the size query) report the same counts and
entries as before. The v3 results for the garbage collection case
were not rerun, that part is unchanged. Not tested on 32-bit, on GPU
hardware, or with a count above U32_MAX. A reproducer is available.

 drivers/dma-buf/sync_file.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/drivers/dma-buf/sync_file.c b/drivers/dma-buf/sync_file.c
index 2166bbdf7e..b4f1c85964 100644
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
@@ -309,9 +308,18 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
 	if (info.flags || info.pad)
 		return -EINVAL;
 
+	/*
+	 * The entries of a fence array are returned again for every chain
+	 * link which uses it, so this count is not limited by the number of
+	 * fences which exist. Saturate instead of wrapping around, and refuse
+	 * more entries than can be allocated below, also for the size query.
+	 */
 	num_fences = 0;
 	dma_fence_unwrap_for_each(fence, &iter, sync_file->fence)
-		++num_fences;
+		num_fences = size_add(num_fences, 1);
+
+	if (num_fences > KMALLOC_MAX_SIZE / sizeof(*fence_info))
+		return -ENOMEM;
 
 	/*
 	 * Passing num_fences = 0 means that userspace doesn't want to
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
