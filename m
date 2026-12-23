Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89FED606A33C
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 09:02:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oRlyX8Hd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED09D10E338;
	Wed, 23 Dec 2026 09:02:07 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 64A3110E338
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 09:02:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=r5
 67DGrsQPX/1BGHH8t+8qgf+j2JbuHCjXdk+qEY/GU=; b=oRlyX8HdaGrGsw4oYp
 TY5wzW+7sHdQKn7VexaOeP4LDTPnwKDkLF/JTaF5i7jQCX/B88cVfzHvijUjpFSI
 obubEFyQJ+QbvxnAIdNikpdlvnIwQh6yj5+PzmKUe46sgh7+HFpY/IDE4OFxUgKn
 7ffrdLLjCyaDVAIGr+21YKHyY=
Received: from localhost.localdomain (unknown [])
 by gzsmtp5 (Coremail) with SMTP id QCgvCgDn76nwjStrd4+7NQ--.6331S2;
 Wed, 23 Dec 2026 17:01:38 +0800 (CST)
From: oushixiong1025@163.com
To: Thomas Zimmermann <tzimmermann@suse.de>
Cc: Dave Airlie <airlied@redhat.com>, Jocelyn Falempe <jfalempe@redhat.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Shixiong Ou <oushixiong@kylinos.cn>
Subject: [PATCH] drm/ast: Add 1920x1080 mode with negative vsync
Date: Wed, 23 Dec 2026 17:01:35 +0800
Message-Id: <20261223090135.552482-1-oushixiong1025@163.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: QCgvCgDn76nwjStrd4+7NQ--.6331S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WFy5Xry5Zr4xWrWUtF43KFg_yoW8JFyxpr
 47K3sYgFyrJ3ySvayxCa4UZF45Ja1FvFWSgw4jgw1v9w1Duryqgry5tay5J34kJr43CFy8
 t3Z7Kr18Jan7Zr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jYD73UUUUU=
X-CM-SenderInfo: xrxvxxx0lr0wirqskqqrwthudrp/xtbC-hJFVGsrjfIQ6QAA37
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Shixiong Ou <oushixiong@kylinos.cn>

ast_vbios_find_mode() skips a mode if its sync polarities differ from
the ones in the mode table. res_1920x1080 only has SyncPP, so a display
that describes 1920x1080 as +hsync -vsync, as the Lenovo TE23-10 on an
AST2500 does, never gets FullHD offered.

Add the SyncNP entry, like the tables for 1600x900 and 1440x900 already
carry both polarities.

Signed-off-by: Shixiong Ou <oushixiong@kylinos.cn>
---
 drivers/gpu/drm/ast/ast_vbios.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/ast/ast_vbios.c b/drivers/gpu/drm/ast/ast_vbios.c
index 0953e6dd3976..c704864f8b40 100644
--- a/drivers/gpu/drm/ast/ast_vbios.c
+++ b/drivers/gpu/drm/ast/ast_vbios.c
@@ -107,6 +107,9 @@ static const struct ast_vbios_enhtable res_1920x1080[] = {
 	{ 2200, 1920, 88, 44, 1125, 1080, 4, 5, VCLK148_5,	/* 60 Hz */
 	  (SyncPP | Charx8Dot | LineCompareOff | WideScreenMode | NewModeInfo |
 	  AST2500PreCatchCRT), 60, 1, 0x38 },
+	{ 2200, 1920, 88, 44, 1125, 1080, 4, 5, VCLK148_5,	/* 60 Hz */
+	  (SyncNP | Charx8Dot | LineCompareOff | WideScreenMode | NewModeInfo |
+	  AST2500PreCatchCRT), 60, 1, 0x38 },
 	AST_VBIOS_INVALID_MODE,					/* end */
 };
 
-- 
2.25.1

No virus found
		Checked by Hillstone Network AntiVirus

