Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43819606A683
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 17:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lqZ2TWZV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A862410E4A4;
	Sat,  2 Jan 2027 17:18:04 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E07A10E4A4
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 17:17:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=An
 gC6+6jv+zE6Aipy7J1neU/x3GHIc0YuSDNUteA194=; b=lqZ2TWZVkUZUc/baJw
 cKBh1w6LcsKgc6ybageN9iL6r8o35agCicm8V2IH+o3RnUC3tEO9O8dk8ZIxniT+
 I0uGnOIHFWj1v0uu0xTR6llVY6+coh+aCwX31k0Y6/tDSjFxcUr8FJ64Y7QJ/rRA
 yPRpurdL1r7v7jR3ov1LyQn2Y=
Received: from shaos-yushu.wingtecher.com (unknown [])
 by gzsmtp1 (Coremail) with SMTP id PCgvCgDXK3gqMTlrbiwyNw--.13856S2;
 Sun, 03 Jan 2027 01:17:31 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: dri-devel@lists.freedesktop.org
Cc: boris.brezillon@collabora.com, robh@kernel.org, steven.price@arm.com,
 adrian.larumbe@collabora.com
Subject: [PATCH] drm/panfrost: check devcoredump size arithmetic
Date: Sat,  2 Jan 2027 17:17:30 +0000
Message-Id: <20270102171730.991748-1-shawnq1@163.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PCgvCgDXK3gqMTlrbiwyNw--.13856S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGw4kJw4Uur1rtry7Jr1xGrg_yoW5tw1rpF
 Z8CayrJrW8G3Zrtwn7KF1xAF43Gw4rXFy7Wa4UZr4rAa9aqrn2ga9YyFy5WFW8JFZ8Ca12
 qrnFya4xC34Duw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j10PhUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8Qt-jWs5MSvoSgAA3i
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
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

panfrost_core_dump() sums buffer-object sizes and page-map storage in
size_t without checking for overflow. On 32-bit systems, a sufficiently large
job can wrap the allocation size while the dump loop still copies every
object, writing past the vmalloc allocation.

Check each size addition and multiplication before allocating the dump. Drop
the dump if its size cannot be represented.

Fixes: 730c2bf4ad39 ("drm/panfrost: Add support for devcoredump")
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
Tested: i386 QEMU harness calling panfrost_core_dump() with 2,048 references
        to a 2 MiB BO; 32-bit arithmetic regression; affected source is
        byte-identical through target HEAD; git apply --check; strict
        checkpatch.pl.
Reproducer: The routine-level reproducer and baseline/patched QEMU logs are
        available to maintainers on request.
Patch summary:
https://gist.github.com/shaos26/9650da5f0bbca1eae71feced4304233d

 drivers/gpu/drm/panfrost/panfrost_dump.c |   29 +++++++++++++++++++++--------
 1 file changed, 21 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/panfrost/panfrost_dump.c b/drivers/gpu/drm/panfrost/panfrost_dump.c
index 3ed6c902d0a15..a34de944fe6cf 100644
--- a/drivers/gpu/drm/panfrost/panfrost_dump.c
+++ b/drivers/gpu/drm/panfrost/panfrost_dump.c
@@ -6,6 +6,7 @@
 #include <linux/devcoredump.h>
 #include <linux/moduleparam.h>
 #include <linux/iosys-map.h>
+#include <linux/overflow.h>
 #include <drm/panfrost_drm.h>
 #include <drm/drm_device.h>
 
@@ -105,9 +106,9 @@ void panfrost_core_dump(struct panfrost_job *job)
 	struct panfrost_device *pfdev = job->pfdev;
 	struct panfrost_dump_iterator iter;
 	struct drm_gem_object *dbo;
-	unsigned int n_obj, n_bomap_pages;
+	size_t n_obj, n_bomap_pages;
 	u64 *bomap, *bomap_start;
-	size_t file_size;
+	size_t file_size, bomap_size, header_size;
 	u32 as_nr;
 	int slot;
 	int ret, i;
@@ -138,19 +139,27 @@ void panfrost_core_dump(struct panfrost_job *job)
 		dbo = job->bos[i];
 		WARN_ON(!IS_ALIGNED(dbo->size, PAGE_SIZE));
 
-		file_size += dbo->size;
-		n_bomap_pages += dbo->size >> PAGE_SHIFT;
-		n_obj++;
+		if (check_add_overflow(file_size, dbo->size, &file_size) ||
+		    check_add_overflow(n_bomap_pages,
+				       dbo->size >> PAGE_SHIFT,
+				       &n_bomap_pages) ||
+		    check_add_overflow(n_obj, 1UL, &n_obj))
+			goto err_overflow;
 	}
 
 	/* If we have any buffer objects, add a bomap object */
 	if (n_bomap_pages) {
-		file_size += n_bomap_pages * sizeof(*bomap);
-		n_obj++;
+		if (check_mul_overflow(n_bomap_pages, sizeof(*bomap),
+				       &bomap_size) ||
+		    check_add_overflow(file_size, bomap_size, &file_size) ||
+		    check_add_overflow(n_obj, 1UL, &n_obj))
+			goto err_overflow;
 	}
 
 	/* Add the size of the headers */
-	file_size += sizeof(*iter.hdr) * n_obj;
+	if (check_mul_overflow(sizeof(*iter.hdr), n_obj, &header_size) ||
+	    check_add_overflow(file_size, header_size, &file_size))
+		goto err_overflow;
 
 	/*
 	 * Allocate the file in vmalloc memory, it's likely to be big.
@@ -238,4 +247,8 @@ dump_header:	panfrost_core_dump_header(&iter, PANFROSTDUMP_BUF_BO, iter.data +
 	panfrost_core_dump_header(&iter, PANFROSTDUMP_BUF_TRAILER, iter.data);
 
 	dev_coredumpv(pfdev->base.dev, iter.start, iter.data - iter.start, GFP_KERNEL);
+	return;
+
+err_overflow:
+	dev_warn(pfdev->base.dev, "failed to allocate devcoredump file: size overflow\n");
 }

