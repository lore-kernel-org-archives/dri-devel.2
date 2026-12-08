Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98E1F606A339
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:45:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UFlQievc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B95F210FC03;
	Tue,  8 Dec 2026 15:44:06 +0000 (UTC)
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com
 [209.85.214.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D0F3910E970
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 05:10:37 +0000 (UTC)
Received: by mail-pl1-f176.google.com with SMTP id
 d9443c01a7336-2f04fab527eso36903445ad.0
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 21:10:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796706637; x=1797311437; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=vvj/EbIE0d6MxVn/qf9UTUOytUG77+/qELlFnhJbZGY=;
 b=UFlQievceH7LfFLHK6nyxxOyyi4m0dJHKLaFBALr1+cRECS76srcJkj6vymn5tQOEa
 M8FxMin8RR5NEkNYFTSI/lhgvGF9WDEPh/RuUQzXY1X/vsUDZZ1n0hY0rzVu9N9FPmcf
 lZdHXhXGP5EqeTkeHD9xIqfL1lwiTMewOaM4vnhXiSj3bwHxtYnTDjvxsVA0Ipxn8mXG
 rf2xqb5Yg6F8N5SPj2mBGvjK9DzNq/nKPbUY2C7dEq0lTuK42GXe4bleVbPU0RLRtdIa
 0PIWr/MS9+72xMvfXNK+OvNyHPw0OGmMV02iCo6ivU3q8co1NDKhVzwQrvfHoM1ueA9d
 Kxdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796706637; x=1797311437;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vvj/EbIE0d6MxVn/qf9UTUOytUG77+/qELlFnhJbZGY=;
 b=Dh5W5sDHEsedO7mAzS9wqsV/7CjE4hD5U3dTlIutFdPZXW20Zv3K2DlTk55jWs+ocy
 csiXqrNQmHjiVmIETDkJIcY3KyXkSRv8Xg5iQovSe5qssHSwrR8vuY3oWKrV/MBJ1EzQ
 2QwN558fy3cci1/sDAup3Uj5Dd14zcRtKviIikqpWfEfxYP6XEr6Ar8sWhNb2jMTSk7K
 8oieI0Sq03v25CciDVSVKnS8OqgrXb15uL/5ZGIuE7UzZyA3oh12QavqOvvPvs3GcN6I
 Z3M6xxmP8SN5yCCkAdLEqXobnwQyUO1kRgPLw6d3+179wXoZKRwWEb9ccj+N+ltefuo4
 DYXA==
X-Forwarded-Encrypted: i=1;
 AL+hErGU6l5LglX6Y+JqZgiB20Y7yNdbuMNb+R/Irt8H0c+KfM75Uz6+wfIhHoFPT1b7hlYk4MVqFad4yOw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHe1oMbIvsLKmWrx8bB6ao6+s5Al3ZspW6h/oXC2f0IVrl+OzVM
 k21Ot3OdMdb8ME/QlMKlf/kpayZrrLITT8FPwd/lIpS6D20NW6OcoGg=
X-Gm-Gg: AZFdTZdobPugOMCbQwH1RvdnHMrW1j9fV02n9bMG6Jgk0E/D7V7hnRpElPjlR3R4zUH
 loAPqM+FENwkIOjtsRmAc8gqDUYV6QQiH3FM+Fxnjnjhj9YK844afq/Ab5C+SKi/2OMdkelSVal
 2VNoFfTYy1t1e0uQ9/Fu8ZYwT0ZHKbEf+zMaNqpIH72YCWlw47peETG7RB8tZUQFIKCs61wrH/7
 x8MAP6Kgi5MxFv4/pyu7emUAf8VbXuF0BvggxdwtZMUoR5xm9f6d4Npy6x3pHrVUvmfOM7dOaAR
 7hca7ycs2veVBN7Pt39yaC4fxN5Ryu/o7z/9OUa0KiAach7kPcT27QrDVRnFCa+rHgpTKYXsqF/
 ppNcz9J8NtWtKh9rJfPb1Cj52V1ykLtGg0QwPKqr/vylua0Dg+adUspNyXTRvp0435UQ0jNHIk4
 mVS4iOyBIvgdwbLtkL0gLpjN+HEKdWr6eEnM3x5ltvVx8DdQWyyZfgWouTSU7Cr14LLybloY9Av
 KVT2FeRJA5utS5f3zvP+aKQED7Sh5c9QysZoOuH1zhpo66LRNA3sdlWQY2xfCQ50T7YxajJ7sGV
 h2TgTvpW1reM051RCyNJKAZ+iG1JWVtK0hjfHUmQaXUHAz6wbDRwFntAiID79P69q/yK
X-Received: by 2002:a17:902:e882:b0:2ed:238b:7db8 with SMTP id
 d9443c01a7336-2f1ba244749mr137832535ad.61.1796706637172; 
 Mon, 07 Dec 2026 21:10:37 -0800 (PST)
Received: from localhost.localdomain
 ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b78f9e55sm60152075ad.12.2026.12.07.21.10.33
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 21:10:36 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Alessio Belle <alessio.belle@imgtec.com>,
 Luigi Santivetti <luigi.santivetti@imgtec.com>
Cc: imagination@lists.freedesktop.org,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 Xuanzhe Yu <xuanzheyu6@gmail.com>, Yige Jiang <yigejiang86@gmail.com>
Subject: [PATCH 0/2] drm/imagination: Fix leaks on two error paths
Date: Tue,  8 Dec 2026 13:10:27 +0800
Message-ID: <20261208051029.17964-1-yigejiang86@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These two patches fix error paths in the PowerVR driver that leave
objects behind:

- pvr_free_list_create() does not destroy the free list FW object when
  growing the free list to its initial size fails, which leaks it and
  leaves it on the FW object list with a dangling init_priv. This is
  the free list counterpart of commit 804817b9b4fb ("drm/imagination:
  Destroy the common FW object when HWRT data setup fails").

- pvr_jobs_link_geom_frag() does not undo the geometry/fragment pairing
  when adding a scheduler dependency fails, which leaks the paired
  geometry jobs and triggers the WARN_ON() in pvr_job_release().

How these were found and made: both issues were found by an LLM-assisted
static analysis tool under development. The patches and changelogs were
drafted with an AI coding assistant; I have reviewed them and can answer
for them.

Testing: compile-tested only, on arm64 against v7.4-rc6, with W=1 on the
touched files and no new warnings. Neither issue was reproduced, as I
have no PowerVR hardware, so testing on PowerVR hardware would be very
welcome.

Yige Jiang (2):
  drm/imagination: Destroy free list FW object on creation failure
  drm/imagination: Unpair jobs when geometry/fragment linking fails

 drivers/gpu/drm/imagination/pvr_free_list.c |  1 +
 drivers/gpu/drm/imagination/pvr_job.c       | 23 ++++++++++++++++++---
 2 files changed, 21 insertions(+), 3 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.50.1 (Apple Git-155)

