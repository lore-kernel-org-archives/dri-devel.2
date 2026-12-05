Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F292A606A330
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 12:58:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=I1PX0f28
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B32E10E0EF;
	Sat,  5 Dec 2026 12:58:10 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 33C6010E0EF
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 12:58:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=Subject:Cc:To:From:Reply-To:Content-ID:
 Content-Description:In-Reply-To:References;
 bh=xKTmwPWhrOYjfnRwugTEIZfO2aAsNUiYiMPVqRxPopA=; t=1796475484; x=1797685084; 
 b=I1PX0f28A6cWgvRGphdny+KTcyjmHJhhF0r079O+5JcngV0MHOS9GqnBCYZthJabiqSuzcY0LUw
 xY8PzGVqrRjg063SQHSvs6zSt5kK40zhtRX0d4sNf1Y9U/bDIPgvpQKRqdfmYlmq8WZL0ukCABZPo
 xECMkZDvVOOHC5fmzic6wveX8N/T5i4KuTT3TlJIDSrrhCq/hfuQDLQ10+rryon+m7DcgLWh3fxhp
 l0V7MBy/zgbK5ThxOCSQW1Ium5RnhHYCit0YlCeo/Wd8zARpZG0oRbhIKBzLl+mjfdJIQ90N+uYmw
 JNAK8PpGMdEJ0vYsq0EKUgdO5bnJvVUkEUiw==;
From: Andreas Kemnade <andreas@kemnade.info>
To: junjie.cao@linux.dev, lukapanio@gmail.com, lee@kernel.org,
 danielt@kernel.org, jingoohan1@gmail.com, deller@gmx.de,
 mitltlatltl@gmail.com, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org
Cc: Andreas Kemnade <andreas@kemnade.info>
Subject: [PATCH] backlight: aw99706: Fix initial backlight state
Date: Sat,  5 Dec 2026 13:57:34 +0100
Message-ID: <20261205125734.97403-1-andreas@kemnade.info>
X-Mailer: git-send-email 2.47.3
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Backlight does not set its default state initially, So it suddenly gets
turned on after suspend but stays initially disabled.

As the backlight is generally not unregistered after i2c errors whilst
updating status, do not return an error here, either. As with other i2c
errors during backlight status update, there might be a state
inconsistency.

Fixes: 147b38a5ad068 ("backlight: aw99706: Add support for Awinic AW99706 backlight")
Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
 drivers/video/backlight/aw99706.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/video/backlight/aw99706.c b/drivers/video/backlight/aw99706.c
index f898df0d4ed15..9ef9ee47a4df5 100644
--- a/drivers/video/backlight/aw99706.c
+++ b/drivers/video/backlight/aw99706.c
@@ -654,6 +654,8 @@ static int aw99706_probe(struct i2c_client *client)
 
 	aw->bl_dev = bl_dev;
 
+	backlight_update_status(bl_dev);
+
 	return 0;
 
 err_power_off:
-- 
2.47.3

