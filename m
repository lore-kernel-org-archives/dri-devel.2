Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD3E606A32F
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:34:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mVnxt7ew
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E569112BF7;
	Fri, 18 Dec 2026 08:34:31 +0000 (UTC)
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com
 [209.85.128.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5B08210E84D
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 20:35:05 +0000 (UTC)
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so11510245e9.2
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 12:35:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797539704; x=1798144504; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=EWltVGc39HYDrMJT4lfOJ+1bSz2EDeHn7IrTuXhxuoA=;
 b=mVnxt7ewHaAYM/74oL53btPGd/z6eh50akOsIAcL3U1NhVh4eFkoioYZmzi9CvEqCQ
 hnGQWrTHTc+ySdcWd52bzw0gh/L4Wx2yROjKToaqtlNA1v8HKxwPMVRfTca9K8xNIvwf
 6h9uYQ1HyozrU/PVj/kyVlWKkgFwp+qU4G5GiX1Osh2/vceXKtjnbX6YfzWTxbWE5zi/
 400plKaYvDM+sspjiwXELPCOU5TaH8F2LSjuRConNb+YmGbgUJVB43Vty/8QAM9eu9Iu
 8BoSdRsiu0oSdTZNt07qYCBWIn2BZrfRFiDPYW8HeE2zuRrwU7XrT7CsHqgqknfHcVWz
 Xnxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797539704; x=1798144504;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=EWltVGc39HYDrMJT4lfOJ+1bSz2EDeHn7IrTuXhxuoA=;
 b=1y9s0nF3cMm6NfvjoBknD+5kS9T8KSs2N700QA1zSWoSKg+pGPFvMMWw8s5xFy1lwX
 8IxQAmV4af3TMvA2dUQZIQkPPmWdoSbnX2VPyR4ZdttkzdkguA3sWdS9rF+w2qqqYcG+
 Vzr4cQH3DvDxryYdBrkrgdG1GxQGbHzdSiAgcBtSC57MdSSve2/uJ90ZUBfRAmAgM4s9
 M37bRFe/rUNRvKewFtYAa4QFfj+xfBCUGMqJp9lJqtLs60xm96LSQew58u46xac7HBXr
 RhJ96Fv6G752zLWwyWjGjKGh+TQF8Hqz/nJzs7227rKW/0cBpFxyzLzXxOqnPeEqFS+S
 YWmA==
X-Gm-Message-State: AB4q+uFxzA9aOWiack0cui1oyK219eEy1Xz5juKO1OIg1V/l8E8BsJ3I
 fHAdXCWG69rierS1CBV02XTqzrGlZA5oFHg+dG/zDpL5PeKFdjVNdErF
X-Gm-Gg: AZFdTZdz1I7LUQNgduu/TX+GXrK9E5EpL4BoUhlaBvhIvbHQ2+3gobYDy446mO14tWc
 y73uY/dZZWcoKIZIzT3N0MZTKB7GSAvyEnB5TjRSHf63CbIQvRxpYU30DaeoqOBuuOa157349Sd
 SHZWmUWN2Jeyb0aiA8x1tpsXmGPo03vxIWQNRaMTOrEG+2aFpw35Yq1dUvmZgNTDrEu+3h94kmB
 KBIeAFI3oxJkSmuFbXHre6sn/zRJtASkE46IYdOzqfkP2rvkEnVoVOuMInphpL1SKUEciGN0fde
 KA6isvJ5mjbNvRZpj0bLej15WlLmvHBEW/Ca6k0kVTQR6VyIj+a24sc4O9fCDdFu4v0dQ0ZGMkW
 XzTol9X/EjQv1V/aOU8EP3hcCmiCslD9wRyxHDMKq6NKi3Mxi+XNY69QE6b7IIYHog11QzCkZhO
 66V6lJpjST+sMxsUpzRZ7cuCCrqGZ07lyPCwdZ/XiIYJYVWtfWva+6aFvNID/Wf81YlaqPKNJXb
 ayqxqGQhwTjOnTXChU7So4ci8SdoiSkPyPOJqZMQ5xrH43OElMCCbk2ymEL5mrQZgbsleGftAvv
 G7Png/z/3jhVSfvYKy4Q9kj3HSDOrTZukW4S/HqiQJZy/loYeJulrwOMYXFQocOO2dw=
X-Received: by 2002:a05:600c:3f07:b0:4bd:9166:4634 with SMTP id
 5b1f17b1804b1-4bd9e0bf808mr53672725e9.18.1797539703618; 
 Thu, 17 Dec 2026 12:35:03 -0800 (PST)
Received: from Matej-PC (Cust-249-48.Ada-Net.cz. [95.140.249.48])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897ce769sm336659785e9.15.2026.12.17.12.35.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 12:35:03 -0800 (PST)
From: =?UTF-8?q?Mat=C4=9Bj=20P=C3=A1cl?= <matej.pacl@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org,
 =?UTF-8?q?Mat=C4=9Bj=20P=C3=A1cl?= <matej.pacl@gmail.com>
Subject: [PATCH] staging: fbtft: fb_ra8875: return -EINVAL instead of -1
Date: Thu, 17 Dec 2026 21:34:38 +0100
Message-ID: <20261217203438.79842-1-matej.pacl@gmail.com>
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

write_spi() and init_display() currently return -1 on error, which
corresponds to -EPERM. Return -EINVAL instead to match standard kernel
error-reporting conventions and other fbtft drivers.

Also include <linux/errno.h> explicitly for EINVAL.

Signed-off-by: Matěj Pácl <matej.pacl@gmail.com>
---
 drivers/staging/fbtft/fb_ra8875.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/fbtft/fb_ra8875.c b/drivers/staging/fbtft/fb_ra8875.c
index 0ab1de664..04b3ba620 100644
--- a/drivers/staging/fbtft/fb_ra8875.c
+++ b/drivers/staging/fbtft/fb_ra8875.c
@@ -6,6 +6,7 @@
 
 #include <linux/module.h>
 #include <linux/kernel.h>
+#include <linux/errno.h>
 #include <linux/init.h>
 #include <linux/delay.h>
 
@@ -29,7 +30,7 @@ static int write_spi(struct fbtft_par *par, void *buf, size_t len)
 	if (!par->spi) {
 		dev_err(par->info->device,
 			"%s: par->spi is unexpectedly NULL\n", __func__);
-		return -1;
+		return -EINVAL;
 	}
 
 	spi_message_init(&m);
@@ -144,7 +145,7 @@ static int init_display(struct fbtft_par *par)
 		write_reg(par, 0x1F, 0x01);
 	} else {
 		dev_err(par->info->device, "display size is not supported!!");
-		return -1;
+		return -EINVAL;
 	}
 
 	/* PWM clock */
-- 
2.56.1

