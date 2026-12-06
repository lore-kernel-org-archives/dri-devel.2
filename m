Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7632606A322
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 20:53:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gN37v5HQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 28C9910EEFA;
	Sun,  6 Dec 2026 20:53:35 +0000 (UTC)
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com
 [74.125.82.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DB79A10EAD2
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 20:53:28 +0000 (UTC)
Received: by mail-dy1-f172.google.com with SMTP id
 5a478bee46e88-386bd881d39so4826406eec.1
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 12:53:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796590408; x=1797195208; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=utOPq/oDXAxPnThXNVSZWUP1Fd0b/arecz3lw2d7TH0=;
 b=gN37v5HQNsdOlG1hFwTf49NbLfCzs1TIBjR5avXKkGg6SPfjWhSwEUuqaC3fWxPEd1
 MArR4jbEU6OXjztiFEDGWbOuXXxN3BgPlrg7ShQi9ekr54GmKJSb2P8RGq3eFmXvT44J
 wmUtwiLeaC/FnbQaKV4SvTKVRWfd9kRUMCU2JJPo4sQaHuxQSe1O9kheZ2KfMOrokSoI
 MSb76PH8TBP0xakcOKwlm176+LokNub3pXnPzBWUL2vtx45XPaVgbBLFnqUkJPnG+1NN
 pwTig9IX2Ra+cV4JfOFy6x5s3Qerzx5mvqnK8t1SbULAO5H2n9ZhlOgy698aXEBJFiNs
 sLYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796590408; x=1797195208;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=utOPq/oDXAxPnThXNVSZWUP1Fd0b/arecz3lw2d7TH0=;
 b=w9MZrz23T/vIvakDUscbpFDhrCGx2BHwlr184BKEs0po0y+G1QOZb/damqZbo6zeqS
 GywYi+xGk0pJjLIvaq/JYOelwx6pBoKKLutPbZP7P3nC0AIbffsRH3wIEYdLs6kkjTWl
 7g8vL5Jk0TemwW3Kv0mJNNbByovwFLXzokU3JXus6MQ77J6RXSevlMQg9w1M7axXDBQk
 yVY0Z4Zmx/7TAmoRoKUGCkaQiMn4wi/mfwHQliZ2uw7MFm2YcStGNPV5JaDsRJtkqy0d
 V5SQgziz5Bfh6A2LAHOA0apJq/Q3tif9ZpQTB4RYuvwuXh8uZaCUKXCSoMCAzaVdYFdD
 cjNw==
X-Forwarded-Encrypted: i=1;
 AL+hErG4gf8uOSBhvV9gXiSzjvFK4+4pjo2ttG4Eq7mdF5Gs+gNpMYwUO6yZeO6+itCh5seXUrkbdy3k4A0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF5g4OW3Ir4/xuXfS4nvC8G6Q5BJUPC67gxqNETkSBkhnsLAlMA
 IiAsMCoC8CZLSKVaTTY+Ec9xlaUsdzA4V0RrlSoyGhOj8uAsEBRmJ9GO
X-Gm-Gg: AZFdTZdlfU1AMWOuNAiXz8idQKeAHoqBA2hwNiGW8yrYKSuFLZnRERyJqqHNeVFaSy5
 TRHxPWSE8lvLQ8K9Tgk7weJ1BMx/5sU1FF3lJEfM0o6PM+CiURZAR7BfrEf9b38YHCgj6Mde7JH
 I37U0ZQZ2iVJLvMsEsb5lInVNs34c6UtQyJnGJG4DmE6Qyhd2ylO5shChsjHWp6hWzyuv8KfMBq
 Zu0Es3duaUXind1yeS0i3gRDhGoPE6zXbgOM4V3aEzXRZtAZ8XImmn52xx9dZzEXyHxeUl2yvVE
 ZeUID7MjViJ+rZk8ZyP39RtNbrSQIhJNMCiq0K9vrOkIVHSSk7A4+BErewCrXQLfruWtSn9pBQG
 FisjKgZPop7plkbxsA5HpFoRUjwewOm3ufG1j0I4HJwwO3voHLy5EE308DTbpeJni95nzVUos1q
 3X3zUUUsegIV4wWaESDwnd16QQ+iB/g6XAyxOTbYUxiIk7KQAoLKzRj9EKTDSOfWp+BPRGWQqB8
 HHLzCjKwGyDufVJJnfCYihAdxOyoodILBQmhJmduMUjVzcVGHDnPZt0HHvmtKHzaHizMJL/yTqd
 TqZjpzedKUm3uiJihil0AUMzvLYlP6s5bmolSA==
X-Received: by 2002:a05:693c:88c9:20b0:386:a0c0:5e59 with SMTP id
 5a478bee46e88-38752127c2dmr9534787eec.20.1796590408005; 
 Sun, 06 Dec 2026 12:53:28 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875221a4a3sm33911809eec.24.2026.12.06.12.53.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 12:53:27 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, nouveau@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH v7 0/2] drm/nouveau/dispnv50: read back inherited firmware
 head mode timings
Date: Sun,  6 Dec 2026 17:53:20 -0300
Message-ID: <20261206205322.6106-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206201457.19052-1-muniquefeitoz4@gmail.com>
References: <20261206201457.19052-1-muniquefeitoz4@gmail.com>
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

Changes in v7:
- Decode PIXEL_DEPTH encodings above 30 bpp in gv100_head_state() and gb202_head_state().
- Avoid double writes to state->or.depth_valid across gf119/gv100/gb202_head_state().
- Update commit message and comment in nv50_display_read_hw_or_state() regarding error handling and pre-GF119 sync polarity.

Munique Feitoza (2):
  drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing
    readback
  drm/nouveau/dispnv50: read back hardware mode timings on probe

 drivers/gpu/drm/nouveau/dispnv50/corec37d.c   |  16 +-
 drivers/gpu/drm/nouveau/dispnv50/corec57d.c   |  17 +-
 drivers/gpu/drm/nouveau/dispnv50/disp.c       | 146 +++++++++++++++++-
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |   2 +
 drivers/gpu/drm/nouveau/include/nvif/head.h   |  18 +++
 drivers/gpu/drm/nouveau/include/nvif/if0013.h |  22 +++
 drivers/gpu/drm/nouveau/nvif/head.c           |  29 ++++
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  |  67 ++++++--
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  |  60 +++++--
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  |  56 +++++--
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   |  33 +++-
 .../gpu/drm/nouveau/nvkm/engine/disp/nv50.c   |  17 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  |  30 ++++
 14 files changed, 468 insertions(+), 47 deletions(-)

-- 
2.56.1

