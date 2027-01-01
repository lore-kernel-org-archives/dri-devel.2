Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC1C6606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:50:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hwT7xPSX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 36F6310EAC2;
	Sat,  2 Jan 2027 10:50:09 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 10A6510E478
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 18:58:24 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bdb779be7fso57598275e9.1
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 10:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798829902; x=1799434702; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1au+DuwVt+9UCBL6zebfdiPIzERIrJqNKjVoSyXEdfI=;
 b=hwT7xPSX2kPQRqh8oAg5JXLvx1OvETW3Bx4BvtX1bqBB7C+eFvS/J+9jFYjhjU59Jm
 lSccXbx/nA9N48dEzZx66ZONOZChkHcTbB9YqC0H+3VPQ/4/KVd+OvNALLgznpgg5yca
 XKYUMKsdOLH/1u1SryF45+EOqnCw906i9tY5f8g+lJtgCtZMhDbyopKCvUoQWmsk/lo6
 cD4rT6+jvF0tcBhA6fZLJqkUCDs3G5C93C+BNpirXHoVp167FBsk25TUSxEGfmIfaybk
 dcGJva5I4SBwOfygvQH8Lqjj4Ag5yOdWOZQkSXj/zqFx94W0P/YnyMPm9knK6moJxPXQ
 RhPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798829902; x=1799434702;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1au+DuwVt+9UCBL6zebfdiPIzERIrJqNKjVoSyXEdfI=;
 b=cGK09L9mT+65y0fQgZeKxzWG+QEzVqodun+uS5VxHv/3pFs9dXm+HtnCo/pmvoDHvK
 AtiA23ZV7cFAgGSuJ57J6K/9kZ9BHG5Uxr/TxOfLLsxAo69LJDq0C5Pn753ovhoDBfH9
 w+wJtCIAyROcC2k3OIWN/QeGT4OhBpG6J0c4VAiDG0RzSt19vWzBsUO+fBeGeS1goVoY
 oZT0fDlmIpRv5KjRVji2i0CHbftZ2N1xabAP3AY8b3okUVHW+EbfakBucDgBn/icw2Xk
 M+BLGRb3EtzcEG9OMIV/nAUr+tGeQ1hFUNsvqWSGWcbyXwRYKJrJ9alFxX6+5NaKHNFe
 Si6w==
X-Gm-Message-State: AB4q+uHa3ntrhqF3RE7TAZZ5iLF1C89nIPEnJQN9WP5tcgIk7k7RxzMQ
 q0B3n1oYbBQrKXCO267kdDG7sERZGu6kEpsu/jQAQLK5MRCenXZdpiCYccVaXe9+
X-Gm-Gg: AZFdTZcn3/xfZ7cPBpSLyRl1SttCG3l6nUWVr6LxL97inoDf6XgE0Kok0H2HXzOBBqh
 Gb5CPB96GgmvaW/kRRmA9+aiVYkd4WSF8O1p+pzUCewNJWtGUan2VSGmcKyb122Z1iInMovje8c
 TTmCgjwWOwLyQ+mX606HMjE651cuVtH3EaCNtvMnhmW1cOChFkWJ1erIA40ZSchyv3zwEYGqCYw
 /ZV1t47ttgVF5/0pfjtV31dLR7ob0HS9tlGWOlFq6O1jYy1BAAr8SuYTU9N5y8qx3T5FcL2mWjO
 ESQ2o9pA51xgmTO71ueQ0T+U5haTsLFSlpsxJmqDlTYrUu7bvDxsNq0ndE9AOTliAlEXk/qYhVb
 Jw804rQYG5fEbRQDQfP6QdEiV5u9VMk2V/ZxSX2bnJFAoSTmUWYIdOsVXjDhBRVLssUnF2MV/wA
 ZOGqxSJBJj0yk4AF045fd6ByKRQb0SKTdyCN4BMOIKrvG6dM4aYHwO7muaN1IrSvPisDPvGPr3Q
 NVTf9QtbkhkPZeBGhqIwkW15jKKYIZsnVL0g1LPcwFbTWx1EvvGB0zECfvgvIeddXFjtlvJ6NDq
 FPoS7ACTLEqDkaFRhXOGMTI0zIByQzoAZ2pfAXZ7tw8wIMMIJhLxOYkb6myr8EybN1YJVgeRD0W
 qnwyZrzMs92UW3NKH+hDmiVed3NSFRCs996qcR2jGjXXD49aVpauoXGXhtsZdiZS0bjB4c/PnyG
 pBA6ZplhppuQV45J+tbfNi7FduYEJIzw9prOrGLI1K86t5Gq+uY26MjKZwFJgHH8TvtKuKw7e95
 Y02fqT+37SRLvy0JBATW3WkBXxFOQ==
X-Received: by 2002:a05:600c:524d:b0:4bd:83e3:2db4 with SMTP id
 5b1f17b1804b1-4bdcf8cbf4bmr554660265e9.18.1798829902419; 
 Fri, 01 Jan 2027 10:58:22 -0800 (PST)
Received: from localhost.localdomain
 (p200300f4af3bf000c813c5f2bfb2feb9.dip0.t-ipconnect.de.
 [2003:f4:af3b:f000:c813:c5f2:bfb2:feb9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf3baa405dsm384603325e9.14.2027.01.01.10.58.22
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 01 Jan 2027 10:58:22 -0800 (PST)
From: Aditya Dhruva Bhaskara <adityadhruva2003@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 linux-staging@lists.linux.dev,
 Aditya Dhruva Bhaskara <adityadhruva2003@gmail.com>
Subject: [PATCH 1/3] staging: fbtft: fb_tinylcd: fix alignment in
 init_display()
Date: Fri,  1 Jan 2027 19:57:03 +0100
Message-ID: <20270101185705.34878-2-adityadhruva2003@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20270101185705.34878-1-adityadhruva2003@gmail.com>
References: <20270101185705.34878-1-adityadhruva2003@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:58 +0000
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---
 drivers/staging/fbtft/fb_tinylcd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/fbtft/fb_tinylcd.c b/drivers/staging/fbtft/fb_tinylcd.c
index afa8f1c740c5..d58b1247262b 100644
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
2.54.0 (Apple Git-157)

