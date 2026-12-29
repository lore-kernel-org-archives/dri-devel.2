Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1D26606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KgRY42VO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2C71710EBBB;
	Tue, 29 Dec 2026 16:37:08 +0000 (UTC)
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com
 [209.85.214.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0982710EBBB
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 16:37:02 +0000 (UTC)
Received: by mail-pl1-f173.google.com with SMTP id
 d9443c01a7336-2f7656669f6so36925135ad.3
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 08:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798562221; x=1799167021; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=MMMdgqkFzyeHrDOu0zxH6Qptvtd5S1EYDhGi4ByUQoo=;
 b=KgRY42VO43e3dC/XFar5xGil3mNLhDIBxWKkX98J3qzUu0sy+BEnEsTQzUkKZolNF8
 b2snwDZs0JdVLaZWYEzzj0I4glG33BPJUCBMIf2lu8zvZburdg4r6oYASD2HOwfd60uV
 V6VQPVQpttfhUTcBEaOEPJwmWKkB0D12wNVfMcMFPTEmabbxMdUP6RFNRQjLXTVQQ/bf
 tiZ5oDtf9/pddh9dN6mstEAoNysLLHoehvhtj8nMfK4PX82DfPh232WsVObkqUV6Zwd3
 hUq3Jg2gt7ydXNrdrqwuv38rSvjsfHmU9WZ2DN5ukvghvdBZaWiHeOpepLF/wFs2y0mu
 Z2Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798562221; x=1799167021;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MMMdgqkFzyeHrDOu0zxH6Qptvtd5S1EYDhGi4ByUQoo=;
 b=hy26ZhgALj8cFyWvwJKpkDzfe76F5UiUZ3To3VdqZO6W6Kud7PWHxKPfzlPGHNE6h3
 O0PGdnzJuSm8yQJuACk/Dg2Y3m62gsQIGTROruIffqZR4PnsZwmLTSAp/E5aXuqnI8YT
 Me96yMTHKCipuxy6+57gyM+9DLwAiforabTW9Q60B+06CY+0EnEVpdoAPzr6vY82AjnS
 VEng78Dd+axBxfXMiCq7UET0WjEEy+G9PnvFIZUfvdmxhvfpY5cjyMvdT0fhKn/2Rk8Z
 ObCZkXRrTcsDL6SE8jr2B3mFxL+jpm8DckLxVAcdghaAd1cDzKegS4TNHd08CTXzd0MX
 ygaQ==
X-Gm-Message-State: AB4q+uEZPrYIOQegT8G6wA0BOFpDqtv6W535Qi6zDmx+7L7qqWklpt5m
 HSDL2uYoLpcBfmWk+y+H0t33GJzrJqzWp0+UPOFHn9oAsTe0u0P7aS7C
X-Gm-Gg: AZFdTZfuGSUAnKtqO5Fl3hJinqpuWwDa2DirIvs55NCxkJejOZybJdz6Fm12Qi+LxQr
 7ZcNhsnGd7Xb8FquWcN0wKLpd76JMMJapXFm6m4SWDkC+ArcD23eEXTSHGMJjIZX7/R48/ZATZF
 8RdFzKA5Nxg/2XYhQPMGkYMTtz7+c6iwEtKeB3Aq6fKeJqhOGoiDBQfHMHps/TGV6prvjUD/nj9
 9Kj4J88ZyqcZRHkhU2MlRCJvg44qhHGl0mFiVTpUP+UWZ4yv8jsFODln2T/Nks9+cllA3UUAnlp
 a+mQbuz8lN+4iC2mhj64m/0v4XEVhopmuUJ7G0Tt10MJI68nxgFoMSxC0lglEod2MdW3v30Gi5o
 8PYEe9tUhbeBIBLePbZqe4afvDGFmgC8wfRWCn/1gZISgrvDCvCQaH4qRhzWxMckInWy0BvJCfi
 XDWVwGJyxqe/cGxwMMOt4JmNVd36TXrXCDez2cISfNm3lCnYPNW0i3IQWDabVtuFp1vZOuLADMj
 oxp5IpeTEUhZBX183aATwo/uow4oBUZl8NoWP/ByOWK610OH1zDp4tsJJvjGg9r32+3i8Q93vSX
 1DaBulILRiWgsNpfF0OYM85XAt9pWDvcgu8T+Uwplw1et3Z2W+aYraBKHIMvVisqJyAVAjlZWlG
 u0DT4rTgKqwtx9u4DLR8YmmjKb7F0f9RDSqu4cXIqzmaJDK6truWZWMoGbLv7MjwD8hTPd28YCC
 8+dJmBHPPztwFnlmUuUAs=
X-Received: by 2002:a17:903:9cc:b0:2f7:3e9b:c618 with SMTP id
 d9443c01a7336-2f77237aea9mr228605675ad.14.1798562221197; 
 Tue, 29 Dec 2026 08:37:01 -0800 (PST)
Received: from prim-reaper ([2405:201:4014:50a5:7421:b53f:4be7:fcb6])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a52c7ebsm212571785ad.73.2026.12.29.08.36.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 08:37:00 -0800 (PST)
From: Tegan Jain <teganjain527@gmail.com>
To: andy@kernel.org,
	gregkh@linuxfoundation.org
Cc: dri-devel@lists.freedesktop.org, linux-staging@lists.linux.dev,
 linux-fbdev@vger.kernel.org, Tegan Jain <teganjain527@gmail.com>
Subject: [PATCH v2] staging: fbtft: fb_ra8875: fix newlines in dev_err()
 messages
Date: Tue, 29 Dec 2026 22:06:30 +0530
Message-ID: <20261229163630.17610-1-teganjain527@gmail.com>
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix two missing backslashes and one missing newline in dev_err() messages.
Reduce an extra exclamation point in one of the messages.

Signed-off-by: Tegan Jain <teganjain527@gmail.com>
---
Changes in v2:
 - End sentences with a full stop.
 - Drop one of two exclamation marks in an error message.

v1: https://lore.kernel.org/linux-staging/20261223195533.698589-1-teganjain527@gmail.com/

 drivers/staging/fbtft/fb_ra8875.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/fbtft/fb_ra8875.c b/drivers/staging/fbtft/fb_ra8875.c
index 0ab1de6647d0..341d7a164ae5 100644
--- a/drivers/staging/fbtft/fb_ra8875.c
+++ b/drivers/staging/fbtft/fb_ra8875.c
@@ -143,7 +143,7 @@ static int init_display(struct fbtft_par *par)
 		write_reg(par, 0x1E, 0x00);
 		write_reg(par, 0x1F, 0x01);
 	} else {
-		dev_err(par->info->device, "display size is not supported!!");
+		dev_err(par->info->device, "display size is not supported!\n");
 		return -1;
 	}
 
@@ -204,7 +204,7 @@ static void write_reg8_bus8(struct fbtft_par *par, int len, ...)
 	ret = par->fbtftops.write(par, par->buf, 2);
 	if (ret < 0) {
 		va_end(args);
-		dev_err(par->info->device, "write() failed and returned %dn",
+		dev_err(par->info->device, "write() failed and returned %d\n",
 			ret);
 		return;
 	}
@@ -223,7 +223,7 @@ static void write_reg8_bus8(struct fbtft_par *par, int len, ...)
 		if (ret < 0) {
 			va_end(args);
 			dev_err(par->info->device,
-				"write() failed and returned %dn", ret);
+				"write() failed and returned %d\n", ret);
 			return;
 		}
 	}

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.98.0

