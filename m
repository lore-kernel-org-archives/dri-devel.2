Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9615606A6BE
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:12:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bakRFMbN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B6EED1124AB;
	Wed, 16 Dec 2026 08:12:02 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 86E981124C4
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:11:53 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4deb7e5518aso1217654f8f.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797408712; x=1798013512; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MliKtp/jlwNSf/lRYDpSh3lfq3RTpXzZrQPGdnyDFoI=;
 b=bakRFMbN5EwCx2fsKT1awi1A8gSeFB7YIIKwf2hvUWCBvwWrFTIYXq5vzglWC0FKRA
 x8ocxMgepgYzCGQGtwwvXlE0pArxYIf0+++DymZ2zeH2qBlhQ9aoadE3pB2kIMyeCt+p
 9drufbwNlwKT/EtFfBeflGr8nLQv/1BVkxGo/6GDKEtnl4Ywm+ZNih9BamQHxPRGQ1Rt
 8QZm1mgBh8eN6EB3XO/Slic6+23t56JI2qVk788sTdWdooQblAoQdu1oXIrg7esQEoBp
 +ic4QViGn4dOy2jGKzlSlwlFTVQIZqIMKgQM1buk9BoHKP/6pCfJLCtd3kKMIIfHSz8b
 vLyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797408712; x=1798013512;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=MliKtp/jlwNSf/lRYDpSh3lfq3RTpXzZrQPGdnyDFoI=;
 b=Wfs7fahTbuKW9eMPyGxi0hak60CByy7sjtKodJNxmlJw6+HNSaoRAB//ELXkWXOj4e
 zBKgXWJcgZH0KCJ6dphaBrRs/4nV6/5A39xZ/btks61ZMbs7eyQceMvKYq/opjTL3VyX
 8TeC89ZVlo9viZLMHiG4pX6+r+prAOonA2XNA3t3UJaKdgpagY2baeiu0VKGQKx5gfEd
 OaPX3dYwC+Buwxx6YCkNKqNEyzfd7NdUrOwTIastQ6Dx6iOA1BUomwhMHRTOZrVgpXY/
 42buPXopV/W63DVmsSRUKCvK2Ld+fLAFRVY0niQ+UmQnKKQ6X3tP5a72ZqTC68juiLm7
 Rnzg==
X-Forwarded-Encrypted: i=1;
 AL+hErFHosdYhV72cpP9DXuwTcplnmbO26ZRp3u8NNRiRgZh+AxNF4lFicA80TUVYQr+Jb+RvCcGUDIsYEM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uESnxpyMbkNMtQAFCNGuLEUUCSMh+mk48S5WSZsg3q04m4iuYuN
 es9FSicEE2MxLVzvRCcbiPh0zcIe0BpzEY9L7b56SUep4aMnsFvoA5Gc
X-Gm-Gg: AZFdTZc1pBpl+Nde59XrIbsdR/9NkCE9BONGpdmuKwrrQ3OpVezQ3kqVd/rn66jsL2f
 MDFhWSmn9cNfb9piBAlhgVRR8LNBbAxIan16GihMAcEEQQZHpRAZaeBkl32usoz58/ebe+xCsPt
 9K+02WsXtGXLnqgRJnys7Vca2I5Vmg0l89j8B/Eqoavfk3BI/oHf1qUo9vKKHyOf2ZClyXfWdr4
 DpjZ830KeibQjROVdsBK2xPnBv+Wqbc9ksb582YpCI9VgHUw0dXVSiq8JLtTvBqcH4vbrCXoahl
 gsLYcDy49XzOQGUzL1bq02c7YgpO+dT5ECEN+MXgy9mzILjEB6I7W72yBEtMT77khdxU7tC2Gb9
 BI4PyPgFb2mLrtfPECNmAUUL0UCfmQWJEYqMXLMIKt16sCzYukIsyktV2yHe6Uwn5sXm5wkgXPw
 bhkx9VlTB2Rz7wikT2cECsSc79c6mLXdLqvFqhc8n+AKgpF5gqKK8ILqN5qrhmoiVYKJG84ddal
 xxV/zgxlL+8QDvZBFBD/qMQf68DP8yNDwDcGchWSV81cf+v0LzURAMkJ1imymXyOarCve9uvdR0
 Ckz5SRqVAv6XakwUlMrWB7HA3z1d1czHr9xdvcUSyusSBAAzGy8VdyPadmbYYFGNijlCt8ltzBx
 Qmudqpgob02lRTixcL3gM
X-Received: by 2002:a05:6000:1869:b0:48d:db77:d124 with SMTP id
 ffacd0b85a97d-4ea7bfaaf75mr2483849f8f.6.1797408711813; 
 Wed, 16 Dec 2026 00:11:51 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 00:11:51 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, ogabbay@kernel.org,
 joro@8bytes.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 chaoyi.chen@rock-chips.com, xxm@rock-chips.com, gahing@gahingwoo.com,
 Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 08/13] accel: rocket: Reset the NPU before detaching the IOMMU
 on timeout
Date: Wed, 16 Dec 2026 09:11:38 +0100
Message-Id: <20261216081143.2332759-10-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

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

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Reviewed-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 454d465a3..9bc66dbdc 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -424,14 +424,18 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 	scoped_guard(mutex, &core->job_lock) {
 		put_job_ref = core->in_flight_job;
 
-		iommu_detach_group(NULL, core->iommu_group);
-
 		core->in_flight_job = NULL;
 	}
 
-	/* Proceed with reset now. */
+	/*
+	 * Reset first: a wedged AXI master would make the IOMMU detach stall
+	 * time out.  The reset also wipes the page-table base, so the attached
+	 * domain is dropped below to force re-attach.
+	 */
 	rocket_core_reset(core);
 
+	iommu_detach_group(NULL, core->iommu_group);
+
 	if (put_job_ref)
 		pm_runtime_put_autosuspend(core->dev);
 
-- 
2.39.5

