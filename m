Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A98606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:31:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=Q1pXrGn9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2070410E812;
	Tue, 22 Dec 2026 13:31:03 +0000 (UTC)
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com
 [209.85.214.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8485710E812
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 13:30:56 +0000 (UTC)
Received: by mail-pl1-f181.google.com with SMTP id
 d9443c01a7336-2f721f49a7eso4956125ad.1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 05:30:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tle.id.au; s=google; t=1797946256; x=1798551056; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=FHeqCWyHpAZx/DQxyZygKtK16Xs3y8Po2mFyQguF0xI=;
 b=Q1pXrGn9LHZQoEoSvAL366mQoZ56sTRrEh+j1BOwYF8RRKPc1dq+GHSxSmZuSeGrKD
 rJVT33MKPEKy4xW12h1adUtxg58dzM2+kyl6sU1Z9zxoVkrWfIZ4sXNajdCs++kwxNGK
 oQfLPYBq+3UYp6OhGoVtXmq0Ij0alUrje0pg1Pi8oYodb7LliYSWE9OeHUsMNtQIbBJ/
 +tTJqDe6SCBxJGs5wFUR751nPXi5V5l1651ngPocmYSWR/jHiTEEp9rApAnH7QbgBWxB
 lpS7cbNQLh6+lqgEJs6/1IXnElTEQFosAfpDYe/1+rHjqCWc+peAdQN6IQ0tLmrYI6yH
 eaeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797946256; x=1798551056;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=FHeqCWyHpAZx/DQxyZygKtK16Xs3y8Po2mFyQguF0xI=;
 b=orLzWuano5NNQXmDpHgw1Q4A0wE3+QSMqgKJsjPGO7JfIRG1oPTvgBWUr4scc7m5XA
 fsz3iYhZi+Rkg0leIeHYO8GN36Xjv6CaU52Eh7wMUQ3vU6WRCVTkHjyKi75MTrDq9DI3
 MfaITIygbVGmmV65t1zB8VOvgF+zle+4Rxpdh4Km6j1G2D2mGvvIffemRV8csn0R6VAN
 cx2Ox7OUcdIlqUmmxOXB0OWO4Rv4z5Rh+ZFGFwKoM0drwaZKHMKVPYa+fp3ptZNmoLSh
 9W6gmYH1/569DIGFjhbw+2pqyOyP/LTZBcP4SvJzZCnFh4fwhT7NX53yj/ZbXlnipFbM
 L5rA==
X-Forwarded-Encrypted: i=1;
 AL+hErHFHktH6BACEK8Lesyj/+mP+DRewHSwQTovyr5zkJTWOm+VBl1zxXrPYk+quozUnBZ6S2habk4K5dc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEHYz1xNAmP2Dbu8jrjqKMGa/3w9ICYMbNaGwEuNioB929+KPJO
 Vh996W7jfGggai7BqzWxjZEKUw03t1bzIBy08MVLTSn0zcwG2C4/YM/HRdw4l4glwVw=
X-Gm-Gg: AZFdTZd6OsZj3cXHfEL8IXt85+wxCALlyEwd0dbu1ZkbiLFZEB7YddHvw6ntE2HNHuu
 I/AEIbu1OCnmc1VwlmmJYleICdqqP5+/SpRd4XAdmEKltbVAFI15xscXJx3D/n9ft3PtvVBzleF
 HHG2tZoz7R6QdTuPAPEYvdQcT9WLr21xotE5R2npMCynHan4WH3S+x7SO9idqtMtC+OmQd18SE5
 cLqDJezzzHD2vzijI2Jjy14atyJRpcVBZ4jT1Yg6x/fJiDyZ6FqYqotwLF8VX4bo3BKef4QO231
 YlY0eaU4ZhB2eM1SW13OfiwuopSHPpwOczlZ6rZ5tOVMKfaoO0b78da2tpwDEcm3fKQM0QoyXM1
 Ry571IxZypNO8ys4/isjPvU2ReWyXWNooAon01Bb08j6svbtAY2UNwGU+n93xA6OYnGe8qQ4jCz
 aYbXOUImr2x17cEA74dKoy3BU9Vbn2namTSYHnR5xE3quCWYUzwHxz197ElJWp7KbeX8Fct21Gz
 wT5jDesgn8c7MGmlw5MXRqb6uM3FyakV1IFXlhn0Xh7u0h8tdM55KqVLOWwwlptTle7OFoAFwzW
 y/E5ryaJ8TdZZfR5jdZGAdkRRyfGOfOxqq9OdTsvcyzu6aZDyi3RDyetmGU+oo6i+WRt1mZv1AW
 bRQZa1VFpG3tjRwfR+RbcSU3JXXnMptj4LsBpN24XGOp0U7KDmXUyjfIUjxOhxP8kKyljM+eWEY
 cJX1f8VETlS25vkh4=
X-Received: by 2002:a17:903:2f8d:b0:2f7:41d6:23ad with SMTP id
 d9443c01a7336-2f7723e056cmr18454655ad.65.1797946255847; 
 Tue, 22 Dec 2026 05:30:55 -0800 (PST)
Received: from MacBookPro.lan
 (2403-4800-34cf-9200-e096-8d40-4dd5-751d.sta.dodo.net.au.
 [2403:4800:34cf:9200:e096:8d40:4dd5:751d])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462533ccsm8438144b3a.28.2026.12.22.05.30.51
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 22 Dec 2026 05:30:55 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: Thomas Zimmermann <tzimmermann@suse.de>,
 Jocelyn Falempe <jfalempe@redhat.com>, Dave Airlie <airlied@redhat.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Peter Schneider <pschneider1968@googlemail.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>, stable@vger.kernel.org
Subject: [PATCH] drm/ast: Fix the DVO and RAMDAC enable writes in POST
Date: Wed, 23 Dec 2026 00:30:45 +1100
Message-ID: <20261222133045.18532-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

Commit a9fb41b5def8 ("drm/ast: Clear preserved bits from register output
value") made __ast_write8_i_masked() clear the bits of the output value
that are within preserve_mask. Before it, the value was OR-ed into the
register as a whole, and seven callers depend on that: their value lies
within the mask they pass, so they have not changed the register since.

- VGACRA3 is written with a mask of 0xcf and a value of 0x80 to enable
  the DVO, in ast_2000_post(), ast_2100_post(), ast_2300_post(),
  ast_2500_post() and ast_init_dvo(). Bit 7, the DVO enable, keeps its
  old value.
- VGACRB6 is written with a mask of 0xff to enable the RAMDAC, in
  ast_2000_set_def_ext_reg() and ast_2300_set_def_ext_reg(). The mask
  preserves all of the register.

Pass masks that do not cover the bits to set. For VGACRA3 this is 0x4f,
which sets bit 7 and clears bits 5 and 4 as the code did before, and as
xf86-video-ast does with the same mask and value ("enable DVO,
single-edge"). For VGACRB6 it is the inverse of the value.

The writes are part of POST. The driver runs it at probe if VGA is not
enabled, at every probe of an AST2600 with ASTDP, and at every resume.
Nothing else in the driver sets the DVO enable, so a SIL164 transmitter,
or a DP501 with embedded firmware, is expected to get no signal after
POST. ast_2000_post() and ast_2100_post() can only reach the write at
resume: the chips they serve only detect a SIL164 when POST is not
needed at probe.

Tested on a Raptor Blackbird (AST2500, configured from the device
tree). VGA was disabled and the bits were cleared before loading the
driver, to make it run POST, and the registers were read back after it
had set a mode:

                         VGACRA3   VGACRB6 & 0x24
  v7.4                     0x08         0x00
  v7.4 with this patch     0x88         0x24

With __ast_write8_i_masked() as it was before a9fb41b5def8, VGACRA3 is
0x88 as well.

This covers ast_2500_post() and ast_2300_set_def_ext_reg(); the other
five writes are changed in the same way and are not tested. The
Blackbird's transmitter is an IT66121, for which the driver does not
enable the DVO, so the VGACRA3 values are from a driver changed to
select AST_TX_SIL164 for the test. The VGACRB6 values need no such
change. The effect on a display has not been observed: no machine with
a SIL164 was available.

Fixes: a9fb41b5def8 ("drm/ast: Clear preserved bits from register output value")
Cc: <stable@vger.kernel.org> # v6.12+
Signed-off-by: Trung Lê <8@tle.id.au>
---
 drivers/gpu/drm/ast/ast_2000.c  | 4 ++--
 drivers/gpu/drm/ast/ast_2100.c  | 2 +-
 drivers/gpu/drm/ast/ast_2300.c  | 4 ++--
 drivers/gpu/drm/ast/ast_2500.c  | 2 +-
 drivers/gpu/drm/ast/ast_dp501.c | 2 +-
 5 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/ast/ast_2000.c b/drivers/gpu/drm/ast/ast_2000.c
index 4cf951b3533d..9ba7a26c94ed 100644
--- a/drivers/gpu/drm/ast/ast_2000.c
+++ b/drivers/gpu/drm/ast/ast_2000.c
@@ -65,7 +65,7 @@ void ast_2000_set_def_ext_reg(struct ast_device *ast)
 
 	/* Enable RAMDAC for A1 */
 	reg = 0x04;
-	ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xb6, 0xff, reg);
+	ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xb6, (u8)~reg, reg);
 }
 
 static const struct ast_dramstruct ast2000_dram_table_data[] = {
@@ -139,7 +139,7 @@ int ast_2000_post(struct ast_device *ast)
 	} else {
 		if (ast->tx_chip == AST_TX_SIL164) {
 			/* Enable DVO */
-			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0xcf, 0x80);
+			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0x4f, 0x80);
 		}
 	}
 
