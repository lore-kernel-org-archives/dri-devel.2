Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F559606A681
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oP7jbF89
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A48D210E1AE;
	Sun, 20 Dec 2026 11:04:05 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BBEAA10F111
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:47:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=45
 cAW/hYH8rm5RtCSZFYY6OaGcyRM4Shy78Xy6W4030=; b=oP7jbF896U2axxdjsN
 fHLumwRwC8tiCBsSh8ENIIMlk6iT6+QGx/CXLuS7RBlEqfcDz5oeRwKBKjCs2T8a
 Vv6MX1BS7HC5kl7RMxbqNS41LLKh67ArpTMYSR7gh+YIZjNjerLXqSluG4tJqbU8
 ZwpwUf5OS1QUQXZvr/wcMBpMA=
Received: from DESKTOP-0QKAPUH.localdomain (unknown [])
 by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id
 _____wD3HyCiHCVrZf9vPg--.65471S2; 
 Fri, 18 Dec 2026 19:44:39 +0800 (CST)
From: Ziyue Luo <yyymoon3@163.com>
To: jeff.hugo@oss.qualcomm.com,
	ogabbay@kernel.org
Cc: carl.vanderlip@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Ziyue Luo <yyymoon3@163.com>, stable@vger.kernel.org
Subject: [PATCH] accel/qaic: Read usr->qddev inside SRCU read lock in
 qaic_postclose()
Date: Fri, 18 Dec 2026 19:44:28 +0800
Message-ID: <20261218114428.44476-1-yyymoon3@163.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3HyCiHCVrZf9vPg--.65471S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ar48ury5Cr1Dtry7XFyrZwb_yoW8tr13pr
 WxJFyjkr98Xw47C3srAan7WryxKwn09ayUWryfJ34SvF13AFy5W390gw4aq345Kr1xAFs8
 ZrnIvr1kur1xA3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEJKsUUUUUU=
X-CM-SenderInfo: 5111z0trqtqiywtou0bp/xtbC0wdUdmslHKfSrQAA38
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:04 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In qaic_postclose(), usr->qddev is read into qddev before calling
srcu_read_lock(&usr->qddev_lock).

During device teardown, qaic_pci_remove() -> qaic_destroy_drm_device()
removes each user from qddev->users, sets usr->qddev = NULL, and calls
synchronize_srcu(&usr->qddev_lock) expecting any reader that observed a
non-NULL usr->qddev to finish before teardown proceeds.

If qaic_postclose() loads a non-NULL qddev before acquiring
srcu_read_lock(&usr->qddev_lock) and is preempted, synchronize_srcu()
does not wait for it. qaic_pci_remove() can then complete and release the
devm-allocated qdev via devres_release_all(), leaving qaic_postclose() to
dereference freed qdev (qdev->dev_lock, qdev->dev_state) and
qddev->users_mutex upon resuming.

Read usr->qddev after acquiring srcu_read_lock(&usr->qddev_lock),
matching qaic_manage_ioctl() and the qaic_data.c ioctl handlers.

Fixes: c501ca23a6a3 ("accel/qaic: Add uapi and core driver file")
Cc: stable@vger.kernel.org
Signed-off-by: Ziyue Luo <yyymoon3@163.com>
---
Note: This issue was identified during an AI-assisted static code audit.
The full call chain and preconditions (including qaic_destroy_drm_device()
clearing usr->qddev and calling synchronize_srcu(&usr->qddev_lock), and
qaic_pci_remove() releasing devm-allocated qdev) were manually traced and
verified against drm-misc-fixes and drm-misc-next. Compile-tested on x86_64
with W=1 and checked with Sparse (C=2); no hardware runtime testing was
performed.

 drivers/accel/qaic/qaic_drv.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/accel/qaic/qaic_drv.c b/drivers/accel/qaic/qaic_drv.c
index 9e1e184ef..cd083d655 100644
--- a/drivers/accel/qaic/qaic_drv.c
+++ b/drivers/accel/qaic/qaic_drv.c
@@ -209,8 +209,8 @@ static void qaic_postclose(struct drm_device *dev, struct drm_file *file)
 	int usr_rcu_id;
 	int i;
 
-	qddev = usr->qddev;
 	usr_rcu_id = srcu_read_lock(&usr->qddev_lock);
+	qddev = usr->qddev;
 	if (qddev) {
 		qdev = qddev->qdev;
 		qdev_rcu_id = srcu_read_lock(&qdev->dev_lock);
-- 
2.53.0

