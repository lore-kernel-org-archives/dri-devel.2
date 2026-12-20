Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F774606A332
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 23:13:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yAKONcpV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F83410ED59;
	Sun, 20 Dec 2026 23:13:28 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 178F310ED59
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 23:13:22 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4efc3dab70bso295137f8f.3
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 15:13:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797808400; x=1798413200; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7FaaqJaoc+qtyg8o05gFFCu7w6R4mxydK6R0G2EKq/Y=;
 b=yAKONcpVQsNz0arB3WVt/0JqPbGpX699KOQB83ZJKwSjVXeGot355q+0s/crBi2Ot0
 fKdJ9vUJ0OEWfjDfdsmqGIX4x3drNydoNcudMh08k2rfJgJQWr4eIJak0uCCCOn/DfIs
 dmuj2J2/Aghp/Lq9duVLywy37+Vne+0tx9oBDW7lWVzc8NTrW/9XP0C/B4EtAnS9HzPE
 6AaMrCZQxqFIo08FhtFWkdAHXiyr8mqcGvxwaFL41dokRC4Y2Li8EL9qxi/WJvLigiIn
 gR9wLuKR/gDcWd2KXAziu6Nhb2eZ7qpGbyPBSPBqpxuLnGqI+WTg9FdsvSoXmlxjRLtV
 nv8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797808400; x=1798413200;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7FaaqJaoc+qtyg8o05gFFCu7w6R4mxydK6R0G2EKq/Y=;
 b=qD5v8ZAI3nPJDzmusWSFcxQdljGJK6GWT9Rrw+MlDAOzeQLw6gCmXgdeB8YSFa6Em+
 /xy06f/fbqeDrXKy+s+8pfiJBHE+vaaXJG5YO1mwXHdqRejPb2izuxZ+ldLkEDQBQfXZ
 3iqVJxwqlRAPRoEftzTL7BConGpGdgx0emf1lljInHpQIP5SBLly2o50R2MaNpjNMkV/
 fKa98c1o3xvfTcdO2SdMNffO8lfZfghPxD0d+QhWzKM5u3RrgzYuxsqnwKnHB5ys49sU
 6eoZPV305XswT1rARADZFGmvl8wRt6Jdggp9qv8lbc4pJvczkfiBlvNZwJtkRWBq4vRl
 hxIA==
X-Forwarded-Encrypted: i=1;
 AL+hErEgAl5qXawlhiAA3n5Zz5d3aqlDD+VxUjl9MQZt5+k6cmJwgguFJs9IUUljeScv9m2bXzf3l1fedh0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE3ZS5IznpDPk3kNGOoZy1I6YKq+nFysqQt+ZVgEjGDVMMHOaDH
 wXY7DSydleKLjPNpAEhFvbHAClKAwpRIGwL4dBbuoXYuS3+Yf9YDyx2i
X-Gm-Gg: AZFdTZfTgF+UP8rd3N9DJ/nE5uF25xXiSXGURFJTJschxQ918cygnIvxEHV4CnS27Kr
 /0G8kjqM+gmMpTsO0VQPkSw3VixFf0w7ePAXddumMTgk6ouEDnWrJ3KM/ZvOxXejuwMcQyWM/Zl
 DnrKkwVF5XqLiFBj8eedqpLQIBfTXcDy7mDrElT4kAvP1hGiPPMhLaBzwMpFUHsETn0Eeoiq2Yb
 PbC/+3Db/tRbBsTw2EsXXN82x1mJPCjFft0OEXU3t5uIpaPTVqNATkxVMceDm9LeFXTqL4U9kot
 zW96x43VeulEv/2T+JbJW//CZfg1QwKvXzCZOZLNaAVSa4dljvb5mjJfudcqvW8R8viPHYQ7q2B
 3E1Ii3jwlYlhy0nruo/ykYJkvbNqA3QBeEvDRhtcvpEQaC2SWr+xwhhTPfOCAHG+s4AFpSdNzP1
 aYITtqu40tm0GrA5Ety+969Nn/66Cf1utSP+UjUKyJhQg5g/CYXWhv0yC1LkZ5GR/+T6QsJCMs8
 coycqXeIe0vjpaA0XJXKJREh4idy+WoWV0haAV2ANQ1vi9tjtc2yTWWDZJL4G4MQVw9ixyyVQ6o
 8norTUafZ38NWghaWV7KsPNbO9u5F5GH2DgxrKuK3JylXlNYrGZRVNLd2u2upZ/04qdMsvE7PRw
 vEbu13WWPeUSF82HWopyKBeVH
X-Received: by 2002:a05:6000:184b:b0:4ef:da14:d2a4 with SMTP id
 ffacd0b85a97d-4efda14d551mr1824001f8f.11.1797808400467; 
 Sun, 20 Dec 2026 15:13:20 -0800 (PST)
Received: from debian.tailb81abf.ts.net
 ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 15:13:20 -0800 (PST)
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
Subject: [PATCH v9 12/13] accel: rocket: Return the error when a job of a
 submit fails
Date: Mon, 21 Dec 2026 00:13:07 +0100
Message-Id: <20261220231308.40951-13-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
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

