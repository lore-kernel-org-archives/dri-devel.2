Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63150606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 19:21:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KUH4v9TT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7006410E869;
	Tue,  8 Dec 2026 19:21:48 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2C08010E7B7
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 18:44:43 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4ac08f4a0b2so119035f8f.3
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 10:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796755481; x=1797360281; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=S/VQqIqOndH9X924lnvOT+SlRKcC0c8YhhKa+5G9xO8=;
 b=KUH4v9TT/uu6YL/9ByQl/PTpqBdvwT2hKhc/kLWZyfeCF1wJ/bCoiszHJ1FkRdProz
 Xq0m0skx4h7SEI5hL6uOc430sqHMaGPPI0Kdf9tG4akY2FBnsOE/aYD7BGWzfFLj+w75
 Xq4qtzT6NdHfdk6oGyIKgjI68GgskViAt2NxWbS/Q7QrVy7m76PlIqh0hcJXRv1ljP0K
 rB37jaqmaivbKxkQY7PSjt7ZKTdB/Vo3YOzrEOvpGCkGS6uZWxUVyaor9UuSA1JkPMm2
 UwMf32aUnxJ+rEyEAziROYRLNwFd/mVfqq1SEUleVxaOGx7FO0bACg0sUwlwrSg0TvzL
 rYzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796755481; x=1797360281;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=S/VQqIqOndH9X924lnvOT+SlRKcC0c8YhhKa+5G9xO8=;
 b=XFkQh2CKlUGFbOYYmRFfKO91JR8qv08h8/usAlhXCARCtj+FywGSK9sOUq0o6V7oKI
 h+v+zwViEEJoFmbTI0cgxatNU/PoECJhR2QLl3Pjvt1q6I/lNZxmkJ6ah1qjoH5X0sCh
 Y6LaDPunsvizWGMA3suMV7wQEvDyVDhkoTwzhQ54CwpigwZAaTm0AFSPZc+u+TUJPhiL
 IwviL8LZB+vwGOyxFos0wZPGVRNV7v679DWtvlfHhL4dnoaA91YPSZVTtP6IOQ0VwYSO
 ZEhCTPSwhcCGoY7qSODflHQ4bl8yPMDvx9jZ7q5pbAy58RLjkrhdPDwuTu6j5dZaQxty
 370Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEPdnZK4LIbD46Xsn2bbgY+M7wmNFqMF3Uexb/uHM7NNvmS7NkyaFTHThH1/sOm2qv8qOVqr3CrSrQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEUr6Q4uUKyDvKtgU7MW2RBnChcvTxuUMs9C1K7zzMiajt2F3n5
 Vti/j98TMnQg9wuIHMIgfxcpl7ki1qrDChyS1YkJhpjEVmtIUwlcdI+0
X-Gm-Gg: AZFdTZezPUQeOh+QFHrl2mue+GNcPU8p0kKEiduE30T3wRFJI93ilVX81/i/MR1oVtv
 ltmOIxpirAUQbJnbYSQ3zFK9e2Kh4JhIO/AFCvg3UdYmpBvRo4wc4fkJMCZKEtWjZt3rHrmjQ3d
 aWib/ObmyYRDJT2OX9/lP772DjfQUCBR6vv8AogJHnu+f5x4jR4iG/PyAux76HKOENzrZLkpoS9
 l+NNequozB7sZqdv/x5LYxAGqJJ0ZjEsMiJpjfqCtHUORR2BfRenITDKJSCwSrl0jQ4bfG+onLt
 26RoJKNc4c1zPiTdeqgncK7XVvCTYMdgh3oyu8f9keVbWPrxnIAx9key6BFLBwI1K+49QTDvEk3
 tVHJsoXdRRvA1IqiY68gIRGjbGGHZi/EjGkDCVH9QpstRZdInOCRKqTpKI6sa3zdSWfjLPUlrie
 dtzpaDHo7MsZRO+6J99P0M2FC8eviAwogIDpXoKqTA0WOKz7stK2jYaDxuanlrmTtM031CNvlPs
 okvRk4deZEJy3QzlHIyl/Zk8V3oT5/GJTJhmZMAvmFBl3fTPIP1gie+p3T0YnS9xwrQTbJWIoiR
 3kqELCLdyuxIO5YwEbFcyPCp27rwZCEWRfLItppH8rfCM74TBaiUlTwhbNRJFYPcE7qq82eGJ+b
 le4GgLrtrgkSwrfwzCXyNZMKMx7M3UFRmJ4iyaorksjPpqhTHj3iiH242Nhajrwp3
X-Received: by 2002:a5d:4147:0:b0:487:1ac0:32af with SMTP id
 ffacd0b85a97d-4e04a7350d1mr414957f8f.51.1796755481549; 
 Tue, 08 Dec 2026 10:44:41 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net.
 [83.61.65.233]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e0291f1608sm735348f8f.40.2026.12.08.10.44.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 10:44:41 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?=
 <ramonjesusmiranda@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH 0/2] drm/msm: YUV plane colour encoding and self refresh entry
 delay
Date: Tue,  8 Dec 2026 18:44:36 +0000
Message-ID: <20261208184438.3580083-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 19:21:35 +0000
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

Two independent changes found while enabling video playback and
variable refresh on the eDP panel of a Surface Pro 11 (X1E80100).

Patch 1 adds the standard COLOR_ENCODING and COLOR_RANGE properties to
the DPU planes that support YUV formats. Compositors that check for them
before scanning out video now put BT.709 video directly on a plane with
the right matrix. The defaults keep the current BT.601 limited range
behaviour.

Patch 2 lengthens the self refresh entry delay on the PSR path from
about 90 ms to about half a second, so that a video player that misses a
frame no longer makes the panel bounce in and out of PSR.

Both were tested only on X1E80100 with an eDP panel and build without
warnings with W=1 on msm-next (arm64 cross build); they were not booted
on that tree, only on a 7.3.8 based kernel.

These patches were written with the help of an AI coding assistant
(Claude) working on the device; I reviewed the changes and the results.

Ramon Jesus Miranda (2):
  drm/msm/dpu: add COLOR_ENCODING and COLOR_RANGE plane properties
  drm/msm: keep the self refresh entry delay at around half a second

 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_util.c | 90 +++++++++++++++++++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_util.h |  6 ++
 drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c   | 50 +++++++++---
 drivers/gpu/drm/msm/msm_atomic.c            | 40 +++++++++
 4 files changed, 177 insertions(+), 9 deletions(-)

-- 
2.43.0

