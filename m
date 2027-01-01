Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 721AC606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:48:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fQZlnd7D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 81AB810EA22;
	Sat,  2 Jan 2027 10:48:05 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 96F7710E2C5
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 01:14:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Message-ID:Date:MIME-Version:
 Content-Type; bh=Orz60otrdldOEmmtTHxusEkUtbntiih6hw/vAxr6fy0=;
 b=fQZlnd7D07V84L8PpYcQuPlkdX492puInI+wqT5BlnaYvJ551/NCHV4TxQkaFK
 LtYxrjuhI8XvPwIoFj8vJgssyuInt6pwNpTa4Rctu7RX6DZ7asuZEL26Igi8as5g
 yAxgUKT1ZknUeXEaBmTd7TU/7NPwoqZCKu0QF8ZQ2b8zM=
From: Hao Liu <15515732093@163.com>
To: Rob Herring <robh@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>
Cc: dri-devel@lists.freedesktop.org
Subject: [PATCH v4] accel/ethosu: use array_size() for job array copy length
Message-ID: <189129b00e0d4810b71948f7086ba911.v4.15515732093@163.com>
In-Reply-To: <dfff31ded29641f19fb18a01c81d111d.v3.15515732093@163.com>
References: <dfff31ded29641f19fb18a01c81d111d.v3.15515732093@163.com>
Date: Fri, 1 Jan 2027 01:30:00 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-CM-TRANSID: _____wB3fxPi_TZroiHcSg--.62112S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cry3ZFWktF4fGFy7trWrXwb_yoW8Xw1fpa
 y09FW5Grs8Aa1UKa9rZ3W2kF15Xay7GryUKFZ2g3yUZF13tr1Igan5GFy3Ww10vry7uF1U
 XFyqk3s8GF45Xr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UDOz3UUUUU=
X-CM-SenderInfo: zprvkiavxtjimztbiqqrwthudrp/xtbC5QchGWs2-eevnwAA3t
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:57 +0000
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

Subject: [PATCH v4] accel/ethosu: use array_size() for job array copy length

Use array_size() to calculate the copy length explicitly. kvmalloc_objs()
allocates first; size_mul() saturates to SIZE_MAX on overflow, so the
allocator fails and the ioctl returns -ENOMEM before the copy. This patch
adds no explicit check, and the UAPI job_count range and errors on
reachable paths remain unchanged.

Signed-off-by: Hao Liu <15515732093@163.com>

---
v4: Withdraw the 4096-job limit; use the overflow-safe copy length.
v3: Proposed a 4096-job limit without a demonstrated capacity basis.
v2: Split from the original series and fixed the mail formatting.
---
 drivers/accel/ethosu/ethosu_job.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/accel/ethosu/ethosu_job.c b/drivers/accel/ethosu/ethosu_job.c
index d4fc714..5d903aa 100644
--- a/drivers/accel/ethosu/ethosu_job.c
+++ b/drivers/accel/ethosu/ethosu_job.c
@@ -6,6 +6,7 @@
 #include <linux/genalloc.h>
 #include <linux/interrupt.h>
 #include <linux/iopoll.h>
+#include <linux/overflow.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 
@@ -523,7 +524,7 @@ int ethosu_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
 
 	if (copy_from_user(jobs,
 			   (void __user *)(uintptr_t)args->jobs,
-			   args->job_count * sizeof(*jobs))) {
+			   array_size(args->job_count, sizeof(*jobs)))) {
 		drm_dbg(dev, "Failed to copy incoming job array\n");
 		return -EFAULT;
 	}
-- 
2.43.0

