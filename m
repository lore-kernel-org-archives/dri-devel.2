Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F5C5606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GhwRLUK5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 38FA8112D70;
	Thu, 17 Dec 2026 08:04:35 +0000 (UTC)
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com
 [209.85.215.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 963C510E2C9
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 15:18:10 +0000 (UTC)
Received: by mail-pg1-f171.google.com with SMTP id
 41be03b00d2f7-ce14d974ca7so668777a12.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 07:18:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797434290; x=1798039090; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=vP42SdeDHOUq+sCLe4G2joEFFS378BaklTSun6vYeI8=;
 b=GhwRLUK5endX2aeulnnnaBmL58wcYxeFJxf/AnuaQMvbC/RaLIR33R94lGnMUi75uu
 xIYmepUu4dcwcNKFYdMnBUu4ztB5rOofJqjlJTo+ROP3UMoCnyKBHbMfS2FlklICeND0
 vZu57cgRdaRMk220s5AskxqL8W2JLp4q3moatuqvpHGnv6W3+Q/aOgptLpCYVAK75A7Z
 8EKk8MA7L2BNSC9jwJJT2H0dJ0ppCsM6QbwsoEwynlITFde+sSSrkIbPVsYCLpHDBBTy
 Bim06zxFa0mw9IHgnEDGWjA6bHtZmS9vn4XCDAFODtmeA/u3d1MyNlyHVrjeaegIXLHj
 HN9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797434290; x=1798039090;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vP42SdeDHOUq+sCLe4G2joEFFS378BaklTSun6vYeI8=;
 b=ZXpPWw4Cmvccrcq0R38faobU3DV1Q5HwTCmrFlzqL/Qhq/YYSBX4pdkhZQ6BS5jxsC
 giprS/yCXJdauFl00pK2tJw3lNT6rrg1HmWXiKM+st099PW4jagGGyN08m1K3H86F/CW
 YshBNU1BiVIDfJZDmCOj0mXlLoMwlcKhz5u7x/n0x2yW7NKxjDY0/Q/58xB3dfp/iD9u
 8KH/q5xyw//6mSGEtLrAIEO3Y8LUefeM6VtSbisOT+g3wRubL3yR8m9Wc+cWogQ879J2
 JrgVPzIw54u/QqDLQdmkB9DGHyYf40xOheZPM6K3ehiCjY4B3mZCIIE/ozsR/Xj+s+nw
 r64Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFhj8GGUyoS0Fj/rwBZUUgXCf79v3Fk4WFsK+W4YuNoxfPvhOIJWqwe2oqSQMlxgZYHztBHwNSQVyc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFN1MBnPM1xNRlJ+7Kf1DASlfbcVrBnKcTO8nvSNeLlMKcFjwS1
 mpkwB3Ve273juBCEAAgivwXJPL1aT7Di5uycMi6ccO5ei8NILSh6A5cDc1FG25Qv
X-Gm-Gg: AZFdTZcJFYiY3S4ne6EG5wNwM14b79vkhcxTM7HfeNorxvHkpMUcFtq0JrPhkJObIxu
 veuwb6xnJ5vukrJZuVW3T3ar3QH9Gz431a5hQB/o1NFMG7AvmJ/FLYH9E1twp7blZSb+cRqd+qs
 5ug5BYkW9YEqaoJ3KOeQzRcp0Je3yEQBpiVRi8zK7RT9dnBph8lcOGK7fqnuyJJyKZQT1VXRERx
 v8WVCq4KICqu2rVxxfB3Bk3r80dUsKWojbTfzB6OYT84AvqaH7TH+6iv6Cj2qc8vWsYOi5/Hds4
 24b357KDzSOJLvhJn/tD6Dzic/JiQVJP9VqAxnW2Q5Q9XE6/J/zj+roCfd3Sw+PEjWBnFFCoNHz
 h5ByHarMPu1GNfy9JKEqP5/U7Y2qmk9SifVm0zIG4UyofWGPaEZmFpUqa/FQf2T4c6Pdgam612q
 EMoC6ypa8V7BuuEzdF4l9nEOMLFMiW0WjOKa9qXfGR+KTnN91E0C9S8C4pOEaqeOjy3ADVRQvee
 ZHxJDODcx4oJzdPkRm1mbp3JPnwWgV2ClagLBqaYUsoH098/uTbB2XotcPJY0rYwK+Ydq/gRVJi
 qnenZa23rtuyLlU7fKFLpAp5dERZBYe8VwphSdYkFfuOMqdYCQqvbl43qXEActSSqqOHinOuxE3
 HkI0qyJpqMKPHlCz5aSUKgLvASIxld4F64Q==
X-Received: by 2002:a05:6a20:2449:b0:423:116b:9e70 with SMTP id
 adf61e73a8af0-428307ed81dmr3213099637.33.1797434289872; 
 Wed, 16 Dec 2026 07:18:09 -0800 (PST)
Received: from ubuntu ([110.9.142.4]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce3e6d66eabsm1609663a12.15.2026.12.16.07.18.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 07:18:09 -0800 (PST)
From: Sang-Heon Jeon <ekffu200098@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Felix Kuehling <Felix.Kuehling@amd.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] drm/amdgpu: remove unused doorbell_ida and queue_id_lock
Date: Thu, 17 Dec 2026 00:17:56 +0900
Message-ID: <20261216151801.418652-1-ekffu200098@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 08:04:22 +0000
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

While reading the amdgpu driver code, I found some unused struct members.

Patch 1 removes the unused doorbell_ida and max_doorbell_slices.
Patch 2 removes the unused queue_id_lock.

No funtional change.

Sang-Heon Jeon (2):
  drm/amdgpu: remove unused doorbell_ida
  drm/amdgpu/mes: remove unused queue_id_lock

 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.c | 4 ----
 drivers/gpu/drm/amd/amdgpu/amdgpu_mes.h | 5 -----
 drivers/gpu/drm/amd/amdkfd/kfd_device.c | 2 --
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h   | 3 ---
 4 files changed, 14 deletions(-)


base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9
-- 
2.53.0

