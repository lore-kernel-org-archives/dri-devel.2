Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 664E0606A6A6
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GDaD8z78
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 07B1610FD77;
	Tue, 15 Dec 2026 10:43:50 +0000 (UTC)
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com
 [209.85.221.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 13A3310FD64
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:43:38 +0000 (UTC)
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4ad6219f7d8so425466f8f.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797331416; x=1797936216; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xbbpFklVZK9DFv+Ox35nSRZYigNQQFQ+Hf+eRZd1qoo=;
 b=GDaD8z78kBSQ15zIcJsQIzKWWEZDjqVY4KvLABhXtSaEOfAMYIoqO/krOXUd7WEO98
 6xA6vkfxCsM47WlB2S4pg6CaRaLatT9aV/51FMA28fYx3ySmQiJrd4NOimQ78pvMaEuv
 T3CZQKrObXZa1vhqSMLZw3HGnGDAEFkXyaC4GzJURYx8XEWH5Rdd3cdL/C0omkCP4ZKQ
 IKQPs53rMjyl6iPEhJ6Ldw7G2raVDFHKD5BHnr9oE7MiQD7QjgHFHhnwWxqadtIigd0O
 8hFMrlYeg48OTYO75bhQOOaNH44+9zV9/cBLWyv3+BQBcXg4OOFVM8srPWhE3Cu9PMuN
 hFYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797331416; x=1797936216;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xbbpFklVZK9DFv+Ox35nSRZYigNQQFQ+Hf+eRZd1qoo=;
 b=NdT3iQo59U0EYAILEfWCyN1S776Ru2nkNevEvD7dO4IlCHBBEfg3e5cHdBVhzMpqXp
 Yd5V9fJuKFaR+uDrV0EeR5sjHowlXree9nBMVHZ1MEfC1w+Imz4P2F5ygwTFL3jr3C5H
 GGSQC2j3gBmbS64q1nkIW2YILcIoJTV49yaeUtoJwbcB2Oc3HW0oQEjS6xTEYLvmatXu
 MOsOlIUQbvW36A/v1dZK2P/15tRpQteBvPJz/R/8EkxKDaDFPSO402kMyvVjkON+D0RE
 imyGR4fee+UlQEzuCIK6AYRC90M8CHpv/y6BMUh4eIIiySxG8STqr9GsXMrBgo7jzG2l
 ZDvA==
X-Forwarded-Encrypted: i=1;
 AL+hErHHEWJnHVuywgMjZYvbVh9SozBJOr5SUP1OSpQxvDT46WddsR35f8kBLryFgtOIdLi3KM+sWLDoFPM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEHYRruaZPSPAMGVHh8MHwOkHCDDydqdBfStGJiNAY5SRngR+mS
 C85zSeyywnp1lFCM+Aiag+iECJ7iEPgjMRf45bpw7o4MrOxGITAy3fPt
X-Gm-Gg: AZFdTZemMGfPbr1v2WGPmR0ZgEVUJj2UZRyTTFLxCHNB3S4sowFWd8R24K1KDNuVbzR
 4QiooyfpHEnPEIFrt6Y3SXHQNsB3tgGPPaZwygdWjviYjETGpYJxEZO0rWHGU/dpbC7CKNiIhen
 Whi402xpJIvwrWFLRPok3x9x7BknWBYkCbypFkrOFrchWo4lB+N3ejLGhP7x3UVYylg4LLoKvuW
 Vy2WQoCUr4N3AyuQkT8YuG3EdROJd6xx0vhxS5Qd5mKmvixfCxd2rNGHoUHrM/gEgUc5CGhTpIO
 XhHovfrzIq9IE2VQd/THwLSkdR/zBmlusWV/3X5R+7iRxAxhRWMwDxzaCMfEsVOwokdFDaAaS8e
 NkvYd2QSqwqCByK4vQb53U400NcDGOEMOwMmJpLHxZD4v0pbJGThzXoxE9jaa/f4PP5nJn0n/5w
 1wS4ns9kr8epVzKgbQFB6izvV2C5lI5piBbOUmCJgvY3EwfJugafMEHmpZx27+S1qjzb3PNRScF
 xp/X3tbB3uv0bnBxxA/GNEAHnD/5gYBigVNmacQDh2IpwdT2PTcz2DYbdawLODAi38rQcMk5bAH
 cdftpAqBV4XtUaHknFUh+coVe7mYe8HQsXpLF4u6wWMZOdoWKcJKvp2CWzHF6aBhrlgIcdzYkPk
 =
X-Received: by 2002:adf:e002:0:10b0:4e3:2d11:9f38 with SMTP id
 ffacd0b85a97d-4e55a2126a5mr11816284f8f.40.1797331416364; 
 Tue, 15 Dec 2026 02:43:36 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 02:43:36 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org,
 joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 04/15] accel: rocket: Reset the NPU before detaching
Date: Tue, 15 Dec 2026 11:43:21 +0100
Message-Id: <20261215104332.1959585-5-midgy971@gmail.com>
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Midgy BALON <midgy971@gmail.com>

 the IOMMU on timeout

On a job timeout the NPU AXI master can be left wedged with
outstanding transactions. rocket_reset() detached the IOMMU group
before resetting the hardware, so iommu_detach_group() ->
__iommu_group_set_core_domain() asked the rk_iommu to stall and wait
for the in-flight transactions to drain. They never did, the stall
request timed out (-ETIMEDOUT) and the IOMMU core WARNed:

  WARNING: drivers/iommu/iommu.c:157 __iommu_group_set_core_domain
    iommu_detach_group
    rocket_reset
    rocket_job_timedout

Assert the core reset first: it quiesces the AXI master so the
following IOMMU detach completes cleanly. Move the detach after
rocket_core_reset() and out of the job_lock (it does not touch
in_flight_job).

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 454d465a3..10ed89725 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -424,14 +424,20 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 	scoped_guard(mutex, &core->job_lock) {
 		put_job_ref = core->in_flight_job;
 
-		iommu_detach_group(NULL, core->iommu_group);
-
 		core->in_flight_job = NULL;
 	}
 
-	/* Proceed with reset now. */
+	/*
+	 * Reset the NPU hardware before detaching the IOMMU. A timed-out job
+	 * leaves the NPU AXI master wedged; detaching the IOMMU then issues a
+	 * stall request that never drains and times out (warning in the IOMMU
+	 * core). Asserting the core reset first quiesces the master so the
+	 * detach completes cleanly.
+	 */
 	rocket_core_reset(core);
 
+	iommu_detach_group(NULL, core->iommu_group);
+
 	if (put_job_ref)
 		pm_runtime_put_autosuspend(core->dev);
 
-- 
2.39.5

