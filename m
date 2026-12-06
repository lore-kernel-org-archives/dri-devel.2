Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D6D5606A689
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 08:51:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dysw0PVe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ADD9F10E8C5;
	Sun,  6 Dec 2026 08:50:57 +0000 (UTC)
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com
 [74.125.82.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0562F10E73D
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 08:50:50 +0000 (UTC)
Received: by mail-dy1-f176.google.com with SMTP id
 5a478bee46e88-38190551625so2873432eec.1
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 00:50:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796547050; x=1797151850; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=XFXuDjVrvAuDixt7HiiV0aGNZ9wSdjWPdKuK5fmJHxg=;
 b=dysw0PVeZQp1Vv8KfLaZAXjiZN/7HMuyNWAIpdz73cOYqFQXOYc+yS4OiEYGrb4e3j
 Fn1D/4Iju1SGrAnGn54ZtKcSOgKue6udZSfn9uf0pNxu8L64oJOyohv/W9dAmY0LL8+G
 4EE9Wf12RPUnpuQbSyV16Spqq/8kjfbJ/w2VdliDvAU+rU83y/AOS1w6RswdMbwjQNiB
 5XRETZVyheBbrYGI9hcJ7yzrHL47+Fm6iYW9TWsxqLZMoiu3S06sDIk5VzVJ8bLoYZVM
 mXgLEmn7wS920osEmI+GVEOl36ZxYjjtGsDhrrCclhcDtHtMr9J0h/2yw/WQXKH+avkI
 4Bqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796547050; x=1797151850;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XFXuDjVrvAuDixt7HiiV0aGNZ9wSdjWPdKuK5fmJHxg=;
 b=FrMGfqPIgZTGTP1Nv/UiQitBE/RKP7MTidae8XJfKX6PZSw1y2ASITrGVa7gdE4KFr
 xESO41knV+OEZ8iKZDHyUwVzNNn5/JBQmDVnMJkAdZ+F0RDWOcLRqSNmjmxioIq2eyLy
 nUqcTLYMafNLhGXCYsPSf7xan4s3mMAB/U3ho0Y7BUp9cubMqzpbin67nBiEF9qpSCpW
 FbUHsDQ136sQi+5ef9PfQ2yBTNz3tLhi/ACjkBR4sLkY+gHWoj6Ykq5G7m4CvY4ciJ7t
 BhtpbqO/XPu8PA7uVgJWHEmj2jPClXHjEo1ZFKtIii57ofXc3YQMymWR06QaQ72JUGOh
 7VmQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGH9EEDmxvrfsS5MaOZm8rbtNK84rQcvd4Yn3h1xvp/yy71Ka4q1g3thgRhnrLI4AfGl8s4DueD6cc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEmtxFYDN4fNCQXvF5HTsg4x9bTySPpNjhKzVbpDryjKSX087KC
 yejI6FkMi8nl+lACyelbuavxhzbD2Ku92LcYAs91aW4sPiIJ9M3Kyw7d
X-Gm-Gg: AZFdTZdpu83pjA0nJDeOppIXlPLZhUtoiFxIjxLOvUG4oKEXA2qMB1SC8g/uPA+A06X
 2jiUJp23xTRP7q0jmDKiP0Fk/3Qfg2d8ReNfM2JilyBo2u+zygiB8l2UgcmQ3AHCvDi7cZTu2Cn
 QndPj6reiA31SUepSeKeDTEcQr/hHkusthE+lU1KGP8V+jVU5KXuI1onK1jis3Pis6ckCLWwcP1
 BKAUOFXmw0ex3iQHRuyOzOl50cgiOvzROTJZnj3fH0/FCVQqpk+AQCHDRwyI9W52QDbvmBbp5dR
 Mpz1Exugx9bC49ZdSxTXmnoM92slC9LooRM/bJ49AmlUlD1SRzzMq38zlUfxygYKSLseEDPidyW
 z7Wy9FA5n0FTGIn8LkF+lgpnDqcfko2XZ0SgAmiwfwpeJxJ1Dz4QpQe/o9zbcqA6JPbfBbtIwU3
 Qe5o5w+YBr++lQvjL4qkKuyuieFhmkooGiCxoLhD70zjtm03yZjHdcyTDXzoUwxNSLG+WJpAzbz
 qYPO0kYNtTyeZcBGnZWXkYZi0kR5y67A//ahJxuf5+BfcVo0gO5djtLLidycTs7TvrTxkToIwwC
 Laj0NBJx3zNuP4YajCmvPFdZY3FF9H3trctLFQ==
X-Received: by 2002:a05:7300:4351:b0:383:71a:2b14 with SMTP id
 5a478bee46e88-3875216184emr9340775eec.10.1796547050110; 
 Sun, 06 Dec 2026 00:50:50 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38752211137sm29570328eec.23.2026.12.06.00.50.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 00:50:49 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, nouveau@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, kunit-dev@googlegroups.com,
 linux-kernel@vger.kernel.org, Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH 0/2] drm/nouveau: add initial KUnit test suite
Date: Sun,  6 Dec 2026 05:50:41 -0300
Message-ID: <20261206085043.76059-1-muniquefeitoz4@gmail.com>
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

Add CONFIG_DRM_NOUVEAU_KUNIT_TEST and an initial KUnit test suite for
Nouveau covering dispnv50 head mode/view calculations and nvkm
gt215_pll_calc() (9 tests passing via kunit.py).

Munique Feitoza (2):
  drm/nouveau: add KUnit tests for dispnv50 head helpers
  drm/nouveau: add KUnit tests for gt215_pll_calc()

 drivers/gpu/drm/nouveau/Kbuild                |   1 +
 drivers/gpu/drm/nouveau/Kconfig               |  10 +
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   7 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |  10 +
 .../drm/nouveau/nvkm/subdev/clk/pllgt215.c    |   2 +
 drivers/gpu/drm/nouveau/tests/Makefile        |  12 +
 .../gpu/drm/nouveau/tests/nv50_head_test.c    | 260 ++++++++++++++++++
 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c |  99 +++++++
 8 files changed, 399 insertions(+), 2 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/tests/Makefile
 create mode 100644 drivers/gpu/drm/nouveau/tests/nv50_head_test.c
 create mode 100644 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c

-- 
2.56.1

