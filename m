Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDD11606A32F
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 10:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zpn2/bIf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EEACC10E079;
	Sun, 20 Dec 2026 10:21:39 +0000 (UTC)
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com
 [209.85.215.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C9BA10E07C
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 10:21:34 +0000 (UTC)
Received: by mail-pg1-f170.google.com with SMTP id
 41be03b00d2f7-cd69a8bf5e5so143203a12.2
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 02:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797762094; x=1798366894; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=D38EFguSWB4L7cfm+b27WwR2gDv6reO2lX926jRub0c=;
 b=zpn2/bIfwz7tm7C74dqpLrH6qhAZmS4Iry11PzOwWISVv2oz6HsjFBSDrQlzsAGwOd
 HOHlXkDLjnGyOiWrhjmxGJZ9vTGbGV32/WxdKW1Z2hOWFGZ93X2gNH3Z8fztQMlt+jYU
 xP0RsznT7iIyoNiO1x5x6vzVUdeghH3o6fg6CE7P/ZbReShdg6vJ78isO7RIm3tbSULn
 GdwyKzi87bEbyA684T6M30/MllMhdSpt7cSezARK8WGsjq/cv4oXbTMTL5fJYjkeAHof
 1FijJvb3y7xSyxtfiPgBMAg1hj2G4Tfb91jrAWFmBhisPnZpGRKbNsSb2Hap4hWSJ3iZ
 QjwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797762094; x=1798366894;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=D38EFguSWB4L7cfm+b27WwR2gDv6reO2lX926jRub0c=;
 b=f5Iy1Q6TejFHVX1oADgTgcRJG74FJKAAMETDRm0KQTIQ4uDD5nVb4iL2gRmQAyrfAn
 Hn3IR4WkNNIez7lLcuYxSEC/XWCwAwt+FW5GNi+nUDjBFo3Sjo5Lnez8vQDjDluEvSJw
 M3pupxx66InlicIIvDV0fEZn6s+OrSBc4cRs3va3vDlrM601wvBTSSCjc3tLA5f7/U73
 FfWJ4yFQbB6gIAFmnttH70omNFN2+wsjFpOKe89vZ1u8WngLpO0ceisfvIe++iC6a26Y
 dQ7uxywYeHtbKi1o89RhOYqE+hyvy7Rl0otIUgzCi4t9r60bxTX08cXlVBS+FXKbrdsU
 DZpA==
X-Forwarded-Encrypted: i=1;
 AL+hErGZTLrYlussz99p2ceV5YYWYO3Bbq28Ti78kcCFZEYLfOFjf33l1R9SRwOk3jjODfQkyzioYGFUPQk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEVT39sr2SRdJSYe7VK+sXIcQ+oPJrFU+DtDTMjIFYBGZQ3W3ne
 EGEt5cUUZj20fGa4Uhe6yySu11sIu/z2Acdw0jKSZQszyqAhzSAs1yxZ
X-Gm-Gg: AZFdTZcKct9nJIWNsJnmboFdX/yblhCWSAcrPxUPHQk4ddllAHnWs9NyjY3y/9bu6Lf
 G2VzuoGMHCQL5Dro98gAJUlxs/toPA9qiqiYbpaDOmi5+pSaNPwh7rwV3Qyako/Llnd9K2GtCOo
 vHDxmaozz518vk1bvNwpipP5EOU64KIr78TKi2Css6kR6Bbkl/sa1gzd303OzlBDIjyOTEOSwF1
 83IImnTTD1qoPA9LBnQEMtuT7aNVlwNdGRNQAfpSc0wxGt8wdszMpQoTSt30flMBwaAnPRfa7UC
 LVezOoqgqVnrTUPRG4laNLdhUkFME1R1JiMvAO/SSqSTj1FEd8MH6Jggkz//la4Uh9s8clo4JJ5
 Gx4RUWhIMu/9hRImUR/WtmkudUadvp4rEkInC5YNJrEUxwmlguXocXinr4+b5Yv3t71c7iK4ah6
 aYvDWeA3KTC4lZW6A7RhAzfu2/7pPSEVUkgbM3rT2e3wwCNBEvyZHPysYcGzxF4a+HWEGPnrqGt
 pADrake284LwAXrcNq7WcYq+PSGClqWg4zJTD2jDMaT5/zUbZosqg4XMy38wlP77cDizCo23U2W
 fCcyFgar7pJfCWM4XSPixZdXH29FizQvjte7tP/cJamUv8I=
X-Received: by 2002:a17:90b:4c86:b0:3b3:bcc2:490 with SMTP id
 98e67ed59e1d1-3b9b349605dmr5398951a91.1.1797762093834; 
 Sun, 20 Dec 2026 02:21:33 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9ae221f3esm6485706a91.0.2026.12.20.02.21.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 02:21:33 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Qiang Yu <yuq825@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 lima@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] drm/lima: fix crashes and overflow in error task dump
Date: Sun, 20 Dec 2026 18:21:26 +0800
Message-ID: <20261220102128.1492541-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two fixes for lima_sched_build_error_task_list(): patch 1 stops it from
dereferencing the (NULL) scheduler entity, patch 2 fixes an integer
overflow in the dump size calculation.

Changes in v3:
- Patch 2: compute the size in u64 and use a single INT_MAX bound
  instead of several check_add_overflow() calls.

Compile-tested only (x86_64 gcc and arm clang, W=1); not tested on
Mali hardware.

Li Sheng (2):
  drm/lima: fix NULL entity dereference in error task dump
  drm/lima: fix integer overflow in error task dump

 drivers/gpu/drm/lima/lima_drv.c   |  3 +++
 drivers/gpu/drm/lima/lima_sched.c | 24 ++++++++++++------------
 drivers/gpu/drm/lima/lima_sched.h |  5 +++++
 3 files changed, 20 insertions(+), 12 deletions(-)


base-commit: 55a36ac33a2cf0f64477c5d51d10a70b7a7e39df
-- 
2.56.1

