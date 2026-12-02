Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 705F260A2602
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 10:12:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H0Smylp6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D7A3D10E6BD;
	Wed,  2 Dec 2026 10:12:17 +0000 (UTC)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B5ABD10E6BD
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 10:12:11 +0000 (UTC)
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4a2153c8525so103174575e9.3
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 02:12:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796206330; x=1796811130; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=y1WGjR7POHSRJ5DU0B9vWYmXHYtQSTGZlZ1+G4vHlNA=;
 b=H0Smylp6mdiQ2A/RF508moTqmMHP2NLAmw5zDTRB2HIrY38A14EVg+DKXAy4x5AWTi
 Cuyf8JFAiYIn5GSlcbe2UHHKQzUT+BC4GgoKV3FWQeGl8AEm6h7ayJ+lq0rfRVwcUu3Z
 caaIZYH7/2vdkA/Hf1yqyebZCorukfaWPYcXppv/ru9UtHpasX6Rb8s4yOXLOgoEirfn
 Lmhg+ZCtOpdGSbhHCvHobd+tE3SAGAyYGL+KvcD3EB5Dlk77Xs80KHILxI16l18tqoyp
 SCeTiALf3yK+Jmnkx72l6gfzptbo+4BWngktjIy3v9KZIFo7gMQPlLvLylYpZp5JYHFx
 wpqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796206330; x=1796811130;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=y1WGjR7POHSRJ5DU0B9vWYmXHYtQSTGZlZ1+G4vHlNA=;
 b=L73ruWfhf5YlrUBuNZDtuUpqPgO6DVYRsjgxvUT9SQUyeZwjpKGN1/u9/45jjJBnZI
 kQtxLW5LLBfAXl4S3lsQ+dlt7LnalGvUxYtdxUZFXymOjlNNeZoae+Lcb80ic4Mgajwu
 CVKaJ0Bv3hAArf7DbbUqC5/oWOYrW5xBeT5t/I6EKHPOKcL4lWl0S2QzOnso0M+BIB+m
 eGf7K6LSBkUEkB1B0Bh9Q1kesICxMVaakhH36U+gHF/EHTQUOmsNVyyYHZDZc1M9TZt2
 3YLPp+4hWoImXj2+e1Wla2VZpLL+CeLAB4XJ51tbqwNLUSBAtncdnEy1BnJXAmBNOTi4
 SY1Q==
X-Gm-Message-State: APuU4Z9WqfJQA2S4AuAo2TORrYuad8EIyCwthOzo8GoJzZyxHkQBATcG
 Qz7iY+LUXDeLqOoeEy+TZh0bAhct0dAzt292IRH09NqepMRslGExRTAd
X-Gm-Gg: AZFdTZfrK+26U3xrG5vp0ygmbFMDMq7Iko6Jmdkk3MLhjoeLJRSVFFEJ77Q4agxF9qr
 qJqkepzIF2+EinQPD2nq/VfmXugKT7eernc+V5Nd/7NDKdZax7bEa3zVpFkRE/RAGaJ90r/kyyY
 PzsVz2XovKzvrLbI3eSMr58sznXB0n/Lz1fapprZjGs8jB61RRsuXpVDU8hL0TTtrAf9I3z7mLi
 9Vo2liolFgO+dTHpzM6r0rqKOH/H6NIWWehcxgsUivppp44Q/+3CMmuosKIaharvwVV92icQ2zB
 M1YqHdsLc5FBd9Is479QOpUVAQiUXYJTHZS+E/9G1VlTHT+Y79UovO4N7h7g0o0qPigmrhJwHor
 5dUhJVS8WTMuGywQ17q4QI5XQ6Qxs0Xtj2ydRIH+hYcizh2ax15L1z8lggWz3dtOsjXOdkY9M8x
 zpwDqEmaL1stdD9MVOmw9GgqeJvUe5VMb0L/Ym105Ik2uC1j5W/9ZZ8VEXbOUdvuMG/WzcRLv7E
 xYYQZRcbJ1aDqeLRqIMRNhWn8kwwsru726l9daT2q9D2nwkEdY+tNs7hExddTpJQAKvX9aHlcnL
 CGERFYzfk/o67sMO1jYRHPNikrNxsS2Cgbua54rzH+fl2LQAy8SwKWwnpVo=
X-Received: by 2002:a05:600c:4f16:b0:4a2:47:b79c with SMTP id
 5b1f17b1804b1-4bb8882a66emr865841045e9.32.1796206330016; 
 Wed, 02 Dec 2026 02:12:10 -0800 (PST)
Received: from [10.185.59.198] ([95.179.249.152])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb906cdcc1sm704114235e9.2.2026.12.02.02.12.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 02:12:09 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Subject: [PATCH 0/2] drm/vkms: guard the empty-plane path, re-enable the
 cursor CRC tests
Date: Wed, 02 Dec 2026 11:11:55 +0100
Message-Id: <20261202-vkms-cursor-ci-v1-0-ff0140820268@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDQAxA0atI1g0402HQXqV00aYZjVItiUpBv
 HtHXb7F/ysYq7DBrVhBeRGTcchwlwKofQ4No7yzwZc+Onctcek/hjSrjYokWAcfA1WpTiFCjr7
 KSX7H8P44bfOrY5r2C2zbH71FpfhyAAAA
X-Change-ID: 20261130-vkms-cursor-ci-94264c8f9f46
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Helen Koike <helen.fornazier@gmail.com>, 
 Vignesh Raman <vignesh.raman@collabora.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

69c0d83f0eea skipped kms_cursor_crc after a panic in
compose_active_planes(). The three subtests pass now on 6.18.63,
drm-misc-next and a vng run on 7.4.0-rc2, so the skip is stale.

Patch 1 drops the skip and the expected failures. Patch 2 keeps planes
without a framebuffer out of active_planes, so a later change cannot
bring that state back.

---
Oarora Etimis (2):
      drm/ci: re-enable the vkms cursor CRC tests
      drm/vkms: skip planes that have no framebuffer

 drivers/gpu/drm/ci/xfails/vkms-none-fails.txt | 3 ---
 drivers/gpu/drm/ci/xfails/vkms-none-skips.txt | 1 -
 drivers/gpu/drm/vkms/vkms_crtc.c              | 4 ++--
 3 files changed, 2 insertions(+), 6 deletions(-)
---
base-commit: 5ce32a0c94a827ff44ee60898c28060714dcff75
change-id: 20261130-vkms-cursor-ci-94264c8f9f46

Best regards,
--  
Oarora Etimis <oaroraetimis@gmail.com>