diff --git a/drivers/gpu/drm/ast/ast_2100.c b/drivers/gpu/drm/ast/ast_2100.c
index 5cf8ad9c3446..6c73aecdc541 100644
--- a/drivers/gpu/drm/ast/ast_2100.c
+++ b/drivers/gpu/drm/ast/ast_2100.c
@@ -385,7 +385,7 @@ int ast_2100_post(struct ast_device *ast)
 	} else {
 		if (ast->tx_chip == AST_TX_SIL164) {
 			/* Enable DVO */
-			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0xcf, 0x80);
+			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0x4f, 0x80);
 		}
 	}
 
diff --git a/drivers/gpu/drm/ast/ast_2300.c b/drivers/gpu/drm/ast/ast_2300.c
index cbeac6990c27..1fcfd5be5ad9 100644
--- a/drivers/gpu/drm/ast/ast_2300.c
+++ b/drivers/gpu/drm/ast/ast_2300.c
@@ -69,7 +69,7 @@ void ast_2300_set_def_ext_reg(struct ast_device *ast)
 	/* Enable RAMDAC for A1 */
 	reg = 0x04;
 	reg |= 0x20;
-	ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xb6, 0xff, reg);
+	ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xb6, (u8)~reg, reg);
 }
 
 /* AST 2300 DRAM settings */
