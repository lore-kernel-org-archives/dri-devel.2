Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 504C5606A683
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 16:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W2czYyal
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B540310E8C6;
	Mon, 21 Dec 2026 16:38:15 +0000 (UTC)
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com
 [209.85.210.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 349A410E8C6
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 16:38:09 +0000 (UTC)
Received: by mail-pf1-f171.google.com with SMTP id
 d2e1a72fcca58-8f2384e6587so1306095b3a.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 08:38:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797871089; x=1798475889; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=sNueAeAADV4lSmBBY9LLhGdeT5zklD9EGOgRYZnxJ4o=;
 b=W2czYyalE9o+aw7q1iiN3K3NbFdTKz8pZwmUTT7wdVKC+eeUceGffaTXkzHxgLNZ+d
 iPwC+MDil+m+Icig6xO1s2/95BWbLWRTwlXVHn2WtJcNrOlbpFYlRLS5q+jjhFENBDRx
 v+EwG54zZMgJqLPxTCJ4z0CEcjKnTzUbUIknGx1FYtVm1cf8vkqZIvsK2DTHod1Ma0GJ
 LS/SGY3e6IYZffjVx4rXB61gGWLX8lmMAoEHQ+Ev7OfjsNle1/OmVw3Y2uBuojNmWx1w
 dDCDAyzd1YV0EwdP19xISu5zYEjmjBLc3u6uSyqotw+eG+SIHf/LDc6Dt923SKkgaRjN
 8gZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797871089; x=1798475889;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sNueAeAADV4lSmBBY9LLhGdeT5zklD9EGOgRYZnxJ4o=;
 b=i/jz1LI7s/uoMekE2stPHMuvzEJhh2wtgXRda9quJtVZrV/G4p02xHPkPECCnwTih0
 Hx4cFU2GDf0onHe4ydTMBypN8IZRYoaWaRpnMk3PiSBqtENBMD4WrBz5wSCZvLpirzYj
 ZDxKONdqXB054wbN9FqMNUYeYd/MjgY6flti81kgNTQ8LKAbGe9lrFewxeVvbbVv8gap
 Ew/g8Ym8DcDXlm1UaeuYRGZGsV2UYbl3hgYn5Rfyv2o7SD+wHIfl9i0ijxOkBn/EW/+4
 XSASH+LxylsaWqUiuqoOQK7x4GoSdD8EmbQT3Uvk16BXr/h2WCURFz1PMyiUIUm7377p
 Mw8Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGEWsQu5CwWTLFrJGAAg27Xt0lLDVCBtlEcbrjcSrs/S6G8ewzNeZxsguG+9zS4xpTtRP9K9Eigpa8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHBG8WcWZyKO494DMWbu/6VhNBSWp0ozsuut0tpB+p6tUtSA1bO
 jjJBiTyKKSSamluTZdidKN+HmwukZNUjZV/wCFpermJPraMpmUIWfAq8
X-Gm-Gg: AZFdTZfE54RjtFguQWyrxpbEFh2OUNzLd47yDxgP7z1gX/e0EPx8EZ8mNHHBfD5WtVe
 FbZYpDalo7ZkXS33JakexX8R9Qj786yjR2WSSWQcSgLQT5X1oNubyWHGWVuC7LsKWPxM9tK7pMI
 q38FIaU52RdnLsLb2D1oN6eiBzpP6t8ktAoJ3X+3PjDXUMO4zd+mVyCqYY/x7+xaqBcqCL1OAwI
 nlrR/+GtwVaB/oidNQ0Y7BP1Wvt0/kUoRo3L2YsDPMIkKsMfkJ6Nc/jmeOkbeUsdlzQtYYQBLRU
 0X8Tpf5HkzEP8AdJ17DkSnzo943idN5EwNUP/UaLpaZQBLEh31IMlGKEg2jo4p82qiRiBLnNCqj
 Ciq5i8Zk6cD3JQ65lvVCLTNbUiXhdinCrSTuvak95PqvgKGQ5t3B0iOhfuLGttVSeE7oGAcmg3l
 2xClxk4CokdokSFmfFFm/yY9vQmne0KxHuI7BkD1c6IKXMv97f2FFc84bkDE765K5zVl0Lm8CiM
 HWiDFUw9KTiHA3IqvcsFbm5CR2enlFveSiifbPEIW4R7u/Zu6ds4iQ5XwQbi7QjE3MjuBiwYByL
 g/zC/eBdMFlVPp4+EtQM4sV2c9xXr/dRmiR/CcKIaSnGERKmldmiL6Lrub4EilgVeg5jHIYpQAM
 XQZmtynsjnARM1BRTi9aTIU4NL3vTLRHuL0r5DYVcQlVR3Fr16ZvjuFyVlu32oal5lWouK+MAn/
 KUfOFSaDyYw2c=
X-Received: by 2002:a17:90b:4a41:b0:3bb:9565:8ba7 with SMTP id
 98e67ed59e1d1-3bb95658ca2mr2013749a91.30.1797871088491; 
 Mon, 21 Dec 2026 08:38:08 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com
 (2001-b011-2019-f1ff-b52f-fe05-2019-2640.dynamic-ip6.hinet.net.
 [2001:b011:2019:f1ff:b52f:fe05:2019:2640])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm8249663a91.8.2026.12.21.08.38.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 08:38:08 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>,
 Kyungmin Park <kyungmin.park@samsung.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>,
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Maxime Ripard <mripard@kernel.org>,
 Douglas Anderson <dianders@chromium.org>,
 Kaustabh Chakraborty <kauschluss@disroot.org>,
 dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-samsung-soc@vger.kernel.org
Subject: [PATCH 0/2] drm/exynos: Fix runtime PM usage counter underflows
Date: Tue, 22 Dec 2026 00:37:58 +0800
Message-Id: <20261221163800.14863-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Two places where the FIMD and DECON drivers drop a runtime PM reference
they do not hold.

Found with a Coccinelle script that checks runtime PM get/put balance on
error paths.

Yiwei Lin (2):
  drm/exynos: fimd: Fix runtime PM usage counter underflow
  drm/exynos: decon: Fix double disable on unbind

 drivers/gpu/drm/exynos/exynos5433_drm_decon.c | 2 --
 drivers/gpu/drm/exynos/exynos7_drm_decon.c    | 2 --
 drivers/gpu/drm/exynos/exynos_drm_fimd.c      | 4 ++--
 3 files changed, 2 insertions(+), 6 deletions(-)

-- 
2.34.1

