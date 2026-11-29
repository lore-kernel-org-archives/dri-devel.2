Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2448D606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:13:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qCgi8j4R
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7D6EC10F0E7;
	Mon, 30 Nov 2026 15:13:07 +0000 (UTC)
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com
 [74.125.82.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C4FBF10E762
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 13:12:13 +0000 (UTC)
Received: by mail-dy1-f181.google.com with SMTP id
 5a478bee46e88-38644aedba1so15797268eec.0
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 05:12:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795957933; x=1796562733; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=/mHJsNA2cxZ23lZuIofuRv4p89lmMXRrHxjWayH5/wc=;
 b=qCgi8j4RK/lGyyO0JfdBtTHfAPcILyDjMihkhmJihkpWBLeBGcYJVgtQ1FODIgyDsZ
 JOotmS5OS2iPMx1FsktcmX9SrM0WK7mHBpQxauo2dYJCIQwkWl8aINYS0Lq7euHPdaKn
 4N0RwyouWexERVzc5bJgFITafu+byWEu4xzNMS1ozVqr+IoHpYYqWwoxE3kUV7o9nd8x
 8Qfk2Mu1tKzJgTpRAk/M0UuHxSzZNowQ+Kt4dgmgyy3NZaM4N9nLk0kFCUTYAr6afGo1
 OnPdZgjn2GNzFBUIOTog1hA4r4uz8uT2VlSv6RUGRDSEJJ6Q/F1W0C/riyf+JW0TVXzc
 Pg6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795957933; x=1796562733;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/mHJsNA2cxZ23lZuIofuRv4p89lmMXRrHxjWayH5/wc=;
 b=znsYogO/XAd5x87P4uLATrE/Z8VrHuoYPv0aaeYUeOMNr6xYP5xEqeNOZ8uF1anM+8
 W+QiyqjY1fD+QpI8AJ772JP+BwWAb8ZFeDxaTikPJRiDk1zEsXCcA+W3YlOKae2Ss5Os
 ix5f3x0B+DS2oen4eF9YyhRTpgyxxDdza1g4/uvN5FFm5Js/psUUYgNJKf2mO4hIcAZS
 s7IF0g60fmHtkA5YlWgyFMqsgkxmgCJnqjP2/vR1KdwdKdaULo9I+ejECYKRj1nwBg98
 0ZTgN+zAzq9DMUThiLJbiBDpXeWp/950LfJCZ1GV1JP551K2eInxd5COxBVIVxJIHECd
 9Low==
X-Forwarded-Encrypted: i=1;
 AL+hErGckYZidHm+hWy4lSzbGsh9M+3CV86ojq1ClruI39y312bk2Dxxmpw308td1C1y2qe+MKqXYrH3WpY=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8IdihtB1wp2NawgCjUWDJuxfKptYEMj9a+HwqKNciakaZXVMhX
 tjhaZXZlUQ+nXzYvf5C02+YEzfaU8mldeVHdW0Oz5p5dfjhiwc9w8lx6
X-Gm-Gg: AZFdTZeooueoPGChpmCJl6wHf8otZQOKmWwmQCKIm/5kwJ4+TBHO2txkB9o5Bj9LWP6
 YzuVbZyHcSg3mxxv+aH6NXp2FWL+qX37yw8SVBjuBKyTZd4bbH7RYTCoc/vAxvRlb1Y5g2J3h8S
 Kf6z9a1q1Sd7wWv78DdYtgQ2ZFL5QpNpJDy73g3Te0BSFt1Q26zT+XJu+vSyVS9r0aRgXwmuojW
 +/MV7bgBqpqkryzZBrV9Q/PpX2RiS8ikkA6mMXKa3i6PknPDTEqQtjJV2ZzwHdxxXT+9hlrYtlJ
 W3fqVGOWSim5P4xniNoklmkspTQMm3O9crpjd4GaUPzwQgMKv6z4M3qmFnt1EB6+ychKfjh74qR
 Lsa6SANlhBq83QOE6wNAvW48nt+iYV6QLcsyV394kf8IERpG5/OROaC9rKVzunwrHnm7he+V068
 n3X0n+w2kKToZyTToNuwLVlSb3rSdpBorjeDfR9DjcJDu3mQ/6CSnltYm+DjTK8CbgHF9gjUYuK
 /pIx2OroLW5L6jEHS0qy36RYuoO8ua0KBjGZbTpjYktjQGWS9IJiXAVAsKn/C3ZsZNnwY6huR8O
 p50djEnOEq5QD7sI4cwBeGHX4um2CEXIjcYjs7THhSBDcxkeWo14mg==
X-Received: by 2002:a05:693c:83cf:10b0:386:b526:24d1 with SMTP id
 5a478bee46e88-386b52638e1mr21516915eec.9.1795957932888; 
 Sun, 29 Nov 2026 05:12:12 -0800 (PST)
Received: from localhost.localdomain ([106.213.83.188])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385646633d0sm155799412eec.3.2026.11.29.05.12.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 05:12:12 -0800 (PST)
From: himanshu bakshi <himanshu.bakshi478@gmail.com>
To: gregkh@linuxfoundation.org,
	andy@kernel.org
Cc: error27@gmail.com, dennylin0707@gmail.com, cenzhang@linux.microsoft.com,
 himanshu.bakshi478@gmail.com, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev,
 linux-kernel@vger.kernel.org, Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: [PATCH v5] staging: fbtft: remove unused fbtft_init_dbg()
Date: Sun, 29 Nov 2026 18:41:49 +0530
Message-ID: <20261129131149.37642-1-himanshu.bakshi478@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>

The fbtft_init_dbg() macro is not being used, so delete it.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Reviewed-by: Dan Carpenter <error27@gmail.com>
Reviewed-by: Hungyu Lin <dennylin0707@gmail.com>
Signed-off-by: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
---
Changes in v5:
- Rebase on staging-next as requested by Greg KH. 
- Add Reviewed-by tag from Hungyu Lin.

Changes in v4:
- Add Reviewed-by from Andy Shevchenko.

Changes in v3:
- Fix tag formatting as requested by Andy Shevchenko.
- Add revision history and testing details following review feedback.

Testing:
- Built the fbtft driver successfully.
- Verified that fbtft_init_dbg() has no call sites in the kernel tree.
---
 drivers/staging/fbtft/fbtft.h | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/drivers/staging/fbtft/fbtft.h b/drivers/staging/fbtft/fbtft.h
index 40a7567df1eb..16459e4e0ba0 100644
--- a/drivers/staging/fbtft/fbtft.h
+++ b/drivers/staging/fbtft/fbtft.h
@@ -420,13 +420,6 @@ module_spi_driver(fbtft_driver_spi_driver);
 #define DEBUG_REQUEST_GPIOS_MATCH   BIT(30)
 #define DEBUG_VERIFY_GPIOS          BIT(31)
 
-#define fbtft_init_dbg(dev, format, arg...)                  \
-do {                                                         \
-	if (unlikely((dev)->platform_data &&                 \
-	    (((struct fbtft_platform_data *)(dev)->platform_data)->display.debug & DEBUG_DRIVER_INIT_FUNCTIONS))) \
-		dev_info(dev, format, ##arg);                \
-} while (0)
-
 #define fbtft_par_dbg(level, par, format, arg...)            \
 do {                                                         \
 	if (unlikely((par)->debug & (level)))                    \
-- 
2.56.0

