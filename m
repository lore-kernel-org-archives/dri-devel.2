Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DEDB606A336
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:36:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Le815bNZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 129EE112C55;
	Fri, 18 Dec 2026 08:36:18 +0000 (UTC)
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com
 [209.85.221.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC12210F085
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 20:07:59 +0000 (UTC)
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4acb44dcd7bso906612f8f.0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 12:07:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797538078; x=1798142878; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=3rXtuD7UBP7jgbpktM1pHCYu/ZcdwKzAhVJ6T4bdCY4=;
 b=Le815bNZXa/1PlGyb8AP7RSwcGN03N1GgOBp/P2zfc1jriNCWWTJNqeKqQr34Ahgyv
 pxWL+Gw8suK0k3vfD+tudGmDkYDbfa/6RgtQBnh7PMR6PB/ArgGKhIJcHIP/3BOx8AUf
 Ps8zonvkb9koZOiIbyzD3RRkV3d5a7ul5aPGE2CElfT7vn8n4loDZ3v3OyhBISU7RzRy
 FZ+Mmz0Ne39xkSiE3GK0tDGwyAUD61u92vF1JQzhPyKv90Q7ykVf/zbQebfsLD4qy+Yd
 HQjgEAduvkbhqGBXh4AQ2WgZNFpJ+395Br6wJEGU9l486r/iSlkyJHbmdobzB+YOR1XK
 4bCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797538078; x=1798142878;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3rXtuD7UBP7jgbpktM1pHCYu/ZcdwKzAhVJ6T4bdCY4=;
 b=O7yuo1A/hS7MnnU+fExPARYJEBDqQyrhVH9XpVaieIiHY8w3rQQFPhmo2CA7myn9oi
 UszVBBsusQGxcdeLNnl7lm7D99FE7RRvy/10rlUv/bfmO6wSUXaonvilJaT23isTGXxR
 MvX5XRM354TW/7AIiAv3Kma/xskt6MPhCfSRw1Mi8u0cQvl+fa321HSfeeQ4akaME26i
 gTE9WebGOjoDS+UqbmvC+4B9sbHvWEasgbA/NFFZIdB9XN4AxOhWbN5hMklq7TdTwuwX
 mI+DjXt6SIBblTFlUJU5UVPv5Ykp59UNlFsKGbjrWfNNg0mS5/YlHO8/uT2IIjM0SWqJ
 1Kxw==
X-Gm-Message-State: AB4q+uHu7YO74WDqSn0He0YsH63PacYAk1wub/bzTEW20my7TJD03aiE
 yIixllHuqoJPJ6vHvt+IFI3sTKCrn6TggIMM+J8hmLtZq7Wjvc8byZVH
X-Gm-Gg: AZFdTZcVw/1OPHVQDjdIQqfupZWcUjznE7PpqDN1Wke9bB4QbEaKg/gQL+Gb/P4ciBr
 0JcKpYT7ozse/gZqNBSNwQoLB7GjAT+b+ZutIqj1Bp+YILxRgsOgwIKhzO49Z4sy8nL4IWc6JWP
 mUFeYobQkbxZUg1jV4wXefba/h98LdlXetylFyKaVZ70c6X/D9UKlwfyNuey9P3mEI9hDQCsqj9
 3RMGhNL+WEgnylcmHb6+WISJeVE44Sew4ML32hkKkoE5/OsEk+pwZUoEe/757b04Wlt7lkOFrsw
 3AzGWSWKM9S135hDP9g5Io5sNnLJkOtsPwjGioZNND5dTVDXAQzSvc7jXBVqsEr+f9xVE1xPvpI
 sLO0EysgPr0JeyWxKrx8rOIvUe1VgQQNm+w3PrUgohpC3KvTh3WDYtnyTHvQY65dQmKam2L5TE0
 +/QMOloSRoygm8+eTAQeItIwDx2w+b/jslXT2GsDG7YSGyTzXUGQH9TaHmax+p8ZJOOhDID0XQy
 hWiB7ITXLmvGxf/fiyj4ddga/3+JIWTeKjFeWTLN55iGVHEiNrEPnxVaNrBG336L0xEtXBTJcfZ
 HI+vhHnxtgxf76GmFV31+OKUf9uALBtr6POErHchB4qzGMvN4Ieryc6yvpghnMDnTeY=
X-Received: by 2002:a05:6000:40c8:b0:4e3:a4e:4370 with SMTP id
 ffacd0b85a97d-4ec1f1aa4bfmr5846352f8f.34.1797538077912; 
 Thu, 17 Dec 2026 12:07:57 -0800 (PST)
Received: from Matej-PC (Cust-249-48.Ada-Net.cz. [95.140.249.48])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e7a7sm15060544f8f.17.2026.12.17.12.07.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:07:57 -0800 (PST)
From: =?UTF-8?q?Mat=C4=9Bj=20P=C3=A1cl?= <matej.pacl@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org,
 =?UTF-8?q?Mat=C4=9Bj=20P=C3=A1cl?= <matej.pacl@gmail.com>
Subject: [PATCH] staging: fbtft: remove excess gpios kernel-doc description
Date: Thu, 17 Dec 2026 21:07:15 +0100
Message-ID: <20261217200715.71375-1-matej.pacl@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 18 Dec 2026 08:34:25 +0000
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

struct fbtft_platform_data no longer has a gpios member, which causes a
kernel-doc warning about an excess struct member description.

Remove the stale @gpios entry from the struct fbtft_platform_data
kernel-doc comment.

Signed-off-by: Matěj Pácl <matej.pacl@gmail.com>
---
 drivers/staging/fbtft/fbtft.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/staging/fbtft/fbtft.h b/drivers/staging/fbtft/fbtft.h
index 9a9c68b70..55878231e 100644
--- a/drivers/staging/fbtft/fbtft.h
+++ b/drivers/staging/fbtft/fbtft.h
@@ -122,7 +122,6 @@ struct fbtft_display {
 /**
  * struct fbtft_platform_data - Passes display specific data to the driver
  * @display: Display properties
- * @gpios: Pointer to an array of pinname to gpio mappings
  * @rotate: Display rotation angle
  * @bgr: LCD Controller BGR bit
  * @fps: Frames per second (this will go away, use @fps in @fbtft_display)
-- 
2.56.1

