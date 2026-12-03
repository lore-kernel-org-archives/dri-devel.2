Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EBBB606A336
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 17:28:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hyZpJfZs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B31FD10E7C5;
	Thu,  3 Dec 2026 17:27:57 +0000 (UTC)
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2306310E7C5
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 17:27:51 +0000 (UTC)
Received: by mail-dl1-f72.google.com with SMTP id
 a92af1059eb24-1b5bbedcdafso10842570c88.1
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 09:27:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796318870; x=1796923670;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+89Bk60zP0XeIDSmSEQYvlx6Yvo/s6Y/vMpJdRZ6n3s=;
 b=hyZpJfZscg9es794grZxMtpnKWmOGIiqCaUk96h9ty7Nw/RPFqdDlnWDd46wsknvV5
 iA1jOhCNjOxxskZ36N2r73GYKE08m2oc2YFt8Xl4NvSFOeXjeV+BygNun36F9kZ4M/wc
 AXRamqw4hpuhy8xULFP0CQ7NxDw23hJtvIH9oqyFRJ+De3IUlzj05pMiN/TBPQ3RmoC6
 UJe3FMrqWVHVerXeJ/+Eg3h/VNdJwSDZfwz1JVTyiQN0kJqlrDDD5G9fkFG0Z46B8jRh
 FM4oINyaDUt7I8vrjr7AvLDjcZYu6X2yrr0YDmrNZ1KBWbQoWUQdCMsXs4w4iRH1nqKr
 XepQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318870; x=1796923670;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+89Bk60zP0XeIDSmSEQYvlx6Yvo/s6Y/vMpJdRZ6n3s=;
 b=ieA4lHns6NZidKn/Jp0D4QeBnm1+Zb4i2IEzNRGXzOyZBV0reSnaKR4p+TFM44JHiO
 T+0k0DhDWkpC/xjp7aOH4NUaFIfqgalpALOy9waKzBDtvnY8lFX7G3zPQxD0dExNeClW
 l7R6jHuO4+DTyFFdhFtCSACHQ+F1ONjiQSP8SrE302zQbOZFVfLla0oppDSRQDf5ttYb
 ZGG5iWyO8rPbSe/DQfTZ7vUau7mPHOsyOmbEQcRslmiMf8UMff6amiefQfV1ca508pPu
 5uDFTcT/vBIzLjRtGW+hHGJDj6zPWiYoIrS8Ev3PYFO7xYTirb2oGrFuFMzpgOj1Lbxv
 ZmCA==
X-Forwarded-Encrypted: i=1;
 AL+hErFOP67NMELQAXYEwN76nhCN4uAVYanxnPsRYdv+WMcM3Z5GdVUYf0pENDusZ+ggplqzfbQd9Hq5x/I=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+reRZhjT80jFwGGUs53Y+lpi/lEjj+qlitl1pGJFskapcAN+X/
 fI8fuwmoQ6tyNvAsPOX7RXLfqHyoxUvPgRsclsDPgHEI33bIXkaIsXF16gkREVmOq3vXw5Dlb+l
 rz6o1TQ3RAA==
X-Received: from dlfz4-n1.prod.google.com
 ([2002:a05:701a:8444:10b0:1b5:d4a9:9c68])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:2207:b0:166:b307:5855
 with SMTP id a92af1059eb24-1b556688160mr63001218c88.0.1796318870034; Thu, 03
 Dec 2026 09:27:50 -0800 (PST)
Date: Thu,  3 Dec 2026 09:27:39 -0800
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203172742.470932-1-irogers@google.com>
Subject: [PATCH v2 0/3] drm/nouveau: Three fixes from Clang warning audit
From: Ian Rogers <irogers@google.com>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: Lyude Paul <lyude.paul@maintainer.cc>, dri-devel@lists.freedesktop.org, 
 nouveau@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>,
 Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-21.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Three fixes in drm/nouveau found while auditing Clang warnings
(-Wswitch-enum and -Wconditional-uninitialized) on an x86_64
allyesconfig build:

1. Map NVIF_CONN_TV to DCB_CONNECTOR_TV_0 in nouveau_connector_create().
2. Clean up nv_connector and return ERR_PTR(-EINVAL) instead of NULL on
   the default branch in nouveau_connector_create().
3. Initialize primary_crc in crcca7d_set_src() for GB20x RG CRC capture.

Changes in v2:
- Split v1 patch 1/2 into two patches (NVIF_CONN_TV mapping and default
  error-path cleanup) and aligned the NVIF_CONN_TV case with the
  surrounding switch formatting (Lyude Paul).
- Carried Reviewed-by from Lyude Paul on patch 3/3 (unchanged from v1
  patch 2/2).

v1: https://lore.kernel.org/r/cover.1795106937.git.irogers@google.com

Ian Rogers (3):
  drm/nouveau: Handle NVIF_CONN_TV in nouveau_connector_create()
  drm/nouveau: Fix error cleanup in nouveau_connector_create() default
    case
  drm/nouveau/kms: Initialize primary_crc for RG CRC capture on GB20x

 drivers/gpu/drm/nouveau/dispnv50/crcca7d.c  | 1 +
 drivers/gpu/drm/nouveau/nouveau_connector.c | 5 ++++-
 2 files changed, 5 insertions(+), 1 deletion(-)

-- 
2.56.1.911.g883d8bcb20-goog

