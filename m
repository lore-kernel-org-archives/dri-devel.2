Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3470B606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m8K5OyMC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 38A4D10EAC5;
	Sat,  2 Jan 2027 10:50:09 +0000 (UTC)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8AE3210E5BD
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 18:58:27 +0000 (UTC)
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bf4c2d96e1so9245305e9.3
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 10:58:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798829906; x=1799434706; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eZVxr6lkdhc0mF2I1tGzSHUXy0Uazapu6PWsiAW/DAg=;
 b=m8K5OyMCFhmwhy4XXNiq5RUAMRBkdLh1Uyk7HDyUDqrJ4cVRrok+FfbaWEGJGHCQvi
 Mkmv3AQCSfNvE4Gio6OOrfZJSK5Uv8WJD0cWopBE22zuFs10hkVU0jO073VeZEe8EC4C
 kCwS5lifshsnojaDxx6BajI9WccZY7dE9zHIa03XBINbWDRld1pUH/vuiqiY6oulYM1U
 k8S0zkfWL+LMxVXQwXOcB3YTQ4zQCg0TDvOQnbMKn4DVJQbnBB+p58seiHnWoTVbOSaq
 N0iduvXYE08JwO29jfatynf5DvbC/KAuM7zSKrVdJgZBNaGTVMraksyEiFFiWAmMZRQM
 5sdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798829906; x=1799434706;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=eZVxr6lkdhc0mF2I1tGzSHUXy0Uazapu6PWsiAW/DAg=;
 b=iZnbCWLFRLpqR24ZNFDD6nxItJuwwam5dFK/CTIJBYULygHwqRkrNzRgY00nyTsbPv
 yr0bg6m94pvW69hWKsfLmOHmz9eaXgB024fVb0Ud9KZKivxRaprZiOBrh9juaNNsCdpu
 fA7agp3dVDgn9o8U8lK7f92FK345GyoH1ZuDOGOjIwuXQBl6Yu56BLwp5uv7a3dvjYIR
 2EOBRXNQIB9gT44566qoZui4TodhX6R3IQBayc8a7jSB3e5kQ6CbaxB/DoSJUiOBIO7C
 IsbaSNqDsyZW9SggjZda7Mt7d9BQZ2pLvxU1J/UHo1o7iAI+zN1GFTLj8qPS/CzDgddZ
 iv4g==
X-Gm-Message-State: AB4q+uETUSgWHCTbL4B53S3HUs+rq+jFIK57ym5eLvkFUhX2tIV5FTyL
 opYVBUevuktrBSLTGUBuS3LYXWjnL/N6TCT2163P4G1h41jmvK2Ozddf
X-Gm-Gg: AZFdTZdbL4YiQaGD93AW/jan7K+1YQykWi+mPsrLEAx0arFYQDVzRqHC29Ki98iwM1f
 NAszVYFrEJp9knEiCb+vhjv8izkBlcYcwwgYG6xALNuMQZNw7eRS0JN0MCcQ30zWQnBrPBFDGtH
 iOEUdmvZ/KUXCMhPePACE/klIt2g3LaPkO+SIXoFNhVqq1ads6t8GP7gIB7HtExe1xqdEMyaP+I
 beO/MX52be1aTeeSNyDxvUdgr1skupBxFCo6ozeHmgvVbAL6aiPuuP/w7Xlqz8drDQuXbG1uOqG
 PpMVjRIR43OWbdMC38fto9gB0/IXusFBl1Bf38urEbUd1PnQun/W/TZYninJbthTCPwX0sHnX+S
 wLQUzxq0YbdjJy08lNR8LeON2LsTfxDIFtPbL0I3nw1Ghmv/bolxmHNgivv50vTdiAJmY1lnQVU
 SFVRex9zbAWPBOQ4qI9DLU+dEZfq/Wvw6FcljryFitBXNcVtx2R0+WnmIkAn9EyJRTuLWP3sYDM
 RxtVFKLMe3CsMGQkKQFllcWgovSWNpiDfQkRwkaZUn1YmET9uWiLcT7ZdnF9e2V6MxVrXgYMPnc
 eS5TFgLlNJzXt3xAzq0iin3GZ30cBV/jyQxkGfj6gx6DGYrtmNsKBYiH+jTr+mqb/d4AXB50F9d
 iFRc5FZpvMgd9xyCnRwseFM5SMVXXtAKvDs9c4HA9FSxZptAf1Ehpo3n/Hu0VeK77ByqHcyhvIy
 HevQj4cBqZY/uQxdtc+n7KZV+4GF8BzNzCE5klnAhWNW7hMcIS6nJZ/S1AJSZ9LDWvhZc1au+de
 AfqP/zV0mvGLgpvuFjY00ElSjmQyw==
X-Received: by 2002:a05:600c:34c9:b0:4bf:4d6e:52ac with SMTP id
 5b1f17b1804b1-4bf4d6e5336mr33971045e9.22.1798829905905; 
 Fri, 01 Jan 2027 10:58:25 -0800 (PST)
Received: from localhost.localdomain
 (p200300f4af3bf000c813c5f2bfb2feb9.dip0.t-ipconnect.de.
 [2003:f4:af3b:f000:c813:c5f2:bfb2:feb9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf3baa405dsm384603325e9.14.2027.01.01.10.58.25
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 01 Jan 2027 10:58:25 -0800 (PST)
From: Aditya Dhruva Bhaskara <adityadhruva2003@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 linux-staging@lists.linux.dev,
 Aditya Dhruva Bhaskara <adityadhruva2003@gmail.com>
Subject: [PATCH 2/3] staging: fbtft: fb_ra8875: use usleep_range() instead of
 udelay()
Date: Fri,  1 Jan 2027 19:57:04 +0100
Message-ID: <20270101185705.34878-3-adityadhruva2003@gmail.com>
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
 drivers/staging/fbtft/fb_ra8875.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/fbtft/fb_ra8875.c b/drivers/staging/fbtft/fb_ra8875.c
index 0ab1de6647d0..edd467c6bf1a 100644
--- a/drivers/staging/fbtft/fb_ra8875.c
+++ b/drivers/staging/fbtft/fb_ra8875.c
@@ -210,7 +210,7 @@ static void write_reg8_bus8(struct fbtft_par *par, int len, ...)
 	}
 	len--;
 
-	udelay(100);
+	usleep_range(100, 150);
 
 	if (len) {
 		buf = (u8 *)par->buf;
@@ -231,7 +231,7 @@ static void write_reg8_bus8(struct fbtft_par *par, int len, ...)
 
 	/* restore user spi-speed */
 	par->fbtftops.write = fbtft_write_spi;
-	udelay(100);
+	usleep_range(100, 150);
 }
 
 static int write_vmem16_bus8(struct fbtft_par *par, size_t offset, size_t len)
-- 
2.54.0 (Apple Git-157)

