Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E80F606A33D
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 05:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0OX89Iel
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AAE4C10E35D;
	Sat, 19 Dec 2026 05:32:47 +0000 (UTC)
Received: from mail-oa2-f9.google.com (mail-oa2-f9.google.com [74.125.231.73])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 28CBE10E127
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 05:32:42 +0000 (UTC)
Received: by mail-oa2-f9.google.com with SMTP id
 586e51a60fabf-50ff7cb181eso194312fac.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 21:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797658361; x=1798263161; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=3tXAchMTrNNlkqJabR400RdtM8dZ+MXfDypLyaxc9Js=;
 b=0OX89IeltolNnEtgFoA7B84CDLHVqK2SIlm3tUh7O3sLgXRee0KDW/S6bGnQf0FzzQ
 I/GbLDaXgxNAyjH/FO6To0+9nLnWyQrSQcNd+RG0B0RKsd4s2jdYj1vWFDK4FjUJfGZu
 WEf45ozNpOQaVlKdLI4W7wbOGdAwR+mR2tsIOp2pCLzUzaQ5620dK6f6DNIa95u9F9oP
 2O8ErET9swDkBjkAVZeZPI7mWQ5S/OUXWPsHbDsJFqUuvq62Z0wle6CeMwnfAnH0nXCJ
 PFJdZIEXpg4dvqQ4nEPbMELH2JLHA/gLhumoLgnpsz+NvV9W+bHAqwH9gl2hv4HAShoi
 pd7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797658361; x=1798263161;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=3tXAchMTrNNlkqJabR400RdtM8dZ+MXfDypLyaxc9Js=;
 b=vv4leyZVb3wH48lZSF4yb26axkrhT5kZ/aZZhq6lgMmGN5eZ4X3QeyqWY2ZzeCVtNI
 6h88cFXEMMcb3+UosGOZeDPhJBtJj9Yvc+LFeoC0WIfbc5sCAhI4px/BKn0VVx2nLkmx
 +9qqTryWE4IyrUy25JTTgUUYuHJ6d7BB28uvzSZGGDIqaWPYo7Ci8pk6QM8XWdR+mEU7
 j9113DrxcdU4j4GeKOa9UIzikqXBht4bA8qkxkHhKYA5mVncmp21Y03Rcy/eQn/72yjg
 RY/XHFaN/Jxzg/4h2Z3WHG+IXZwDcFyxd6Sh40cXFmEoSt89xz8ErUXAgvB9czK+q7/c
 CWAw==
X-Forwarded-Encrypted: i=1;
 AL+hErH09mfX6e2+6YhS+GwtoNZG2/VX6tveDzu6oRwoUHD/in9PaCzDdWfuGLxbwFDf/3iw3aJcW1li2B4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHPmSmAsegjMZlyYGYcpA+OUK3LED4VMLPqRNB7/zLhqyTZnBmg
 6NlEyQah6wEpids7x7YcO6AjVY6GRbgzN4sC8IXSTrtWyuuDpBnXJdgc
X-Gm-Gg: AZFdTZcXr8ttquqn+oPY56BSWYZgVk4Kjp1ZIhQtoBQsbkcFv9ZDg+yXSK9lwQNfC0g
 clgEu4XEASViocbVkNauOiN5WVW7qEcqstaWYQQ7h1n591uANdcZAbzTNfQiztUS0Yp/Vp5hfYy
 O3lPZKDoVSbLx3t5GqhZRfGqsWiDmNLu4XF/PFvCZZ9ajsEe2vZe6ENScWFfW3qDKLty/SOWnU5
 PsF2cOTOJdOeXtIVZICEda5iq8axmcTHdnJUpA5g3krBwqQJII8E664bOylkVzdj01KJsdEo8KN
 M6Zz9KMTEiHC/ecx5J+Rj9G8tleofd4eQUutaNqxIHYX5HSrNHDzsUjrnivIpa4wUfx+YWgcm+e
 S6/YtcQZvzVlCmaHpTOn52ZL2XsSjMGGTiSoQB6dwXPX4ZjcMrd1LK3GUANo9MLsUaib82av1P4
 Oi4t1MntqFnC3AgGmq0BMofrs0wiBgyWz49AF/fYl6NG4NrzcirVdsv6wVQOt3kE7vPlS+T2MtH
 BaOZp7UzV4PvKCBDdyDJd31OrrsEkKlLYi8A4tnRYp6k9ruv+fGXAqw/FzsGIRd2MI2OnSc8ZK1
 PzXgXSEQvfHRsAXVNMkbqQmHyHZXt+QO+yiQzmkIozcC2Q==
