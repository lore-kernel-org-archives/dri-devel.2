Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A34FC606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:47:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ya.ru header.i=@ya.ru header.a=rsa-sha256 header.s=mail header.b=Rf4a/+1N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7805910FC6C;
	Tue,  8 Dec 2026 15:45:08 +0000 (UTC)
X-Greylist: delayed 477 seconds by postgrey-1.36 at gabe;
 Mon, 07 Dec 2026 10:48:05 UTC
Received: from forward202a.mail.yandex.net (forward202a.mail.yandex.net
 [178.154.239.91])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 29FCB10E572
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 10:48:05 +0000 (UTC)
Received: from forward105a.mail.yandex.net (forward105a.mail.yandex.net
 [IPv6:2a02:6b8:c0e:500:1:45:d181:d105])
 by forward202a.mail.yandex.net (postfix) with ESMTPS id 7B40382D8F
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 13:40:06 +0300 (MSK)
Received: from mail-nwsmtp-smtp-production-main-66
 (mail-nwsmtp-smtp-production-main-66.yp-c.yandex.net)
 by forward105a.mail.yandex.net (postfix) with ESMTPS id 85DC1147EFE;
 Mon, 07 Dec 2026 13:40:02 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-66 with ESMTPSA id
 xdNLcMtf80U0-Kch07GUf; Mon, 07 Dec 2026 13:40:01 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ya.ru; s=mail;
 t=1796640001; bh=7w4O+wK6YFTocHkPKY4tFSjc8HzpZWxIoQyhcIgU7DM=;
 h=Message-ID:Date:Cc:Subject:To:From;
 b=Rf4a/+1NiNexeXXXiFFtOP1tW3+g6R3YoEJ0n8/oC9FVeC3/Kb1EBGt0JSY7Yqw+m
 ID8z4nXeWjFfhtiU5WTahMsZrqMMWfrpdCGLf1EIIAZiCGb2ysM3q8eJ3+8xxNMUrw
 atK+p3HBh7rxxYKSOAJCvQd+GrVyNW8KtyDp1iFY=
Authentication-Results: mail-nwsmtp-smtp-production-main-66;
 dkim=pass header.i=@ya.ru
From: Alexandr Pogorelov <nert81i@ya.ru>
To: andy@kernel.org,
	gregkh@linuxfoundation.org
Cc: dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 linux-staging@lists.linux.dev, Alexandr Pogorelov <nert81i@ya.ru>
Subject: [PATCH] staging: fbtft: fix alignment in write_reg() call
Date: Mon,  7 Dec 2026 15:39:34 +0500
Message-ID: <20261207103934.2020368-1-nert81i@ya.ru>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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

Align the second line of arguments with the open parenthesis in the
write_reg() call inside init_display() to fix the following checkpatch
warning:

CHECK: Alignment should match open parenthesis

Signed-off-by: Alexandr Pogorelov <nert81i@ya.ru>
---
 drivers/staging/fbtft/fb_tinylcd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/fbtft/fb_tinylcd.c b/drivers/staging/fbtft/fb_tinylcd.c
index afa8f1c74..d58b12472 100644
--- a/drivers/staging/fbtft/fb_tinylcd.c
+++ b/drivers/staging/fbtft/fb_tinylcd.c
@@ -38,7 +38,7 @@ static int init_display(struct fbtft_par *par)
 	write_reg(par, 0xE5, 0x00);
 	write_reg(par, 0xF0, 0x36, 0xA5, 0x53);
 	write_reg(par, 0xE0, 0x00, 0x35, 0x33, 0x00, 0x00, 0x00,
-		       0x00, 0x35, 0x33, 0x00, 0x00, 0x00);
+		  0x00, 0x35, 0x33, 0x00, 0x00, 0x00);
 	write_reg(par, MIPI_DCS_SET_PIXEL_FORMAT, 0x55);
 	write_reg(par, MIPI_DCS_EXIT_SLEEP_MODE);
 	fsleep(250);
-- 
2.56.0

