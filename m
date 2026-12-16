Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D35C0606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 09:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a4p6Nqb/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 27DC91126A6;
	Wed, 16 Dec 2026 09:54:44 +0000 (UTC)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com
 [209.85.221.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D3F9911268B
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 09:53:53 +0000 (UTC)
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-491846221ffso1238294f8f.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 01:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797414832; x=1798019632; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=lQzD6yTJFJ083vbcx6EgcEH7XGCwcqoIm1usK5R4c1o=;
 b=a4p6Nqb/i2AUqPGoPTXq2z68thxr/NsCR1VQ0u6TO6DzRFCUYhx7I/UJSCb7X5D536
 GDtwaE3xkGgKiQSKPMiAJWCFM017ahJ28pztsPF6Zn719kCyt3evEZrKoQCwZTRpkHou
 dLUpsTdAT6hz55Tv9ED9oVsY0kSgPpMglvoG8zO+kDHVOCgKIBU4cOY9St1eL+068PjM
 0UXauyqCXSLE5tkC+W2p7oMTpLfEZl1UaKLY/IE74oWHAtU5EVvH+toIDcCOv3GiZTmc
 IJrv3bFRulNBI3K7K+ADPXGJuXQGsgT9mISYBy/vJ9mi/cJWXaULRhgZt5FUZ4OtPbFN
 jJCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797414832; x=1798019632;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lQzD6yTJFJ083vbcx6EgcEH7XGCwcqoIm1usK5R4c1o=;
 b=I57tDQ/gsGymDNHwfv+PeACdgqB50NjxLIXINX8txQMFhoM8QWaeAUqIRNFE2+z7OR
 s2QtxtpzCL8JDdBQo0sJWQGUfIJ96SESfc1+0tpUn6VrmxMpfS6mwQyex7542pcCDWqu
 L+8KJdKhLZf/meSpJP4dRxuoelJe/3r0jB1XIt+8paMC5y33O4SXwZwPugcVDe/Tw/gd
 u7zlDrD5XOCx9p+VkUREf1fHCn+g41f9gD1MBPXASCkj7ncovnzPTK2IAw1iaRj/0eGY
 dUQpR4juwy+aPIFJHsiH9NU8wA5NFpxcVo1BoKh5wZTBKsOmaNXuuW8CxqzSYL2Ut5sw
 DXUw==
X-Forwarded-Encrypted: i=1;
 AL+hErE8HsAqXEwwuTJmslaTcOtFUk5UIsyFaBU4ca6JO5/ZzdgL7ZSZyW9z0GY1zGwjswOfE9cJ+TbnHQg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEYMTXZFTLipHlvKnwyJdZvkJBx7ckiHAS1Nldxbn8BlnWOyC2F
 9JGeuYD5VrBbKJ6aPcnFLO9bsrcL93VBFvtH0QVzcF0aB5VXsqczocvm
X-Gm-Gg: AZFdTZfOsl80WzFLHz2fbjTbw5I/N/ZvyuO//BRjXaYPzwkmAKDMeNyfr+vKyP87z31
 y1/hb0DmsnEha4WXNvT7v5XvsjcA1tnAu2ZEVX+MC7apoF8AbiKJ5KyWUA4dXumW8VI5tGJ6YgM
 mow5s9sIOZuTEFRuMvveVZa1GDonYFAOcAQnxT66w4e28iXbDHFPeHDEneALZiLxsPUhf4EgOs6
 BnuFbN3AHZuZZ3nEp3PnwUNBgCQcZKCDSIIpSqwM3Xfgtvxj1zyIhH4YVdJmJQS1HISSBcn6uM8
 kC8TWxQhH3U0C+kmnWggTcNOm2a5N1y/EULr9rY40BA28shbGvn5OK45DfWU6zUQPICsPG1S91F
 d2piQwqLAdYEma8rS5a3aw5zxGodULlErQh/kLlBaOAAC56z4PJghIDnOgT7irlwbYqChjwjMcL
 jCAn3SX6v74YsGpD7o9/qIujUrZvg/AUiujU5Nlh/9B6SnqLNcHIufxpFM29dh5l51l9PY2M8Zd
 nU3vzIvx0bklvu/rpGAmdIi4hOH5TUJrTo9zff8KYCWShM9WcnJU1aZJk4ueHb8Y/fqz17aOvuO
 EXiCEbLT5AH1n4fjK0lVEo6RCHGcTl38h7lvjS/anUszzlrm5ioDx5EvTo+JbW4YmapgOd+HLGE
 noH7iBItZwGFhXRxqRJhVdoBGi9bHuzjuH6dV1Pb5OA==
X-Received: by 2002:a05:600c:698d:b0:4bc:39de:955 with SMTP id
 5b1f17b1804b1-4bd92d26193mr35602865e9.23.1797414832064; 
 Wed, 16 Dec 2026 01:53:52 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 01:53:51 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>,
 Oded Gabbay <ogabbay@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 12/13] accel: rocket: Return the error when a job of a submit
 fails
Date: Wed, 16 Dec 2026 10:53:42 +0100
Message-Id: <20261216095343.2504526-13-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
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

Jobs before it have been queued already, as before, so the returned
error must not be one that makes the DRM core restart the ioctl: per
Documentation/gpu/drm-uapi.rst, userspace restarts ioctls returning
-EINTR/-ERESTARTSYS with unchanged parameters, which would replay the
already-queued jobs on the NPU and can corrupt in-place buffers.
rocket_job_push() -> drm_gem_lock_reservations() can return
-EINTR/-ERESTARTSYS on a pending signal, so map those to -EAGAIN
before returning.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index d37a235e6..a594d50d4 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -725,8 +725,21 @@ int rocket_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
 	}
 
 
-	for (i = 0; i < args->job_count; i++)
-		rocket_ioctl_submit_job(dev, file, &jobs[i]);
+	for (i = 0; i < args->job_count; i++) {
+		ret = rocket_ioctl_submit_job(dev, file, &jobs[i]);
+		if (ret)
+			break;
+	}
+
+	/*
+	 * drm_gem_lock_reservations() inside rocket_job_push() can fail with
+	 * -EINTR/-ERESTARTSYS on a pending signal.  The DRM core restarts
+	 * ioctls returning those with unchanged parameters, which would
+	 * replay the jobs already queued in this batch; report -EAGAIN
+	 * instead so userspace does not restart the ioctl.
+	 */
+	if (ret == -EINTR || ret == -ERESTARTSYS)
+		ret = -EAGAIN;
 
 exit:
 	kvfree(jobs);
-- 
2.39.5

