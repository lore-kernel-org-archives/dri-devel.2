Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C79606A334
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 13:45:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BLyOXVk0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 02ED910FAF2;
	Tue, 22 Dec 2026 13:45:31 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F47F10E37F
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 13:44:42 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so5925765e9.1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 05:44:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797947081; x=1798551881; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IjWioV5t9HeMo6ans1udThgRFT2GiSrU9XoeJSS/+Oo=;
 b=BLyOXVk0GcxvNtwyykCZSPb/d27uDrcDFtdFfgZYXYqsCZSSmlqlVbkEgrIoOQBAZy
 g/2kgwonzL51sJPRufREg5lVceUp0jdSdFr7b6TuC9PC68SXvppAzNMJHC6KDsHRK1oY
 EJaFR82jek8U9Ow7TKzeKFgFkFAZbhDjpxpi2kmRz3vaetU71MxLafq4wC0Zb1qROxSp
 iEl/GddzJsziHJL3SnWVUeYBPvl1rQxjtEQ2F/G0kvioP+2JLql/22a5bqWFXaWDFTIL
 kuMsI2dlBQacU0QKKgWy4qUiuGWLA5bZSpdlRNQ648epGjBnntE5khnR6oLPaU4wu3n4
 Ff1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797947081; x=1798551881;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=IjWioV5t9HeMo6ans1udThgRFT2GiSrU9XoeJSS/+Oo=;
 b=pzDyOTk0t6YqrCq0bXLnWLjvkh1XnavE8qI5BO77H9Ugw9IOTEGzlTWv4TeQ0ENYhU
 tZiK74AadkRYqjvXlegiQ1CachtOtoaHUS+OyoF7umBCl9gsY9wuLOY80Bk7zOHMokr8
 lgey5qJ7I5rTpO2is1VmqDr6iG+/sRCZEZKZJxtQzrMABFqLicg0Y9jFcTUnox9kgui6
 6WtdZbsaXeyBoKzNyZaTNBzyt9TenNxZx3wBFMkzuUbbZeoIyW1m1iMEKfP2WhTozNna
 tqUSZtY36lj/yknRgmr8WRKPf3Xeii+WVQb1rVrsjZ3BCo8pS9y2E0t+zZiRc5UD58fi
 iCNQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFWsqMvMz31T7aD+Ze2KbA0ydNzfOnqutYHROoUTX27v24IWTW2I/bPbRKv+7p39PI/Sf7iJtA9g88=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHgVaAsb7KlVhcmIQjy1Wp38pi6oSH8nXfHyX72nFRDnmIJFReq
 1C9/ZhItECHPYq1e9VnfFn/6KJccpn67K5D62HQhCoGPJuD+4LTuPM9h
X-Gm-Gg: AZFdTZdst8ODzAtvEZvXepszURey2P+0z/lweyYHMpO32njFK2oZ6znagHIqZoN9BY7
 bI8x8RIGZeNnkUsQmoSyp3+lpb7quhkElJ3PEYjxDr1Yv6duRFcL6bELIXe107YZ8YHpcheQv54
 qbcs/4LV4MdHWtY/irzq07h9Gc5cG1VLAlNKpR9wCsv0A6fX+nr2Lrh4HajDwt4t7XH4Td9WyiS
 eRk1vKOCKY6lPWjZpNyH+ue+aID4phqzgsXKO0vdKl5CBf6S37lDmgLveahUfb/s6t65Stqc0IH
 uoDXUbFsD2a3xl8Qa4Sk0ekzAL17pTt/EjfC8KZ4DEaDpIRT1kgMnxFE4oKy28N5iaM9lIf9iNx
 NCFVDoxmbEZIiwceAdHnaKA0aXquqn8eajHUE7U5HLSCW/8F9YMvBA5Dzi1koQkogwioPFnJMLF
 tZfTmGsmGZ7bz7hOkWxqMrGfC4q6zitCEK/Sz2LAA397JyO2OAFd31f1b9fE47irm560mMooq16
 bQnnfOkgzyqi4/bSVHfG/HN+l8VAIWbr7TPtbcaFV/pMohgecSi6sik4XJDMV+GF8/ntAf1CZrv
 OgYjxcwB/ShDvrf84noWkD3HyPF1eyv3MUmj5z1lratVD5UnQKLXm5deY19BaOidYsJ3tziL5bK
 SzFnPoAG7mB3QJsOvvJmz
X-Received: by 2002:a05:600c:3b8c:b0:4bd:90cb:d5b6 with SMTP id
 5b1f17b1804b1-4bdcf8dd21dmr38896415e9.26.1797947080841; 
 Tue, 22 Dec 2026 05:44:40 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4effa7a9f11sm4957654f8f.15.2026.12.22.05.44.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 05:44:40 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Sidong Yang <sidong.yang@furiosa.ai>,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v13 07/08] accel: rocket: Return the error when a job of a
 submit fails
Date: Tue, 22 Dec 2026 14:44:32 +0100
Message-Id: <20261222134433.120031-8-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222134433.120031-1-midgy971@gmail.com>
References: <20261222134433.120031-1-midgy971@gmail.com>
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

rocket_ioctl_submit() ignored what rocket_ioctl_submit_job() returned,
so a job that could not be set up (a bad BO handle, a BO on both the in
and the out list, an allocation failure) was dropped while the ioctl
reported success, and userspace read back buffers the NPU never wrote.
Stop at the first job that fails and return its error.

Jobs before it have been queued already, as before. If the error is
-EINTR (a pending signal in drm_gem_lock_reservations()), drmIoctl()
in libdrm retries the ioctl with the same arguments and the queued
jobs run again. Avoiding that needs a two-phase submit (prepare and
lock the whole batch before pushing any job, as panthor does), left
as a follow-up.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 8fa7f844c..2729ea09c 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -746,8 +746,11 @@ int rocket_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
 	}
 
 
-	for (i = 0; i < args->job_count; i++)
-		rocket_ioctl_submit_job(dev, file, &jobs[i]);
+	for (i = 0; i < args->job_count; i++) {
+		ret = rocket_ioctl_submit_job(dev, file, &jobs[i]);
+		if (ret)
+			break;
+	}
 
 exit:
 	kvfree(jobs);
-- 
2.39.5

