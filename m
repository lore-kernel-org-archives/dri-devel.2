Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2660606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 09:16:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s68GPycT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F15A210F44B;
	Mon, 21 Dec 2026 09:16:09 +0000 (UTC)
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com
 [209.85.221.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 25C2410F36E
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 09:15:47 +0000 (UTC)
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-4ebf0a48c3aso2348843f8f.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 01:15:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797844545; x=1798449345; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7FaaqJaoc+qtyg8o05gFFCu7w6R4mxydK6R0G2EKq/Y=;
 b=s68GPycTj1iFNLrq2jT0XZeyEQPX7nhx/GmtUN1iOq5yYkp7YqsqcDL6EkdJEue6RN
 pic9jlSbQw0WTUVL9sAvRKyDGRXpC/e5qcyFtyj6NSmbn0naAZU5kS5I3674MpuEjbW2
 /I/k6FTvuRrQ83Jedpt9BhQ2WqpT/OUDzgbhwLWPPc5qDio7LmWwyUtbYYx+AGk7WfZ4
 EvdkXV8kVw1NkESEHfyA+Z02ENJfatU5PzPIqB4earJeT8RDTJFVy7h57fnyzRwzGVw0
 TCcXVeZqZKcqxyDCiHpUblLUrSzGFYkrhklnfyDYFbV1SqVpEyV84zjFCx62wcKj5JkK
 NBKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844545; x=1798449345;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7FaaqJaoc+qtyg8o05gFFCu7w6R4mxydK6R0G2EKq/Y=;
 b=MqSXJ7Hi1oitwCCDsvUTjy+W1aDMN3b/Z63Xbz/kTa/Q+2jI9tDturx4/vT/XyqXKg
 +DhQnDuMzE5luupltK6WmpoqXEjY1dbKaDMaYSX0lDpQymSlBMnhTebOIiEHFrQgwywR
 CF0Ni+mpVLjCqQ9UxYXq+24F47OmCJP9Np+jvqGRGDaZnDS95GjWk1BaElN071CuXizJ
 6J6wXAIZP0QsggxN+TgBHi/ogY5Fn2KgDeFKNlzzSbsOcea+FylyPqLNsu/IBZRYNUqb
 9/NedeQkLbK+EU1+KzlInX5FMxSHaQvrPNT5n1+CqkshrjImgyIgkksQkK5n6avZqi8e
 FcVg==
X-Forwarded-Encrypted: i=1;
 AL+hErF8E30U/pSFIoLwY0ZSgzFTvlvogh88Q0D8Deg7KzzejzU2gq+D6KOrnc7r5dC5NHMrIVaYbzW24P8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEUinE+xQeLQgzV0t+1O5LG/b4ysbrf5s8DU4kyJhbcmmYvJ5Ny
 BKnZP3oZMDMnkQIhWEV6pj9601vmg/Hud3zaNZ928050YUBg++0ZLEfV4sjJ1Qs7
X-Gm-Gg: AZFdTZchCvJgIjm4ATIw2latpzkyQF+DN2d0rUyCWkj4YF5dMDdLn6b+iP4A0b8svps
 0lw/hATRYdlUcO0cKXSlRRVru7QXUDBHnjbbE5B8h5XKO/RQTqmCA1py29KWHsZkMc+e2y5SdLv
 ko3r05gzmqnpQ0g+pYAZ2wosecigRaio7qUPIzcLvWZk0SBfId5sIV3C+fkbmEnNif9KHFdgc0e
 xcy4l7qlqrRoJXOW2Sx01ZPmdcFUz3fH5p7UaNluiFRtvTKSmB+EXRXVpPAqaKNr4TF1mai7KdI
 invip7UCo3d4Rcy2KQylFOXB3ZopzsgLKgllBIiI2uGBIqqGSKB21uG7+KrSEjumGVEmN/3Ey2/
 aJyjMfg8UwmTeDoXw1z+CsDRcr/cmEAN3tOBiJuvmYQ52TaSojuZ6sRKqzH3u6fdViRddjqAaSe
 AtRjik2+QmESjImxN91Hwk07Zd2ieMghm/e17NaqnqRtooj+ZHqHGqvRae6c4yVQ9enPcveyIWr
 dkP9zni5yO+xOqVkBhIqiMGW/WorPqaMo0SMNHBZIxtCmcVoMLxfh254zkwYuzvcu5OQwLhKQHa
 dQBwP/LRBtGwVAwTP60PwD6RR4xtjnpM4ra2o4H4MmFVmn9tDvXbGzAuX+TWGSH0ITVwFtLklct
 g7oWOKgee0P4cpXkZ/Z3k
X-Received: by 2002:a05:6000:2482:b0:4eb:c1f5:7737 with SMTP id
 ffacd0b85a97d-4eef7b76ee7mr8300175f8f.55.1797844545339; 
 Mon, 21 Dec 2026 01:15:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efce5163f6sm6658054f8f.46.2026.12.21.01.15.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:15:44 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v10 08/09] accel: rocket: Return the error when a job of a
 submit fails
Date: Mon, 21 Dec 2026 10:15:37 +0100
Message-Id: <20261221091538.17135-9-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091538.17135-1-midgy971@gmail.com>
References: <20261221091538.17135-1-midgy971@gmail.com>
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

