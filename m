Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A035606A332
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DYVi9cgv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 97BD310F5AE;
	Mon, 21 Dec 2026 11:57:39 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 49CEE10F575
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:57:12 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bba60271d7so36850545e9.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 03:57:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797854231; x=1798459031; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7FaaqJaoc+qtyg8o05gFFCu7w6R4mxydK6R0G2EKq/Y=;
 b=DYVi9cgvdi2VtiodR2wAyxH8Dmqi5y8LYQO06ZBvxzccATXBRQycM+FMdmnGJc/e1Z
 R8YlxEZhc2fa7BiPpS5Qufc9esDtFAETEVL/j+UWqs1N/fbCdGAfK+H2wRTpDD/6i0cI
 41UQ8/6UDnWm3+zrGLLdDp0EnRkvWsCf561i5iDMKO1iud6Uw8gS/fO+ojPtBq1gH4ha
 OA/EZJVHTYy3D9nBsRQvF848T76g4+IfbGtJX4V+cmKdjyd6WVf2AgUahoU6J74Tmuw+
 3WoPrZ9m9RGaN00ZZEadOkqVaPkHEg132Uxs2FKFqwodfUjFvrpmibH/9io9vef42QTc
 XldQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797854231; x=1798459031;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7FaaqJaoc+qtyg8o05gFFCu7w6R4mxydK6R0G2EKq/Y=;
 b=e8nu9shQq4YSM1l90aUlvt6YZwXyWi90BYz7it7WkeLS7GIY5DsTRqJfh6Jpv4fToG
 VhblM4kTj6fxlH8AsASWzYWiPIu4zgnuW5hbF/kwDnWHo12G9KIpLhakTZEjU3X0NrWQ
 9TioaylVHcIb3AcxgexSn3nHHyi7POED9H2PL+ORf1qPVQyYbwVr4WXDTIvwFKVo4hS4
 UAvIl4hyPkuOb7IiM8BEXSwVqoZN+dnzqc35vIj47s0DLDVsreofBKFh+atualRebvzm
 hvHxoleMrm79Q7bAaLYmSzQjgtoKyoIoAJ1FKI1Jf3/ZpcopR0JVHEmLnWmRcIGDiK67
 2vww==
X-Forwarded-Encrypted: i=1;
 AL+hErH1mA4SQn0THqPVVQhcpN0l+P8qH20CDb72Vqk/9ARGWQzPuaedEP0oqAUQDjTyQYUQvQAGhE3EcHw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFrskDwDm2xKcJ1PuG7ticVizLu2wmRMuDvDi2SVMvF4C6jnwwe
 oSH3vIkTMepR3c2XtVhcpFlCsF7SCxxgkDgm3TST56MkJq41gGSmEjFW
X-Gm-Gg: AZFdTZcI5coMIjPFS1z0Wc2Lr7Zvuzd9wHSrrKfjGnVDv6j/oLbZuompru13otrctGs
 4O94hIEg02OF+hEx6I7/nhRrvZdVx7Z/w8Bzq2dfE7lwmf9kcC5ngLneADB2RaAVRm+uYZbXZn8
 L+qXInXIjYgfp9vVCmHr99VQybnzKyhO/PDbrirfhHc7Z/DC8Dko51uAfYeZNeWf1b4FR5XGWEq
 S8BKK8vJqn57gEis0LWE4GjC5CRvR3GSLqKFIkXI2ycfPtnSqjdRSFSUVoGlC+jvTctoKAarf6/
 E1Zfzt5OrrDr5gFKaNQr1NM+XFLhcXmNzGEncxW6Kt2R2jqwZqBEio99EfmieKZzRKYszQ0c07T
 hs0yt4q7+ca+FUUg5i/2rQA2i/NwgS88XFFhczbYO/n3PVbsUhrNDM8RXUxx9L6Px/l4Gk8XKXh
 baYRRlOt5j/KvRJD2cqVlxg3JLNlOVvnziWK6yxnSeTmcXPH1gNmRwZrLkNbpAXUbMbpgDBeP8a
 jakzGDXoS8Jn4JPXZiFJ0w2zdypffY8WilHjOM0OegxxQKO0v7BQHWmHlYEh92wTtt0vm+NGQbg
 rhKWaBcTa9ZVpnONncKQfk6NZyZEOzXzByBUltQeUrjwsCB+UungWCpyROPtToqE9Wqy0GzBpbS
 kwJtu2NmoDhZOgFq70kyW09pL8LLEFPzcVYkGuXbd6w==
X-Received: by 2002:a05:600c:8b81:b0:4bd:bed9:22bf with SMTP id
 5b1f17b1804b1-4bdbed9247fmr61074375e9.16.1797854230657; 
 Mon, 21 Dec 2026 03:57:10 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb101cc59sm181775315e9.4.2026.12.21.03.57.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 03:57:10 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Sidong Yang <sidong.yang@furiosa.ai>,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v11 08/09] accel: rocket: Return the error when a job of a
 submit fails
Date: Mon, 21 Dec 2026 12:57:01 +0100
Message-Id: <20261221115702.99742-9-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115702.99742-1-midgy971@gmail.com>
References: <20261221115702.99742-1-midgy971@gmail.com>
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
Stop at the first job that fails and return its error.

Jobs before it have been queued already, as before.  Note that if the
returned error is -ERESTARTSYS (drm_gem_lock_reservations() inside
rocket_job_push() can return it on a pending signal), the syscall
layer restarts the ioctl with unchanged parameters and the queued jobs
are replayed; fully avoiding that needs a two-phase submit (prepare
and lock the whole batch before pushing any job, as panthor does),
which is left as a follow-up.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 851166af4..3b66bd1a2 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -732,8 +732,11 @@ int rocket_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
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