@@ -1320,7 +1320,7 @@ int ast_2300_post(struct ast_device *ast)
 	} else {
 		if (ast->tx_chip == AST_TX_SIL164) {
 			/* Enable DVO */
-			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0xcf, 0x80);
+			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0x4f, 0x80);
 		}
 	}
 
diff --git a/drivers/gpu/drm/ast/ast_2500.c b/drivers/gpu/drm/ast/ast_2500.c
index 03a67ec9684b..bafa31c0960d 100644
--- a/drivers/gpu/drm/ast/ast_2500.c
+++ b/drivers/gpu/drm/ast/ast_2500.c
@@ -566,7 +566,7 @@ int ast_2500_post(struct ast_device *ast)
 	} else {
 		if (ast->tx_chip == AST_TX_SIL164) {
 			/* Enable DVO */
-			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0xcf, 0x80);
+			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0x4f, 0x80);
 		}
 	}
 
diff --git a/drivers/gpu/drm/ast/ast_dp501.c b/drivers/gpu/drm/ast/ast_dp501.c
index 6d6ccfad1415..beb373c3e13a 100644
--- a/drivers/gpu/drm/ast/ast_dp501.c
+++ b/drivers/gpu/drm/ast/ast_dp501.c
@@ -408,7 +408,7 @@ static bool ast_init_dvo(struct ast_device *ast)
 	ast_moutdwm(ast, AST_REG_SCU02C, scu02c);
 
 	/* Init VGA DVO Settings */
-	ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0xcf, 0x80);
+	ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0x4f, 0x80);
 	return true;
 }
 

base-commit: 56077dbc85d0f998062d59b2ae44ca01bcfbe7d4
-- 
2.56.1

