Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FF4F606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=I0u458rX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9774E10E70E;
	Sat,  2 Jan 2027 10:47:59 +0000 (UTC)
X-Greylist: delayed 395 seconds by postgrey-1.36 at gabe;
 Thu, 31 Dec 2026 13:38:25 UTC
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7111410E03A
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 13:38:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:Date:Message-ID:To:Subject:MIME-Version:
 Content-Type; bh=LjGTnU3XBiCY3F1S4EyBwccN5pRiiZhsMGDjEsW6A0s=;
 b=I0u458rXlJyiwKZttx65Um2IB3TPe+SnfgG8AeUNoVFSPN073BpSWrUz5S6lz8
 jVxvu4G+4ru03QYEJhKKrF8KMWpNbNM+HtMOKU7UB/if3bZU6TWHX/vy7FIC1HSe
 Qcl/9CrX1o0FV7EtRWrAbj574rjj7TQId/rD0cpBhCn6g=
From: Hao Liu <15515732093@163.com>
Date: Thu, 31 Dec 2026 13:31:44 +0000
Message-ID: <0ad7be56f14f4b89a66ca97327eb8ba4.v2.15515732093@163.com>
To: Rob Herring <robh@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>
Cc: dri-devel@lists.freedesktop.org
Subject: [PATCH v2] accel/ethosu: cap the number of jobs in a submit ioctl
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-CM-TRANSID: QCgvCgDHDZpCWTZrI5b3Ow--.225S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFyrAw13Ww4xtw43GryUWrg_yoW8Kr1fpa
 1qvFW3Wr45Ar4xKasrZwsFkFyrWa17Jr1UKrZ2g3yjvr1agFyak3ZYkFy5XF9FqFWxGF13
 JFyj9as8Ga1jyw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UDOz3UUUUU=
X-CM-SenderInfo: zprvkiavxtjimztbiqqrwthudrp/xtbC5QXPx2s2WUUGAgAA3t
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:58 +0000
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_LOCAL_DIGITS,FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ethosu_ioctl_submit() takes a user-controlled job_count and uses it,
unbounded, to size a kvmalloc_objs() allocation, a copy_from_user()
of job_count * sizeof(*jobs), and the loop that creates and submits
one job per entry. kvmalloc() requests above INT_MAX bytes trigger
the allocator's WARN, so a local user with access to the accel
device can splat the kernel log at will (e.g. job_count =
0xffffffff); below that, a merely huge count still forces a
multi-hundred-MB allocation and copy before any job is validated.

Cap job_count at 1M, the same bound drm/syncobj applies to its user
handle arrays. That keeps the copied array at 40 MB worst case and
far above any real submission batch -- jobs run sequentially on one
NPU, so batches anywhere near the cap are not useful. Counts above
the cap are rejected with -EINVAL before any allocation.

Signed-off-by: Hao Liu <15515732093@163.com>
---
v2: split from series (the two patches are unrelated); resend with fixed mail formatting (v1 was corrupted by quoted-printable encoding)

 drivers/accel/ethosu/ethosu_job.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/accel/ethosu/ethosu_job.c b/drivers/accel/ethosu/ethosu_job.c
index d4fc714..741077b 100644
--- a/drivers/accel/ethosu/ethosu_job.c
+++ b/drivers/accel/ethosu/ethosu_job.c
@@ -8,6 +8,7 @@
 #include <linux/iopoll.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
+#include <linux/sizes.h>
 
 #include <drm/drm_file.h>
 #include <drm/drm_gem.h>
@@ -20,6 +21,13 @@
 #include "ethosu_gem.h"
 #include "ethosu_job.h"
 
+/*
+ * Upper bound on the number of jobs a single submit ioctl may carry.
+ * Matches the 1M cap drm/syncobj applies to its user handle arrays;
+ * keeps the copied job array allocation bounded.
+ */
+#define ETHOSU_MAX_JOBS_PER_SUBMIT	SZ_1M
+
 #define JOB_TIMEOUT_MS 500
 
 static struct ethosu_job *to_ethosu_job(struct drm_sched_job *sched_job)
@@ -516,6 +524,9 @@ int ethosu_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
 	int ret = 0;
 	unsigned int i = 0;
 
+	if (args->job_count > ETHOSU_MAX_JOBS_PER_SUBMIT)
+		return -EINVAL;
+
 	struct drm_ethosu_job __free(kvfree) *jobs =
 		kvmalloc_objs(*jobs, args->job_count);
 	if (!jobs)

