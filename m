Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 085D2606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T3+hP/4a
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6667510F5ED;
	Mon,  7 Dec 2026 19:18:29 +0000 (UTC)
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com
 [209.85.128.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CBD6010F5EC
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 19:18:22 +0000 (UTC)
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4a5b2be99a8so25942565e9.2
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 11:18:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796671101; x=1797275901; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=e7LIQzyWaY2qSufJP+ZB4coRNYnrWTnWlL2S1n74oCw=;
 b=T3+hP/4ar+tMAmPmKGibmWXooTfcS0MPcq1cp1YTz8DbOtCis3xS1ayVkZlWxEezFE
 D53Ecueu8RBs+fjBSnmOrVJmV52Obvea4XoCl5In1BNOdk8ux20yrGgxMyMPKg6k321x
 7a05O0Kdr2TKacxoUwKVZ8DZKSBJQF0OOy0PXJIow8fkJ+78rueXzBl3Sdl7qCw9yH+l
 6zaX/3kuZ4BbL/N1REZNeTGUMahI3XQS2ihxYtJQ5h0p5nyrLweOu+Plo/GLtUtTPRYQ
 gXcsaS2kseJ1xNLWs7gxei9qV9bUP0xaaFD7apGTYzp3Y2VsrkGz+cjI5Fc1noPUWd+A
 3leQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796671101; x=1797275901;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=e7LIQzyWaY2qSufJP+ZB4coRNYnrWTnWlL2S1n74oCw=;
 b=SNq8hWrazR70eiT8Uw4+3qdm99CsE6KA4m7pAVSXY4hPuKGU9vSjPg04GWCj9JlLfi
 R6i9YQY3UbJxxxlNnwalEIP8muPNo6eH8Inh6EHyzvy0Q5oPU7H83QItpU68nQUZ0RDH
 hau8QadqYBhp5mQBaxslTvPgJHbzWhok3iaYCmjOgyVmpiF+3qHYXElPkjBkjgjy+LG+
 jh7NGhYLcMlslGAJMhu2u02cN4d3MWP0lr0Kk5vNeg4XlHMML5bJR/XML+gWA6cwiVZL
 Cl+QX7lADDBbXRa4qcgKkbo6O4P3XEQ/UmJyAcenMSMUw0Ectp4cYVAcpoWg5ZBEXcEZ
 /t2A==
X-Forwarded-Encrypted: i=1;
 AL+hErFX+AaUBc6CDcNUM30VMniBdmrMRBvNfjqC1Wu+v3zItnXR08xKqXKh55s/pigU3+9scGJlfJegEvQ=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z++8qQbRUcfIUAjUfu+CaoxtESRI9PMGrxIdH/kqSwIBP7t1esW
 kJmHniB+3NuhIz5XGjrhbU2UHNI067Hh16VfG5yKmu0Hn3rOS/Q4eV74
X-Gm-Gg: AZFdTZfpzDbbhkK7J6Br8dkNV0lLFYmBICRuoOt7WzeYY/N/JuoiFT+RL64JkR7BZtj
 59iBw4xGMsEXMHkUeZ6OnBewqlhpk8i3i4L61RbmH3BLzuPEMwkyNAqwfM5L+CkB8OuIM5FyrCX
 vpKoaKJ7LtOaS/HwR8wX+T9qLGfpx4cMYpQxf8BdYjG4yfYcF6+clVGrJbOzVTI0+l8v0xbQqUF
 7j4BAyFUdo/SePU/8GCjMov1xFssADui2Yi/xW81GLYkk0kKBnTOmph60Z4kou7sg4OkOv/D3jO
 ulT9R2BUCJdOK+K5l4QNid7R/+dJyi7udzbG66UESP6R51MbX7PWqRvc9nPlwxnPU/F0l7kIEKZ
 0tDk60eMNOR5bcgG33KBrllgo5hh9juSm+dhvZxjRZhftSwWqAr/elrBvdHABUEUdZS7CbmcIh/
 Sz/DMgVsVEn2iR6Xf47HXVc1xGfaxaynizJ9z+GwybL98UIJreewUpqerH3nuEWe8E35zSMYCzk
 KVcw1/KnBjGyymVzE6Wz09frTtNmq0bfV9c+1JtwPuqpEMmAfb5X0iFIcRpv9tE1BSdW7bZruDE
 JvTnLUB+puoDJKUvdHiHs6ee4d0XjfbIHLee7aGbDg==
X-Received: by 2002:a05:600c:4f84:b0:4bb:6752:8400 with SMTP id
 5b1f17b1804b1-4bbeb8d0df0mr241883875e9.17.1796671101027; 
 Mon, 07 Dec 2026 11:18:21 -0800 (PST)
Received: from IsoOmenaM3 ([91.136.216.173]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc074551d8sm3035665e9.4.2026.12.07.11.18.19
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 11:18:20 -0800 (PST)
From: Mika Tammi <mikatammi@gmail.com>
To: Lucas Stach <l.stach@pengutronix.de>
Cc: Russell King <linux+etnaviv@armlinux.org.uk>,
 Christian Gmeiner <christian.gmeiner@gmail.com>,
 Gert Wollny <gert.wollny@collabora.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, etnaviv@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH RESEND] drm/etnaviv: Run the PPU flop reset on the i.MX 8M
 Plus NPU
Date: Mon,  7 Dec 2026 20:18:19 +0100
Message-ID: <20261207191819.58264-1-mikatammi@gmail.com>
X-Mailer: git-send-email 2.54.0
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The vendor driver runs its flop reset every time it initialises a VIP
core that lacks one of three hardware fixes (EVIS2_FLOP_RESET_FIX,
USC_EVICT_CTRL_FIFO_FLOP_RESET_FIX, USC_ASYNC_CP_RTN_FLOP_RESET_FIX in
its feature database). The NPU of the i.MX 8M Plus (model 0x8000,
revision 0x8002) lacks the two USC ones, and is not in etnaviv's
table.

Without the reset, the first job after the NPU has powered up can hang
it, with its memory controller left busy. With the reset, no hang was
seen anymore in extensive testing.

Add the NPU to the table.

Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
Resend: the first copy, of 2026-12-06, did not reach the lists, as I was
not subscribed to them then. No changes.

Claude Fable 5.2 was used in the process.

Tested on an i.MX 8M Plus with v7.4-rc5: jobs that hung the NPU as its
first job after a power-up, about once in a hundred power-ups, did not
in several thousand power-ups with the patch, and Mesa's Teflon tests
run through. Reproducers are available on request.

 drivers/gpu/drm/etnaviv/etnaviv_flop_reset.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/etnaviv/etnaviv_flop_reset.c b/drivers/gpu/drm/etnaviv/etnaviv_flop_reset.c
index eb4b253ff..c15878d9a 100644
--- a/drivers/gpu/drm/etnaviv/etnaviv_flop_reset.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_flop_reset.c
@@ -141,6 +141,11 @@ static const struct etnaviv_flop_reset_entry {
 		.chip_model = 0x8000,
 		.revision = 0x6205,
 	},
+	{
+		/* VIPNano-SI+, the NPU of the i.MX 8M Plus */
+		.chip_model = 0x8000,
+		.revision = 0x8002,
+	},
 };
 
 bool etnaviv_flop_reset_ppu_require(const struct etnaviv_chip_identity *chip_id)
-- 
2.54.0

