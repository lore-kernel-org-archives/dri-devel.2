Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB09606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:52:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATOo3Z2o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3B37B10E474;
	Sun, 27 Dec 2026 17:52:28 +0000 (UTC)
Received: from mail-lr2-f5.google.com (mail-lr2-f5.google.com [74.125.230.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 53B8310E161
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 14:29:19 +0000 (UTC)
Received: by mail-lr2-f5.google.com with SMTP id
 38308e7fff4ca-3c4508b700fso4568941fa.0
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 06:29:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798381757; cv=none;
 d=google.com; s=arc-20260327;
 b=sUZRfe8SBuQBLrIYpH/6EYO8ZmdLU1/sd/nu1pmlxUzuLluDG/SeQzI7oadk5kSbb8
 IRhdG1laM+l2KPH9DAH9ZiIcK5SfzF/9LVPR7JF/H+YpC3xbDn/wOgRmWdWgO0nwA38d
 E+kCSBTHvgUAi4dc0cyU1FuJ+yfMvmv1nqA9hjR/NsqBqTLmJ85QnD1ITZSeEAm5KeYF
 6gpzjh3pl1agUUn6Ya8wMiaMHBBfh6Jtq5ccs/abnNvZqBatmjVYXhKv20XTzgQlpB5Z
 ufr4nW6fDX6xyGYNs+DzYEapyHuK3AFIRGjDjFRMNi6W1mZhprDiiiPDUh6KED2JmLkv
 enWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=OcyR1t8j0zFiAdAjjyvVnZ8HzugccHNnWTVz+IhQop0=;
 fh=EkteyZgnFvk3F4jZawpNPlvBBc3YIvHOUB7KI2KHzOs=;
 b=RWXF6yBXdia4nMp+yLNhhEvEkoZUptF2+8tJ9NXXnmm22MiNBPXZWSsQS0KFWl9tJn
 utBoFQQyllO35VGDYqEgxvOFCG4ASjK8mc166g8o1wsTHtVL0faiJkFVGdSCZBwKX/+V
 HgSSYIW2EcnCPrblIBgU6rumTz6UH+vCjLVDyeWDaf4fSv9/PkTae9qBuHnBpPC+ivf6
 YQTHDwHvb8wLDFwBqRhRnFvLky5TIRZuxks1naUF5ZncqlTIc0tCEGOFxZxVkJVWEmwv
 HV+WLS5kk0gPwbAJlgwS8Tkl4L939JOFFil2PtlXxJKh/xLFK+jiGOu926J3vYBtjtbU
 BIcQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798381757; x=1798986557; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OcyR1t8j0zFiAdAjjyvVnZ8HzugccHNnWTVz+IhQop0=;
 b=ATOo3Z2oRSON3gkUV+RNmzs4630xUkEXc9AyPi1JXJsV8gkf0JGbCYosGUxADkqxOB
 xUgxylpcgzr+yhnTHxgZTprqcagjPMNaJL2cZRRaArxI96qzMvraxAl1X4JrFUqQNJC2
 WGgFX9IR6i56b9i2y2wA/V8Ru+NNlwNKUWw0Uhy5Il21H8doCkYrmBoCvr4/aCRPg8Wq
 FAyWJ845pjdFotOzfp8UuvDsY5ByBkyPCmP3XsVcWtM7TbqFbjZtIH7ad5OqBIl8h2u9
 gwLWgnYI9PIBtcl4rrKFjHVdoNUkmrkHoHuwR9cuy133sPRxJ8SPTY+i1bznrsudVLxT
 Cf0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798381757; x=1798986557;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=OcyR1t8j0zFiAdAjjyvVnZ8HzugccHNnWTVz+IhQop0=;
 b=Ew07iOZv156uLt4pQ13jVdYLa0ZEVGM3f05OniUuL+y/1+qjE7jfmUXKso1MXpQbuf
 JCtpOnzZrL61yuAF5+ucZGclO+0ekJ505gtHdTN06D9trA0Qlt+cFhC8VhZhLMSSVz0f
 2NiMsza8EenzUVCz/2HiO2Q99Y4lSoOnoHejizBtnPZIGAo01ydvCSOBsZ9NbM5PX7Dp
 LTkovEev4xSpgfuv9YhbtjlCFL17tnFvKXUWuBGG5coIRcZJhyZ1rtsyzT5U6IWOfrGC
 ryaHteijbDpDiKqK7FuIicrMnOgjMp606VPjzgPQCL7RzPFGjig6Mn/D8e+S18WYyxfK
 qEqA==
X-Forwarded-Encrypted: i=1;
 AL+hErFaaQBstLmfboGfHcH6qCCsSGkmqKLRXwTIUgcvVJHhRQRZUlN1VLU/2rWar7rNfNaiV0IzUhV5FCY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHBJ+2sFlqI1VWI1Egt8D/707qZ3zmRnmwI6eepHMZ7RC5Pj3OQ
 MRQymHE3PbPrJErHfXE7fI1Lj0unboh+uA2hGg0qcKbgiJhX9yuvcDeIVzog1oHz/0wU5/KrKSn
 dabZvN7OqJ6TNCigP+kswNrxgzjw3eUo=
X-Gm-Gg: AZFdTZeKkrsBRcLgDsQbQpXM5yCLwkwG7dVmVNBk0iZ2+cpPad+G7p7WNaM6YZFRhh0
 l0t12h9OokcLM7BlGVu5SuajVHQ7SvirxpoQuYTzdXtTxvONG2b2QkgFHs9NeQw+Lmt5fFyATb1
 Y8zfNT1sqW6W4qDihMo+Lb0vAaTAVOBtIFSqQz3Bp58Tazq5CSb4EJLlA1XJCgCs6Vt/8kU77Xu
 RGrpihIEXQxLqiXs+7SsQx0SbdKRLrMsB+6F1tm1ohu7lyqBD6LJYLUlsc3wmB54k4Kr7cNDFzj
 hJqB336tqP8QKWDYwYSdeXCJFAPu5iojLrEEjWeoSxdK32tL3LP1kALff7CpaEy4vciOcaWYhQ4
 b//5IQ44xUYHDv824xX7Q40aVh73RAQCQyZ3htdUAlZ0G1qQg5qLymVa9nwJLqYszBvY8aVej+n
 wV6hjZnM1GsF/eOFjPl4SirjKOdAJ7F8eldFy989yLChnWf232/x8rqN9Ctp564dz153cDYKLh+
 NRqjS0ctuLl1Hoycb8=
X-Received: by 2002:a05:6512:132a:b0:5c5:debe:295 with SMTP id
 2adb3069b0e04-5c5debe05efmr1512733e87.16.1798381756978; Sun, 27 Dec 2026
 06:29:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Yash Dodia <yashdodia.work@gmail.com>
Date: Sun, 27 Dec 2026 19:59:04 +0530
X-Gm-Features: Aa3M54p1tLnXLm5wIuao48axnl_iMhD9bVIpMrb3zypoFPp_4Xlwt-hkYF_S7Do
Message-ID: <CAMB3tSm_CWkPYEh143Nd0KvVSw=TjYCGSOwib6-YNp84b-VdDw@mail.gmail.com>
Subject: [PATCH RESEND] staging: fbtft: zero-init init sequence sentinel
To: andy@kernel.org, gregkh@linuxfoundation.org
Cc: linux-staging@lists.linux.dev, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:52:27 +0000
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Resending as plain text. The first attempt was rejected by
linux-staging and linux-fbdev for containing HTML.

fbtft_init_display_from_property() allocates count + 1 elements so
that the pre-increment reads at the end of the init sequence stay in
bounds. Only count elements are filled from the device property, so
the extra sentinel element is uninitialized when it is read into val
after the last command or delay entry.

Use kzalloc_objs() instead of kmalloc_objs() so the sentinel reads as
zero, which is neither a command nor a delay marker, and the loops
terminate on the index check without consuming uninitialized memory.

Build tested with CONFIG_FB_TFT=m on x86_64 defconfig; no hardware test.

Fixes: 4bcd9eae7310 ("fbtft: Fix the initialization from property algorithm")
Signed-off-by: Yash Dodia <yashdodia.work@gmail.com>
---
 drivers/staging/fbtft/fbtft-core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/fbtft/fbtft-core.c
b/drivers/staging/fbtft/fbtft-core.c
index c69ba12d4..d0281168f 100644
--- a/drivers/staging/fbtft/fbtft-core.c
+++ b/drivers/staging/fbtft/fbtft-core.c
@@ -849,7 +849,7 @@ static int fbtft_init_display_from_property(struct
fbtft_par *par)
  if (count == 0)
   return -EINVAL;

- values = kmalloc_objs(*values, count + 1);
+ values = kzalloc_objs(*values, count + 1);
  if (!values)
   return -ENOMEM;
