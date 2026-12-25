Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A54D2606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ug5/r0MZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D96D10EA5C;
	Sun, 27 Dec 2026 17:19:58 +0000 (UTC)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com
 [209.85.128.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A307C10E35A
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 16:41:10 +0000 (UTC)
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bd8c5f3c53so25720635e9.0
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 08:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798216869; x=1798821669; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Trud8nOS9+71uXnP5LLp68AuyKhsfqqqdEQygtRqQ2w=;
 b=Ug5/r0MZDJOYYQIq1abJuu51axvSg7x+Sq0GRkJCeHLQSQNcdY7ULge0SDpNEMs/2l
 7bBBovHWyJLySVGFL6d92JxbhOuNjhFbTXAjZmV50LtK++s7hr4aQcK432dpC+t/J4j1
 BO23TzqaXHszvC1GNkr4r5kibqHyDM4YP0a15W1ZwXjOLdeql6xhH4sCbLcX3BbE5Qin
 Dn32vXiK8nFTJ59kA1f8vDuN638bZG2MbgCIVX8Qs0GRPa9G+kspeI23tGXA2koji75R
 WBTkzuraVmNaQOY0msj4ZlLX7bCBAp4SYuImZRyXx0TLC3u7i/WDIjRFDGgTafVl/qaj
 5Vug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798216869; x=1798821669;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Trud8nOS9+71uXnP5LLp68AuyKhsfqqqdEQygtRqQ2w=;
 b=fdrY8qWJNLcvhbglyYvnKCJBQXN6nVdtfniHBNtmM/yH5gbj9rgdczCNMEz24ILE1j
 2PiMIf62oBlSe4JyECpC6JYy32U/qWmiGvxvK7KtGVCkd7u4ZWu8cNqiDlJEin0fCV/x
 ejzd0MTagnllHY8rTnyqzZsWsuDD6kyFqv2Zn5bXIgvOwkXMVXLlcXtGvjRqroIdzHdr
 XErYLo6ihrG+66+au6r5uJo2hL6+QWEGuR6ZP4yWJcMs6Gi7ChmX2Bl8hrNsdlz4yvW4
 GbBd6c8mODuNT+Wl0lJWn/hpozcO4GikBGMO1VnxGaKM2+MiNL5jb/FNyGzNVthdGMCp
 ScwQ==
X-Gm-Message-State: AB4q+uHVx7DltDkxe25J9W7p0zXSFLpSIPIDr3my1A+fmFxkfXHYNl1Q
 EgROSQgGIa0gUzfM3RtAINg/Hgt6tXKUA0VnXqDMeVHzgRjJ+Msrv57Gzpr49g==
X-Gm-Gg: AZFdTZcm44G0eTS6MfSEyf8ikRyIlh5ALWXXUNLOHiQtF8Nzykkj5/6ILZkPAuWzRez
 5wJZzYpUEyxtfjnY0chZByx1SgpgE77vitc53BqJLVKtNBUYG712EMl5jYvV+c2OQz7IGp56ilT
 AAPLl2MCwQvecOOWeX7LgF4Lbo5rP0xSWBgKjPsz+liXpAOr9HWZ4HE5eSK9N80BCvYlbwUFMph
 ZDdAW0JPeDFFPwxlXYH/IsvzBnXrmZt0hVofYyOjGtybRelvDVJmErqZpM0J3Pbd8Ws8WzIDa01
 1xfkYo/CATewhZYp2Y4rNpc+dNbSpTXDzrUdyq6LMa+OSbjNMOA8eV0lgcrvzKV/oKDsdBAB6Zj
 zlR9fl45jhjwjLTCsGsVmwNfROZEL8StZzXSxd1SX6nWMleF/RZK2LrpZ2GKBFlUdl/pFeR5lBH
 xFtVgK3F2ay5kMTLMr9PKy97UxJnwedl+KQNCIziVGdWYNRIkPt2J3LC+UNqZghsGQbJhhUKc3t
 8BfKijcqxFm2Qk/ICWsXKyvJuvxpwmCUvsta3n4+SW+fy2K5mdABfJQKB8KDfSH9x9xWSgfZstP
 9Cq298G9L0DAnxZAHA1eKRf6cIiLrxkELOHZs5k=
X-Received: by 2002:a05:600c:8b17:b0:4bc:67b9:d1ed with SMTP id
 5b1f17b1804b1-4bdcf8e8992mr210509415e9.35.1798216868837; 
 Fri, 25 Dec 2026 08:41:08 -0800 (PST)
Received: from fedora ([2a02:587:201e:ce00:efa8:cae3:b27d:ee5])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdccbcc642sm256423005e9.0.2026.12.25.08.41.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 08:41:08 -0800 (PST)
From: George Karagounis <taterraster@gmail.com>
X-Google-Original-From: George Karagounis <mail@taterr.org>
To: dri-devel@lists.freedesktop.org, inki.dae@samsung.com,
 lyude.paul@maintainer.cc
Cc: nouveau@lists.freedesktop.org, linux-samsung-soc@vger.kernel.org,
 airlied@gmail.com, simona@ffwll.ch, mail@taterr.org
Subject: [PATCH 0/2] drm: Replace deprecated create_singlethread_workqueue
Date: Fri, 25 Dec 2026 18:40:01 +0200
Message-ID: <20261225164003.53845-1-mail@taterr.org>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:19:51 +0000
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

Hi maintainers,

This series replaces the deprecated create_singlethread_workqueue()
with alloc_ordered_workqueue() in the exynos and nouveau DRM drivers.

Both workqueues handle event driven work (userspace ioctls and display
hotplug IRQs) and are not part of the memory reclaim path, so flags=0
is used.

Best regards,
George

George Karagounis (2):
  drm/exynos: Replace create_singlethread_workqueue with
    alloc_ordered_workqueue
  drm/nouveau: Replace create_singlethread_workqueue with
    alloc_ordered_workqueue

 drivers/gpu/drm/exynos/exynos_drm_g2d.c         | 2 +-
 drivers/gpu/drm/nouveau/nvkm/engine/disp/base.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

-- 
2.56.1

