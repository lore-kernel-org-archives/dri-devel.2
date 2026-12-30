Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 001E3606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 18:51:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fireburn-co-uk.20260707.gappssmtp.com header.i=@fireburn-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YM4L1ETI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6145B10E776;
	Wed, 30 Dec 2026 18:51:49 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A60AE10E776
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 18:51:43 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bd8d604435so67049175e9.3
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 10:51:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fireburn-co-uk.20260707.gappssmtp.com; s=20260707; t=1798656702; x=1799261502;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=4RoIIMnqRWzTuGRNi8jq3SIjgR2oABnyNdfDr0UpcfU=;
 b=YM4L1ETIYNm+U0Llapv61rT8APkhBjfvdF8AGunrHnz84bro/C/DSAAkYuUo5AXkYC
 Elw+z6FDUHcmh7CSVu5yLGhkhwrmozaVIz/m8BdSQPE3BRHedoOv0fSwdwVJC/+8nugb
 z7pT6u/02rogjnN7zZoVyrEFQ4CAUYGjXSxUtEPMIE20hXGrkveDVEHx+ioeo+LFgMTZ
 Iut2SApy/+Bz/CWCiSHwOi5nUkXuKhuZj6KLkSDp1IBxqvAIWItp4Qlar5vAbxjEr4oM
 EWsbUvHGjw7srpNO1au3Tf0cUvGcOquNOR6PKEZ9Yru7Lm/QeALereuIo8ppICIrJCLI
 b0ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798656702; x=1799261502;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4RoIIMnqRWzTuGRNi8jq3SIjgR2oABnyNdfDr0UpcfU=;
 b=L26yDsGd8QTbmvZ2SZAl7ORaaCdtdbRqILz3DdMh7dWJBOLJB63Jsj/y48KValNZ7b
 D5VCifkJf8AQqovkkHhKfKpjBhYhZtdekPCJBeb1XLewXMwh2oWWgEPQsPlKl+9MNBHd
 acZon6/5RRkI8S0KNqMVxTKgKSPxUs+f/+GUXagKP2AQDSsOYzf1GZ/90nDEyAJNc/zf
 tdz7kDY5+x5c9BXozVossPo6du/E6gF1Q0FnRyN/cudn2+2T7XyFypa3G5kV+k14swH3
 uDKX+rgjb2g+XJblOu2V5tY7W6JvHWv77DTChUd+KbvyBw4OpJFSxHBxy8U4NYVzHuXS
 oBVg==
X-Forwarded-Encrypted: i=1;
 AL+hErGmQbswGWojGoE++4mroUudTfITQb64eEkzFurVs8ous1mhXlmTs1qHgTPeO8bfB/vsPpyiUClxM7g=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGH3FUCA3+GAqiAZCbXkgA+ET/PajnS5yduxV0FcJUJJ1sEN4Un
 N159OUMQDGhfSVLURASdN428Dxn7YZAOxOV9hdAjGICXCCbM1jQLbzq45o4b5a6urA==
X-Gm-Gg: AZFdTZdXAl/62KwMRHdUvGX/qo3AqyYSC4oL4Tk9Jp16P8xnu7ObdSRepPiGDuH815i
 QLNIr3UN6ewgShqIj/CQXMQUySW00TZYqHyMWXNLVtcwogJMbgn2LS+x68JZ+A1XPIeXRVRnNwx
 qkPlpTF2ipbOVCM+ZrBKSHZFgYKqAHcbVAg/WDrvnMr/Oi1S48gSwhjSfj5eVJzLxHA5KQ4+gjX
 sc0bBXr0fUpvXmqlxKQ6fofGrJdlgHFhpJT96u0g4E8AyPEGk2C+XhRoU/DhsCKDaDW7Dwv37LI
 KY4Q2A25nVq1hJ/xYZQt9d/5ysY0VXY6WioaBmBC8ZzrEdb27tNRaQhHUjkTjsMx5M0G0QydGPk
 sHTIZlcmG8eGFTyGaq4IDIChWJqNQA1b7vvlLoBAe14CP6o43bCr6iP7trmtEdCWHHA3otEyBH4
 oXeCh1OjedMIFzIl+zL6kzZcJD6Qlb3GfuiEPHB3LRHAU5p7PYu/4/UTpIeuAl5JXejL5svcOqm
 LiGokx90nYroBPkp5gLn/Anfwg2LXADL5pWctvLZUepwWFf7eT78abPsbD5iqfxK+ykTu9CFWo2
 tdN9/Jf5QxRsJWwVq/snodl/VE8CR6bLjUq1lBxS3jLIWPsqeuQR/8jfnm0YlTKQmkXwDvmlCFQ
 CT3vD8LgkNZvluBs2K2myig==
X-Received: by 2002:a05:600d:82c5:b0:4bd:d328:8371 with SMTP id
 5b1f17b1804b1-4bdd328864fmr380369425e9.9.1798656701424; 
 Wed, 30 Dec 2026 10:51:41 -0800 (PST)
Received: from axion.fireburn.co.uk ([2a01:4b00:d309:1c00:caf1:6b20:8531:818c])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb102afe0sm750079985e9.6.2026.12.30.10.51.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 10:51:40 -0800 (PST)
From: Mike Lothian <mike@fireburn.co.uk>
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jordan Crouse <jordan@cosmicpenguin.net>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 Anna Maniscalco <anna.maniscalco2000@gmail.com>
Subject: [PATCH 0/2] drm/msm: Keep hangcheck running after faults and
 recoveries
Date: Wed, 30 Dec 2026 18:51:21 +0000
Message-ID: <20261230185123.155823-1-mike@fireburn.co.uk>
X-Mailer: git-send-email 2.98.0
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The hangcheck timers are stopped in two places and then only started again
by a new submit. When the GPU is stuck and everything that could submit is
waiting for it, that submit never comes and the GPU is never recovered. On
a OnePlus 11 (Adreno 740) this froze Android until a hard reset.

Patch 1 fixes this after a GPU fault whose state was captured. Patch 2
fixes the same problem after a recovery that hangcheck did not start. It
was noticed while patch 1 was being reviewed.

Both were reproduced and tested on the phone, on 7.4 with commit
ee76c7bb34db ("drm/msm: preemption aware hangcheck") applied, and compiled
on Linus' tree. For patch 2 a test only hook called the interrupt's
handler, as I had no way to make the hardware report a hang.

Claude Code was used to find the problems and to write the fixes, the
tests and the messages.

Mike Lothian (2):
  drm/msm: Restart hangcheck after capturing a GPU fault
  drm/msm: Restart hangcheck after a recovery

 drivers/gpu/drm/msm/msm_gpu.c | 29 ++++++++++++++++++++++-------
 1 file changed, 22 insertions(+), 7 deletions(-)


base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.98.0

