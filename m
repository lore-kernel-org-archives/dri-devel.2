Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D231D606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:51:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JaBPRzns
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E401210EC11;
	Sat,  2 Jan 2027 10:51:31 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8EF9810E38E
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 14:58:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
 MIME-Version; bh=+zw4xuPaaew+FG2xBQIWdixmpKoIlpVwme3PwHcusqQ=;
 b=JaBPRznszP4/yxKjbpRs+ZhrdTWta5dBk5ts6/JRZLHumzwz0/IHsMEl4bT1Tu
 pYzRliDBGvg7MYA8aRJgQJLn6xfPJWITDUE0hNKYn3lNYF+Q1oxKvcmgOmrOCW/d
 Qq1bpO5g+PxAGVbG6mY0+Id6W6OkT8CJvNLzZE02aWW7A=
From: Hao Liu <15515732093@163.com>
To: robh@kernel.org, tomeu@tomeuvizoso.net
Cc: dri-devel@lists.freedesktop.org
Subject: [PATCH v3] accel/ethosu: limit the number of jobs per submit ioctl
Date: Thu, 31 Dec 2026 14:56:10 +0000
Message-ID: <dfff31ded29641f19fb18a01c81d111d.v3.15515732093@163.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wCnlDYLbTZrZS+sSw--.41925S2
X-Coremail-Antispam: 1Uf129KBjvJXoWruFWUWr1xZw4fGr18uFyUJrb_yoW8JF1Upa
 1Fv3y2gw1YyF4xKFZ7Ar45KF15Way3tryUKF4kW3yYvFy5Kry7t3WfGr97JF15XF1xGF17
 JF1jk3s8WayUtr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U9Z2fUUUUU=
X-CM-SenderInfo: zprvkiavxtjimztbiqqrwthudrp/xtbC5g7Gvms2bQ5efwAA3P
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	FROM_LOCAL_DIGITS,FROM_LOCAL_HEX,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

v3: Narrow the per-ioctl cap from 1M to 4096 after review, reducing
    the maximum copied array from 40 MiB to 160 KiB. Drop the unproven
    allocator WARN claim and frame the cap as a per-ioctl resource budget.
v2: Split from the original series and resend with fixed mail formatting
    (v1 was corrupted by quoted-printable encoding).

 drivers/accel/ethosu/ethosu_job.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/accel/ethosu/ethosu_job.c b/drivers/accel/ethosu/ethosu_job.c
index d4fc714..70df0d0 100644
--- a/drivers/accel/ethosu/ethosu_job.c
+++ b/drivers/accel/ethosu/ethosu_job.c
@@ -20,6 +20,9 @@
 #include "ethosu_gem.h"
 #include "ethosu_job.h"
 
+/* Bound the copied job array and per-job submission work per ioctl. */
+#define ETHOSU_MAX_JOBS_PER_SUBMIT	4096
+
 #define JOB_TIMEOUT_MS 500
 
 static struct ethosu_job *to_ethosu_job(struct drm_sched_job *sched_job)
@@ -516,6 +519,9 @@ int ethosu_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
 	int ret = 0;
 	unsigned int i = 0;
 
+	if (args->job_count > ETHOSU_MAX_JOBS_PER_SUBMIT)
+		return -EINVAL;
+
 	struct drm_ethosu_job __free(kvfree) *jobs =
 		kvmalloc_objs(*jobs, args->job_count);
 	if (!jobs)
-- 
2.43.0

