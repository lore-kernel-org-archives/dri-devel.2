Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40440606A336
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:35:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I5bBM44D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CEF9410F828;
	Tue, 22 Dec 2026 08:35:33 +0000 (UTC)
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com
 [209.85.221.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 39C9210F569
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:15:30 +0000 (UTC)
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4ef905a6745so817197f8f.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 03:15:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797851728; x=1798456528; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=hLCTOXjtqnI7uReD4VxcvYEJ6zdxmcklKSwxf/jds+Y=;
 b=I5bBM44DC7wJ0TfplQ1F4o82Utd13WC1jBqjlJEh549YZytCHIQC1iXDmFRVmSdZis
 oF301vgMcS3Xj6ogBokHVpDYZskm4wjlhlhfS3ATZkR4cHS4hEt5Ep0CXwBg2B/s8rER
 XHy6WaymRqayADk+XLd8qnYR+7WeQD+6fcjQR/dn/C72RT0hOGecaOel1a4NqYZ/KXXw
 bzSfGDKwTBV/L0ipd+YWH44Nh7qjfXbFw7tWRESBIIhhnjLFfNjRpYjSmye8AlsKfaBb
 F2uIn9DNGPvB4yF4y7ONiuLH1SaPhdYq9yfjunn2fsTSbT+61OI/jhmwlwkSzQ6ASnL8
 HaCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797851728; x=1798456528;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hLCTOXjtqnI7uReD4VxcvYEJ6zdxmcklKSwxf/jds+Y=;
 b=puu4s+O8VN023kxOLvBXFy3LhObxoZR9PXcn+VoYPh0+tWNA8gDVstfh1BOpG4gshI
 +NC9RXDawcDxq4QSUxY1Ywoq9oE6ma/aNHfrxlBt4VEUZDEISuArmlQO58iFNUF5pdcj
 qRRTNGd6lbqx0dLyMNGFGiSh5YtNf42ihmrux13NSshsbsslF7QzC8Vo7zKMQgxUirs0
 KdLPd95FUu6yr2aT+DWrgTYbWU/3Ctf5TQrajCHWJIUTNMOmoWvVJVZiOc3Pvb0S+1oA
 3hmd+gEZZ+10dDcjv07qpQ1RZjNEsgb4/1/yMPUvtVe7LEqnZeIfcPS6ahnwnXA6faXD
 69dg==
X-Forwarded-Encrypted: i=1;
 AL+hErGOxY1k77NmZKmn1ZrOg+hAA1P+Pao952PFOxTf5ctMHBcAVh5x8NQ8bf/PdPwOOrur8leIPkFxmNI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHcf9wzwikOU8NE7P08IhWBr1oiDRI4ZRU70om+eqt9PTFSF8i+
 VBjJP4Z6l+dh8fVyijoGmxUqCwaH3jy0Ky5Uo4z7M84xANKK+B47C78=
X-Gm-Gg: AZFdTZeDD7BqGp/UF7vSm64m9CDj4TS6zuBRbBRU2m4/rL1u3Siq35BzHzdPQM/oV+q
 ZGdjvVUzFrB1eNtkhZm8PylNZJ8UYAghOWw3nj+hRyRXuNfSqMcC9iNVio6rWgNkh7+1Dgt/vM5
 ThrqyOUVwI1M8GtxWI047L1udW60WwCBkBC+JpU6ALqJhivbM04KkkMcpR5DEs09HzgJTdeH4Cc
 gBjcB8o2METV0nCZf31J2eKCl+rDhKCzEhVDG5gOvUqAIlamju1mwRTc8WbLBRvIeJ0XW44dq65
 +GeZkLmpRGgpH/gTEnU/3l+lLGa+cP+DKrY2hte/Z8PqL/yVprJe4DdYDypZlpoUz89P6p3uxw5
 fqwRT76W/KclmAdsMEUWqxJoaXk1sushrk2n1h/5hJVhIog3F1J1lDbgFrrDk3g/sdiJlU3fL97
 ArvPXU2l7MaPAyKvgg30Y+y89PokarAJ5Ge9LRaiESuaj/SoICIBHSan/4xU8yp4d8d8IsF1eHD
 JIhgnW8yNKjhdc9Nzm3kZPGkbw/zEKqXSH6UR5Pzwf57tay5RAUIh4amd4EBf0J/jgZzRjnJVOa
 IIaONEVPAFevjf+a1o+F6+vJB5UkFnRZfghD3Os7em0CV6EVB/A1REO7lzFG2QTwLV77wOWYX8p
 LdUyN+/4fH8aAPdLSyHtpe8M=
X-Received: by 2002:a5d:5c83:0:b0:4ef:ce18:ac83 with SMTP id
 ffacd0b85a97d-4efce18af5emr5542420f8f.51.1797851728227; 
 Mon, 21 Dec 2026 03:15:28 -0800 (PST)
Received: from book4-edge.tailba9a2.ts.net ([77.39.161.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee19e0307sm16017563f8f.43.2026.12.21.03.15.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 03:15:27 -0800 (PST)
From: Nicola Nicodemo <nicola084@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
 Jie Zhang <jie.zhang@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Nicola Nicodemo <nicola084@gmail.com>
Subject: [PATCH] drm/msm/a6xx: clear initial bandwidth vote on GMU resume
 failure
Date: Mon, 21 Dec 2026 12:15:26 +0100
Message-ID: <20261221111526.12324-1-nicola084@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 22 Dec 2026 08:34:15 +0000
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

a6xx_gmu_resume() calls a6xx_gmu_set_initial_bw() to place an APSS
interconnect vote via dev_pm_opp_set_opp() before booting the GMU
firmware. If a6xx_gmu_fw_start() or a6xx_hfi_start() subsequently
fails and jumps to disable_irq, a6xx_gmu_pm_resume() returns the error
directly without calling a6xx_gmu_stop(), leaving the boot bandwidth
vote pinned.

Clear the vote with dev_pm_opp_set_opp(&gpu->pdev->dev, NULL) in the
disable_irq error path of a6xx_gmu_resume(), matching a6xx_gmu_stop().

Fixes: fcf9d0b7d2f5 ("drm/msm/a6xx: Add support for an interconnect path")
Signed-off-by: Nicola Nicodemo <nicola084@gmail.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -1411,6 +1411,7 @@ int a6xx_gmu_resume(struct a6xx_gpu *a6xx_gpu)
 disable_irq:
 	disable_irq(gmu->gmu_irq);
 	a6xx_rpmh_stop(gmu);
+	dev_pm_opp_set_opp(&gpu->pdev->dev, NULL);
 disable_clk:
 	clk_bulk_disable_unprepare(gmu->nr_clocks, gmu->clocks);
 rpm_put:
-- 
2.50.0
