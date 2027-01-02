Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E482F606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 00:12:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kaitmazov.com header.i=@kaitmazov.com header.a=rsa-sha256 header.s=key1 header.b=DimW26Gk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B54310EAAB;
	Sat,  2 Jan 2027 00:12:31 +0000 (UTC)
X-Greylist: delayed 306 seconds by postgrey-1.36 at gabe;
 Sat, 02 Jan 2027 00:12:24 UTC
Received: from out-190.mta1.migadu.com (out-190.mta1.migadu.com
 [95.215.58.190])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7515F10EAAB
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 00:12:24 +0000 (UTC)
X-Envelope-To: dri-devel@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=fx4pO3piN800mYvpL/J7yWOEss2n52pS3cDEZGP/XKo=; 
 c=simple/simple; d=kaitmazov.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798848742; v=1; x=1799453542;
 b=DimW26GkYyVmWouz9Lwj1kBXRk2/yxQlPk34/DqaZNrrxlpSZ2/JkoCA6J5Ct41mEb8KEl2g
 ELCVrycIWeOisNC50kGRzjOKIc5Dmm8hSt/AOULN/f9mWeqAqMdB7RtATlWbf6e2kglq2jNEbA3
 gbd5lqTT0Rq6eVRTM06VGOzR0fqZUSAuOXOR4SCUVzFUOjBE0WKvIT+7CJeUZab+2wgb4Vw/iJn
 f8tRGqinXedo33p1DrQma/pQN7Z9AcP2CF18GL1Kg1SrZRH+++mrbrPO5yP0+fXoY22lLOmtOMM
 2RS/PugKjbxnXME+Tt6u7ZRowPxxB5l1A4AonXkQ0C8rw==
X-Envelope-To: dri-devel@lists.freedesktop.org
Received: by smtp.migadu.com with ESMTPS id 6a6057d03c625eca;
 Sat, 02 Jan 2027 00:06:15 +0000
X-Mizu-Trace-ID: 6a6057d03c625eca
X-Migadu-Flow: FLOW_OUT
From: Taimuraz Kaitmazov <taimuraz@kaitmazov.com>
To: Min Ma <mamin506@gmail.com>,
	Lizhi Hou <lizhi.hou@amd.com>
Cc: taimuraz@kaitmazov.com, Oded Gabbay <ogabbay@kernel.org>,
 "Mario Limonciello (AMD)" <superm1@kernel.org>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH] accel/amdxdna: Fix NULL dereference on mailbox workqueue
 failure
Date: Sat,  2 Jan 2027 03:06:09 +0300
Message-ID: <20270102000611.217809-1-taimuraz@kaitmazov.com>
X-Mailer: git-send-email 2.98.0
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
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When allocation of the receive workqueue fails, MB_ERR() reads
mb_chann->mb->dev to log the error. Since channel allocation was
split from startup, mb_chann->mb is only set after the workqueue
has been allocated.

This caused an Oops in xdna_mailbox_alloc_channel() during AIE2
runtime resume after creation of the rescuer thread returned -EINTR.
Subsequent attempts to open the device blocked.

Log the error through the parent mailbox's device instead. This also
avoids printing an IRQ number before one has been assigned.

Fixes: d5b8b0347fa8 ("accel/amdxdna: Split mailbox channel create function")
Link: https://github.com/amd/xdna-driver/issues/1840
Cc: stable@vger.kernel.org
Signed-off-by: Taimuraz Kaitmazov <taimuraz@kaitmazov.com>
---
Built amdxdna.o on drm-misc-fixes (x86-64, Clang 23.1.7, W=1).
A CPU test with a mock allocator checked that the error was logged
through the parent device, then allocated and freed a channel. It failed
on the unpatched tree and passed 32 failure/success cycles with the fix.
Not retested on hardware.

Related AMD staging change: https://github.com/amd/xdna-driver/pull/1925

An AI coding assistant helped trace the error paths, draft the change
and commit message, and prepare and run the CPU tests.

 drivers/accel/amdxdna/amdxdna_mailbox.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/accel/amdxdna/amdxdna_mailbox.c b/drivers/accel/amdxdna/amdxdna_mailbox.c
index c4701b2703d7..0264967ea584 100644
--- a/drivers/accel/amdxdna/amdxdna_mailbox.c
+++ b/drivers/accel/amdxdna/amdxdna_mailbox.c
@@ -536,7 +536,7 @@ struct mailbox_channel *xdna_mailbox_alloc_channel(struct mailbox *mb)
 	INIT_WORK(&mb_chann->rx_work, mailbox_rx_worker);
 	mb_chann->work_q = alloc_ordered_workqueue(MAILBOX_NAME, WQ_MEM_RECLAIM);
 	if (!mb_chann->work_q) {
-		MB_ERR(mb_chann, "Create workqueue failed");
+		dev_err(mb->dev, "Failed to create mailbox workqueue\n");
 		goto free_chann;
 	}
 	mb_chann->mb = mb;

base-commit: 4d4037e1b5ea09666552b2c8f4ee79b312c021d1
