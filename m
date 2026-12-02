Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C541B606A686
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 23:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=INNu352M
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F0D59112689;
	Wed,  2 Dec 2026 23:47:07 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C9366112636
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 23:47:01 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4cf418d85bbso82786f8f.2
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 15:47:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796255220; x=1796860020; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BfL30uAR0taRBTIejWET41BZzkrLEa/pbURvQxiXaqM=;
 b=INNu352Mm5siW4vAPQ+o9fEQCrO2pLlLZ5/BtFuCSkNlEHMwFQDv6E10mJVx1IPwk2
 HsT13ZhlJtrA2eT8dALyXZPnPuZbIQJhVctdU2086IgPzCTUqzINCOTv/gok7SQF4rM+
 dyrxEu+U5TNRdyxy6Rt/Pz9w+DdWiIWQAiwbsZUr7/shGpn7vUJ3zS4/5BT2f2HMpOB/
 yHWyjIvQYtHjMcBPux7AluOlWWePzYkceuFGAAPXFGdvdsU0pSlMOiO4hjzfEElOs6Uj
 ZGnD+xOWUdnxRMYy9D9+jjYBUUKteQPbbdz3kXxku37K3c/vl2Zpa3A5HrwwCDNqlykU
 zF1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796255220; x=1796860020;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=BfL30uAR0taRBTIejWET41BZzkrLEa/pbURvQxiXaqM=;
 b=EebkJB02N+l+TUzHlfur2nOZ55oAJ6CGyYZiD60RAvsi5kt2pPO3MpT2LnBdm8r9eU
 bLnCd+0OgsGSOOMzEWq8ikZyhzWK2Ch9Xev4Dq2KNBtqCv8nKpyOUKId/ISK3Fg38GTE
 KQfV4XF12FTYuZG3gPqCbEvPfnt25KpwPx4cRtb+rkPwDneg0qBZOAZrQkrsYtKOlUKU
 NbZX6AleZ3GzHECyuu5EYYtsGrAKFffrdazjFdKK332BUJFzqlTG04+iI60jxTKcbA4V
 LEPcC9CS5M68gmMeYF1rC9iA/MrxGUAkVQ5wE38HeQomEBZQ3cmhjS3FhYlZQHHMZJcO
 SSog==
X-Forwarded-Encrypted: i=1;
 AL+hErEy6OrPV5bG1C3+6P9+sjGRbfJEjl9QTro/8NwCIP38BU0TZ1sO8a1f9guAF0pYBH/PuHxDG30/u+M=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z81V8YJ7jIoxHp0/7L7GnjJZrqlnnjv2cBAZ3SP8ZL/98PHw2+V
 w885tmJw5IWJk3sth7VA1vVHQZJYrexVD7PfGvYV5hWd0B0ZnFjRY5U=
X-Gm-Gg: AZFdTZdK7ogSk3gHUjSOaQnGsublWa/Q5aSHZEkkCi8nCPLtRn2ISsHDd/Olg/DYIBC
 tV0McRVRQcoIzN846qVqX8oE4CS/ViqTc5gsy0HiNF7NYp6HukK7SrbLjMWvSMTZr2NdIFGD9I8
 ZEn3IndoMGfcHNfka1phkokKuDE26dRCaIu0eo2fMHJABUTcHhioKbDUp1jyfoKLfUBxG1B69na
 HoDolNWFRSOWSQc5vWMBdNP5RkZb76W3bkGwXu8aZ2KliordO67GOaWjEBj03puQSHjuZ331670
 ClWxhVV7heLbqD9IO4J9Ex99TCPXgNgul1IU1RPtI2Kt8QJUNKuc+PgKdDfxvGqyHmCjhSCmf39
 1kBAnexu8o3L8C+DgSCEQAkIBCCkUOXH93Qz3uVhJsSVFJv5TQqNRAlYJA4p4eji5P9IytmH5av
 ODTkKwiiwR64LQj4+xb6mGy6+0uT9b+5TaE1SXwUXPNvagPN+kRZgxkWIqlabeMYZBfGdwslv24
 +YLmk+IhwyAHU/A+mq1V/UhZsDKDJQVnlfZ5sxYLjpYJSkmWMDu6Ol+N0aqoUmQChWHyv5+RkkU
 T8gqHi8t3qR5Po3UJ4XQzEAdvollIlo5fzG0qiOWarHOgASTEgs0DVD1prgBqCY6N96djNKKzLp
 blENzBPqFrHZOyRZUe/FiiGsNrNJep/g2T9+f
X-Received: by 2002:a5d:64ef:0:b0:4b3:e605:15d6 with SMTP id
 ffacd0b85a97d-4b3e60516a7mr68098986f8f.55.1796255220122; 
 Wed, 02 Dec 2026 15:47:00 -0800 (PST)
Received: from localhost.localdomain ([193.207.72.118])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4cedd6e042asm1627649f8f.41.2026.12.02.15.46.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 15:46:59 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Xiangxu Yin <xiangxu.yin@oss.qualcomm.com>,
 Dale Whinham <daleyo@gmail.com>, Stephen Boyd <swboyd@chromium.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH v3 05/11] drm/msm/dp: avoid synchronous runtime PM put from
 HPD IRQ thread
Date: Thu,  3 Dec 2026 00:46:34 +0100
Message-Id: <20261202234640.9379-6-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
References: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

msm_dp_pm_runtime_suspend() calls disable_irq(dp->irq). When
msm_dp_hpd_unplug_handle() or msm_dp_bridge_hpd_notify() executes from
msm_dp_display_irq_thread() (i.e. inside dp->irq's own threaded IRQ
handler) and drops the last runtime PM reference via
pm_runtime_put_sync(), runtime suspend runs synchronously on the IRQ
thread and deadlocks in disable_irq(dp->irq) waiting for the currently
executing IRQ thread to finish.

Use asynchronous pm_runtime_put() in msm_dp_hpd_unplug_handle() and
msm_dp_bridge_hpd_notify().

Fixes: 3ea2d1c3d154 ("drm/msm/dp: turn link_ready into plugged")
Fixes: 5043357e75ba ("drm/msm/dp: rework HPD handling")
Tested-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz> # x1p42100-lenovo-ideacentre-mini
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index d522b7d254b4..1b179596d796 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -495,7 +495,7 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 			dp->link->sink_count);
 
 	if (dp->plugged) {
-		pm_runtime_put_sync(&pdev->dev);
+		pm_runtime_put(&pdev->dev);
 		dp->plugged = false;
 	}
 
@@ -1633,5 +1633,5 @@ void msm_dp_bridge_hpd_notify(struct drm_bridge *bridge,
 		msm_dp_hpd_unplug_handle(dp);
 	}
 
-	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
+	pm_runtime_put(&msm_dp_display->pdev->dev);
 }
-- 
2.25.1

