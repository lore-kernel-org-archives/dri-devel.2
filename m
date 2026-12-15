Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7116A606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cpGeFyL5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C1FC310FD71;
	Tue, 15 Dec 2026 10:44:21 +0000 (UTC)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A65F910F9FA
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:43:46 +0000 (UTC)
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bc254f61cdso5541105e9.2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:43:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797331425; x=1797936225; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=D+oxIPUuHvser5aoClq1KRV/h9Qj7cai5brnlzBp4ls=;
 b=cpGeFyL5zVEE7FZZv2kvKMtfN7q0ro+YmatWvjxHGR6PtdptFyXw/KJfgeGoL/H+W7
 2QkhLhpnE+3pdiUgoRNIOATXTyNg1oYmKD2cfO24egCn/19xDIQrB+g+oCF9ZCXCQ2X3
 iwnW51bApwm3Xs79JdAJN029QqKR+atB3Z26Xg8Mltjaqfix5J9VFAPKhOZZdgCw4ySF
 Uck9iGmMmWWMEGzkpZjUWa2Jw25RqkXhBZ7hSs7n9DB7gg2+4Hj57QcdAjWA61rt2CGh
 a2t+9UkB4Bby514Zz/YTtf3ASQdpztdlOoblFfQU+3qSielqGRQYU397r4fPKHeXoqQv
 bwfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797331425; x=1797936225;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=D+oxIPUuHvser5aoClq1KRV/h9Qj7cai5brnlzBp4ls=;
 b=jTU4Nye+x0jWWh/tFRsqWxWAkWmQg+cJ36m9nEg0Ouwz7fEL1hd3hT2i7JHvu+ycal
 RSKdIsmJtBsHynITPZ5bOfE0vx+smP4BRraJ8HoyBptdkRwbO5S6R8NgzvsAmAhJgJN0
 JSwYnfXOfBgBdQTseCZpaR56eXI67JWzUqZBjbNq0NlFpXPEm7iwF3M8OMMlKGCiqSSD
 5gWyJGz3SYkxOepA92hVFisTeGhwidIGFuWDL2wW+exbuG0zHjkfaR+aPRhtY+BF7I/m
 vJVYXeSpQoyJUCDBBA3GB2ZzfgQZzC3gV0aB9WKUw0mxJsJJsjaCtRh2IQRDLU9ghqui
 l1mg==
X-Forwarded-Encrypted: i=1;
 AL+hErHzN2cdB3wk89Jh1F1gYkvfvacyNMd3bmyxozJ3MdSRazM/FHFD3vDUGG0RqGccF/okqTi7mbIGP18=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8GwEZzyyuqbBIQGCXAI5XHFzAQ/WUKgfih3lUtndEYvIrggzhy
 sCg5Yshs400bKZbbBU6/bgn7SMKdRzUra/hd4t/p8rwjRGfXrCS4Y4iM
X-Gm-Gg: AZFdTZehHsoQEq6wrC+7kwPNG+bcUQK3NLtdGpn+CYuibfZ0uiYAEi1pv+r4peATAxW
 KMbNtNhOHX2u8CwCxkZvDwMvI9viR3BSi+nxKIqO3HC+UkqEjmFXG58G8fvV8l8p5WSxU96eHnY
 d90lIb2C26gOWQJxUuoPWrOGrF1kpZhmnI+7aDQesY/9noj3lcSZqRzW6N/VDl3QjafJyVTMoBb
 afIIedKd5cHu2y8NAjmTe1zKHtVRREnqigaCa65Yv9sh6PTc6Xj6bAYz8aUnq9i1xLYLnWRVeAf
 R9qnnW92lr1tj4y5r/1mTpOT+nQaHY9xbxizR58En9QjXFD4nUDFBvkHCjCIzzRejakTZu22JM8
 vve8Ag45UEJXzn5XTvMWr0ssIBQxOJbYNGJkInDVs1FnEdn3mDTBYXVgzJXqmWW6ena3lLhesoK
 YIDNWXlzcm1Lvqe3zZLjxodPQRpDQ52uzY+pl1J4cVeqo+0VEsExNDYSv3wJ6Q9/gmlHT9VUzTv
 lFobp8vGc2xd26f6pMaSabZ2e4WO52JfN+CIkdwM+JCzRIqLQHJ6pppjRIWqU4AdzSQFpV8UpGV
 nwyFp5P/wXfpiPh3lawSs8wFyRxJYf/vo80mZcIatzgekb60rIW/LXbQW2+/QMM6kOEHGI0SPS8
 2
X-Received: by 2002:a05:600c:8b63:b0:4bd:8449:7900 with SMTP id
 5b1f17b1804b1-4bd8c4fbe29mr28732495e9.35.1797331425053; 
 Tue, 15 Dec 2026 02:43:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 02:43:44 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org,
 joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 Jiaxing Hu <gahing@gahingwoo.com>, Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 15/15] accel: rocket: Return the error when a job of a submit
 fails
Date: Tue, 15 Dec 2026 11:43:32 +0100
Message-Id: <20261215104332.1959585-16-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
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

From: Jiaxing Hu <gahing@gahingwoo.com>

rocket_ioctl_submit() ignored what rocket_ioctl_submit_job() returned,
so a job that could not be set up (a bad BO handle, a BO on both the in
and the out list, an allocation failure) was dropped while the ioctl
reported success, and userspace read back buffers the NPU never wrote.
Stop at the first job that fails and return its error. Jobs before it
have been queued already, as before.

Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 8c4d04880..40121f29e 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -719,8 +719,11 @@ int rocket_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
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

