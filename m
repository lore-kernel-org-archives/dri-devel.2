Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66E9B606A33F
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:35:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mRdzNLtv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D678810F557;
	Tue, 22 Dec 2026 08:35:22 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A5E0B10E12F
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 06:36:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Lf
 yfDx6GUDzYa+b06vlDUZokg7MJxZGTuk4aU1N9de4=; b=mRdzNLtvXKPfTJVr5I
 Fk8Rhxgeem437zeSJVQC1TV4JVomFZ5rsWHtZuanMeGCCPzRTt3bzkl4Chw63kNp
 9UNuTNVRtX817RO4tNuVpNqAedgyKQTBdwqNsJv2MaBdGHHN26AYo75DC4fh/rT8
 ZjXoTPOE2/7NYItNlZv9TC2QY=
Received: from shaos.localdomain (unknown [])
 by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id
 _____wD3f9DoGCprpcenPw--.2207S2; 
 Tue, 22 Dec 2026 14:30:00 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: dri-devel@lists.freedesktop.org
Cc: boris.brezillon@collabora.com, robh@kernel.org, steven.price@arm.com,
 adrian.larumbe@collabora.com
Subject: [PATCH] drm/panfrost: check devcoredump size arithmetic
Date: Tue, 22 Dec 2026 06:30:00 +0000
Message-Id: <20261222063000.1681633-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3f9DoGCprpcenPw--.2207S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGw4kJw4Uur1rtr15CFyUJrb_yoW5tFWDpF
 Z0kayrJrW8G3Zrtwn7KF1xAF43Gw43XFy7Wa4UZr4rAa9aqrn2ga9YyFy5WFW8JFZ8Ca12
 qr9Fya4xC34UuaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UK0PhUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0Amls2sqGOmMTwAA38
X-Mailman-Approved-At: Tue, 22 Dec 2026 08:34:15 +0000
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

drm/panfrost: check devcoredump size arithmetic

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
        to a 2 MiB BO; 32-bit arithmetic regression; git apply --check;
        strict checkpatch.pl.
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