X-Received: by 2002:a05:6808:c1d4:b0:574:34da:2992 with SMTP id
 5614622812f47-5856b52d136mr380112b6e.27.1797658361358; 
 Fri, 18 Dec 2026 21:32:41 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::3b6e])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-5120b71c487sm873293fac.15.2026.12.18.21.32.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 21:32:40 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Subject: [PATCH v2 0/4] drm/imagination: Fix deadlocks in the GPU reset
Date: Fri, 18 Dec 2026 23:32:36 -0600
Message-Id: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-0-eb74ddfaa7a7@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/43NQQ6CMBBA0as0s2ZMZwISWXkPwwLLAI1gyRQal
 XB3Iydw+xfvbxBFvUSozAYqyUcfnlAZzgy4oXn2gr6FygBbPhNxgXrXVTCu8sE5Kc4qqBJlwTG
 4Bwq3ZVc2ec5EkBmYVTr/OvxbnRkYfFyCvo9dol/9V06EhJZtyXnhCrKXaz81fjy5MEG97/sXg
 4+kBsoAAAA=
X-Change-ID: 20261125-rbrue-suez-pvr-pre-reset-lock-e2d7f7a44211
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sarah Walker <sarah.walker@imgtec.com>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Donald Robson <donald.robson@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Ryan Brue <ryanbrue.dev@gmail.com>, 
 stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797658358; l=2455;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=gNvyWp6uO4bJtAB7YMm6NXDYNwKDIHaBuWMqLgpKsuE=;
 b=1p6+9VHaqgO8uWmtt+uXs2xfuM3GkEHBKKqrTp0g1iulsZH6Kp6b8jZXlvGHOWqKrT/fW2AXH
 IPk9dHnhEkkBFqJPHMkfRp8mGzph/bxNi7PgV3PkJwqOWXIwUfEvZBv
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A GPU hard reset can deadlock with the IRQ thread, with a job submission
and with the job timeout handler. Patch 1 is preparation: releasing a job
or a free list takes reset_sem, so it must not happen in the IRQ thread or
with reset_sem held. Patches 2 to 4 then fix one case each.

Tested on an Amazon Fire HD 10 (2017, MT8173, GX6250) with 7.4-rc7 and
debug hooks that force the overlaps. A hard reset during a FW restart
request deadlocks without the series, and completed 5 of 5 times with it.
Job timeouts that overlap a hard reset also completed, and compute results
were right after each reset.

Lewis Lakerink's "drm/imagination: quiesce queues before device teardown"
touches the same functions. I can rebase onto it if it lands first.

Losing the GPU for good can still deadlock, in drm_dev_unplug(). I have a
separate fix for that.

This series was developed with the help of an LLM.

Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
Changes in v2:
- Keep queues alive across the reset by taking reset_sem in
  pvr_queue_destroy() instead of context references (Sashiko).
- New patches 1, 2 and 4.
- Link to v1: https://lore.kernel.org/r/20261125-rbrue-suez-pvr-pre-reset-lock-v1-1-0207245c5109@gmail.com

---
Ryan Brue (4):
      drm/imagination: Release jobs and free lists from a work item
      drm/imagination: Serialise the job timeout handler with hard resets
      drm/imagination: Don't hold queues.lock across drm_sched_stop() on reset
      drm/imagination: Do the FW-requested soft reset outside the IRQ thread

 drivers/gpu/drm/imagination/pvr_ccb.c       |  3 +-
 drivers/gpu/drm/imagination/pvr_device.c    | 12 +++++
 drivers/gpu/drm/imagination/pvr_device.h    | 12 +++++
 drivers/gpu/drm/imagination/pvr_drv.c       |  3 ++
 drivers/gpu/drm/imagination/pvr_free_list.c | 26 +++++++++-
 drivers/gpu/drm/imagination/pvr_free_list.h |  4 ++
 drivers/gpu/drm/imagination/pvr_job.c       | 16 ++++++-
 drivers/gpu/drm/imagination/pvr_job.h       |  7 +++
 drivers/gpu/drm/imagination/pvr_power.c     | 11 +----
 drivers/gpu/drm/imagination/pvr_queue.c     | 73 ++++++++++++++++++++++++-----
 drivers/gpu/drm/imagination/pvr_queue.h     |  3 ++
 11 files changed, 143 insertions(+), 27 deletions(-)
---
base-commit: 91c6675cf1b62b61fcdf3f9c245857e1dbb7a135
change-id: 20261125-rbrue-suez-pvr-pre-reset-lock-e2d7f7a44211

Best regards,
-- 
Ryan Brue <ryanbrue.dev@gmail.com>

