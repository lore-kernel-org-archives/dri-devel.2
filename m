Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4DD4606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:48:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qclAtKyt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 37BB910F159;
	Wed, 23 Dec 2026 08:48:46 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7D21110E1DE
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 12:05:44 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4ec860521d9so542987f8f.3
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 04:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797941143; x=1798545943; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=k6QAuPg7DUgHjuaL8VjiJtnpjmpZaZjDxpp97T12K/g=;
 b=qclAtKyt/loNMSVZLn9G15AMOVi18AAoXPoQlCnOgWXC22raxNqEX/PXe1D/ftGM+V
 sGQK4rChbR/OFem7ffG0VwhLyZzfGlcPSG7KePUC6stxCksrm5DXrQdBwblWRel9ELND
 VjrAC9GifYVjiOj//e8mySI7zXGhT77CbVP0C6JgCC87kl97mj4u7k5BtoyYWMh63JvP
 t1l/zzq3XW/iN0CYPQm6TDL80ZvSa4jPbaBdd8jDhSzCtVvtkaEl2anD8Sc5z70ASQ6+
 SZUr++ITatMzelnEVehTn1nT6Pduri4m07GICXTo4owkyHnIbb8UNi/OGKhp/bruaOKl
 g2bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797941143; x=1798545943;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=k6QAuPg7DUgHjuaL8VjiJtnpjmpZaZjDxpp97T12K/g=;
 b=NMRA6wkJcIitcy9xdGwx6e6dCdmLh1658DIFeWPDfCX/piF8XLegTwMwX6QadVX7Fx
 ahLHLJJ05e+GUDYFvq0JfuObhSIdps3e069Ucsl3mT3KmvjUTnkyJCrJErD4pJahMOlM
 IGiMFG2sdRaZDTc/EGWEjyaTOneH663LKP3UPWM5yhvAbmN09Ilzshef5VlTLgLgpwGE
 fqwwKK1ACB8iJ4hs0SYbPJZKDIw8da0pMoxgUC4SQWD+IQNoZnCocUBuciBFIbWYh1D2
 BKHGIOnyNBMEBao2gfVUHpulgzXsYYvhudP2kZi+W2B7L4HSw3sSO2yxYgvWnQQWX+Le
 twXg==
X-Gm-Message-State: AB4q+uFp/llbpVYdYh8SeUbF9cGKkU5CeeYe4U9gjebCYzucwqEJ8z3l
 +XQP/Wws5tQGFdxW2+A1/a+y8dV88VnkZkuce0KkQtVjUA7NiuNIVLXh
X-Gm-Gg: AZFdTZdyN/vS9akYCqZDoJ3CCHDaAe1Llfff1PyYthM9eHPz5pkZ0OsFjPPt7Zuqe1k
 nHzTJRuViskjMwdVs55weC4q1Ws/R2xVz3RaxM6uwKedaHwgwruwepiGETLeDG7gE/I+z5ORC47
 X8cPXkBgoiUBvyKIWoQ7qDS0XupNnIpCeN+98l7/TjiwF9V4fNEg7CfybM5wuBFJ5gsHRvHJin6
 Fii3bZnhu2Q2LTUcwbro8M04dvdBLLfaI3jBxSIS9vyBFw0kWKuwLtQelxdOGZCPbUip/gpp/pV
 P2eYRHndQl4TGUSTLc/tabyprQ/7eZx9a1d34LwlRZNQULfYUhfB3eTilzD9cvEPc2Vttt4e5Gk
 VE4xK8901hj2mo9UGtZ+Axfhp7/j5Jf4jgbwXsBATeEPIN5o5bYnrZ0VkRiRBgxMEayR9PBKfQ4
 YIqguGOKbUVM0rZXxuoydRFrdPWBYyFoMWH00TaIHvQE9C83yYZnmLQkaTYGcOqTFNs6XBnwLM1
 dyyP+lv36F+TT/l2UsR0+jaSr18YA4Xy8BtgXk9DZWtPT0AELD92LiSOVlAhgRwlxhwSDxjCu0E
 dGr0eIwK9ySg4z06ISIY8Sx9OE6uU6YSrk9bDcceUSiYNy+ItqC31MyDfDBZ8HszNgB70ssGcw6
 nWIX49i9FoFdFK/i7ilL6UL6Zej5pKuP05q48/3jfwb7WtGUf4bDLfQ==
X-Received: by 2002:a05:6000:184d:b0:4ef:fb02:713b with SMTP id
 ffacd0b85a97d-4effb7a23cemr3299803f8f.2.1797941142776; 
 Tue, 22 Dec 2026 04:05:42 -0800 (PST)
Received: from lorenzcoder.home (217-149-165-214.nat.highway.telekom.at.
 [217.149.165.214]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee19de514sm22979409f8f.35.2026.12.22.04.05.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 04:05:42 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 linux-staging@lists.linux.dev, Lorenz Barta <lorenz.b.barta@gmail.com>
Subject: [PATCH] staging: fbtft: align arguments with open parenthesis
Date: Tue, 22 Dec 2026 13:05:16 +0100
Message-ID: <20261222120516.21812-1-lorenz.b.barta@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 23 Dec 2026 08:44:22 +0000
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

Fix alignment of arguments on the second line of write_reg() in
init_display() to match the open parenthesis and clear checkpatch.pl
warning.

Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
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
2.53.0

