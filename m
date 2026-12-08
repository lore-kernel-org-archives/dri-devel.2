Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76648606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:43:53 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D9EEF10FBD5;
	Tue,  8 Dec 2026 15:43:44 +0000 (UTC)
X-Greylist: delayed 553 seconds by postgrey-1.36 at gabe;
 Tue, 08 Dec 2026 12:10:03 UTC
Received: from air.basealt.ru (air.basealt.ru [193.43.8.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3A56110FA32
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 12:10:03 +0000 (UTC)
Received: from localhost (broadband-46-242-4-129.ip.moscow.rt.ru
 [46.242.4.129]) (Authenticated sender: gremlin)
 by air.basealt.ru (Postfix) with ESMTPSA id E89E223381;
 Tue,  8 Dec 2026 15:00:45 +0300 (MSK)
Date: Tue, 8 Dec 2026 15:00:45 +0300
From: "Alexey V. Vissarionov" <gremlin@altlinux.org>
To: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
Cc: Carl Vanderlip <carl.vanderlip@oss.qualcomm.com>,
 Oded Gabbay <ogabbay@kernel.org>, Lizhi Hou <lizhi.hou@amd.com>,
 Youssef Samir <youssef.abdulrahman@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 lvc-project@linuxtesting.org
Subject: [PATCH] accel/qaic: check user_msg before dereferencing
Message-ID: <20261208120045.GA5393@altlinux.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=koi8-r
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:14 +0000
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

user_msg is dereferenced at least in decode_status() later

Fixes: ab243f74ab40 ("accel/qaic: Address potential out-of-bounds read in resp_worker()")
Signed-off-by: Alexey V. Vissarionov <gremlin@altlinux.org>
---
 drivers/accel/qaic/qaic_control.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/accel/qaic/qaic_control.c b/drivers/accel/qaic/qaic_control.c
index 2ccc55486aac0794..b40c047ec165d1f3 100644
--- a/drivers/accel/qaic/qaic_control.c
+++ b/drivers/accel/qaic/qaic_control.c
@@ -977,10 +977,11 @@ static int decode_message(struct qaic_device *qdev, struct manage_msg *user_msg,
 	    msg_hdr_len > QAIC_MANAGE_MAX_MSG_LENGTH)
 		return -EINVAL;
 
-	if (user_msg) {
-		user_msg->len = 0;
-		user_msg->count = msg_hdr_count;
-	}
+	if (!user_msg)
+		return -EINVAL;
+
+	user_msg->len = 0;
+	user_msg->count = msg_hdr_count;
 
 	for (i = 0; i < msg_hdr_count; ++i) {
 		u32 hdr_len;


-- 
Alexey V. Vissarionov
gremlin נעי altlinux פ‏כ org; +vii-cmiii-ccxxix-lxxix-xlii
GPG: 0D92F19E1C0DC36E27F61A29CD17E2B43D879005 @ hkp://keys.gnupg.net
