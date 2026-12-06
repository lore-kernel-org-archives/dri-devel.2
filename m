Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D03B606A324
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 16:02:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LLYXbS/G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E8DA710E9AD;
	Sun,  6 Dec 2026 16:02:31 +0000 (UTC)
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com
 [74.125.82.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 92E6410EE23
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 16:02:25 +0000 (UTC)
Received: by mail-dy1-f173.google.com with SMTP id
 5a478bee46e88-3874cf7625cso3158032eec.0
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 08:02:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796572945; x=1797177745; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eKMPF4x5BMWeplWCrL0dyIRaZhq6ejhv6G+liaZte5s=;
 b=LLYXbS/GUKr2TWGoyZJ90KOXA3ev93mxQYt2SsgUGflawygq68sI3QEbSYfVE77h7B
 cXBT+LmT22aimXcyvAooyu9WsYKWxmYdEmo35SS/5pBmCTxoCN7kpwJLXK6tJkzRWD2n
 9k7sDZE18wOMJ+ksh9PqQXTtTdpr0Ij66y3oz92LGDRHNRIvhLoG8ywmVnNmrmqTOHLV
 oLq9E7U069/SPTNN9FUr7NPEv6rbMNcWDg56M24j/5dE6Z4QNCQpdck09lRhtUBk87hF
 ko+nHT6btc6NjS7kh2ewCGBMEfw5oisIjiLukozJgokMRd4a1feMEiNoesRfWmCD6ZxX
 pg1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796572945; x=1797177745;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=eKMPF4x5BMWeplWCrL0dyIRaZhq6ejhv6G+liaZte5s=;
 b=X8pQm7xsBS2yq3I9Ar67kQd3MKuffMIFHsePSePEQoatpQmDm03Z5fsMuDlKwXw+Gc
 0Eglt4ODuVxtJS37ABu9s7r/RmJ2e17RmY3Ajf3vVxQB1Zp7jcRIirX9WAUhw70elZrG
 wmy56jyJmuiFjUmxr71/ank9yXEqyOhYSzP1Viqol7PNGPh7aqaYrL1ytjhIZPewqxT1
 uQYDI89Kjcdjy842EDEBYcN/o+FMtS0sMWDA4C/6zEC1X3EWIgXf08sQMset8XzqNmBO
 QWxcZ37cuxlcypB2kx6yjL1ViBB4M8QSVEfks9xA5Kgbl9N1wQ2Nj5qBisuD46vZbvrE
 G/1w==
X-Forwarded-Encrypted: i=1;
 AL+hErFCivZf1fuzV0B7ZomjN7uZbktYl1/zR6+T4A59yiMWaYWiJIX9GU7/gdpfdmW14pWNmaD9LmudaR4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFMqtloR1gZOqjdyUmtVvnMx5I3LoJUZ7aihxzVgADw8uzE88P8
 nVg9RcWIzHrXk+4VVtHsytb1Xf344QOYobVV+JhwXDtsH2kxcF5aQzlV
X-Gm-Gg: AZFdTZd3KjfPNA7dD48UiHozpOrpuHBGuW5EGuoukv+ZNoGr/h0u9mFYPN3FJC+VCM5
 7g3OWAsnABmAMZlYlNnFU7DO3CLZ4/pRR30fy7Slll2wg7HqWdM5Z71tn85psz9lXirHtGXTaDE
 vuGh13Y27/jNKHg8IleEwLKFU+mmryDNcj061FKV8uH6O1ZpG55TJM3iuFIKZf+FxXCGB1/lu48
 X4bENdDOgQLMU91B20Undq1KAS4poHOe8MkdMIVdFbGKA1BQ0OeoLyNGWpcVCuPwQrEQL/95JAg
 svWHeQXN9uI56RZAR+ra0HMYuDv4qWQHcBb8fgYSnGYdMH/TEibabFqEGzXxq/e7st4W4hYLl9/
 BjqoFaAIS4X4jWZlceN6y4nUWDxKqfM9+k/+PXNjX+0R1K/gJu3YKbzScyuBlPwFS9f7H501gCK
 JWJnnTkN7SSVS2Z6FD9ci//kuLwBi39X4AK8GdcIQBorHoufISWw/CNZV5C6xX6YDf9e0LleDwH
 m3Q9VgVPxBpWmjh5rcakG5U96wwchv4LUg1f7WBR7h57/Wb3nTSikdQ26JlcLqpJei3dfxHivPT
 6j2ZkH/tMeXovxGz4RrXiSD0FDXxdnQ30ZOtprgLpg5bsmJ26qKFHGu6ois=
X-Received: by 2002:a05:7300:d406:b0:386:b006:c8 with SMTP id
 5a478bee46e88-387521ca799mr8270983eec.35.1796572944458; 
 Sun, 06 Dec 2026 08:02:24 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875218bd23sm33058366eec.8.2026.12.06.08.02.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 08:02:24 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, nouveau@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, kunit-dev@googlegroups.com,
 linux-kernel@vger.kernel.org, Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH v2 0/2] drm/nouveau: add initial KUnit test suite
Date: Sun,  6 Dec 2026 13:02:15 -0300
Message-ID: <20261206160217.108624-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206085043.76059-1-muniquefeitoz4@gmail.com>
References: <20261206085043.76059-1-muniquefeitoz4@gmail.com>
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

Changes in v2:
- Pass a non-NULL nvkm_subdev to gt215_pll_calc().
- Use KUNIT_ASSERT_* before dividing by M/P.
- Verify fN and reconstructed fractional frequencies on both sides of refclk/2.
- Build each test file as its own module to avoid duplicate MODULE_* metadata.

Munique Feitoza (2):
  drm/nouveau: add KUnit tests for dispnv50 head helpers
  drm/nouveau: add KUnit tests for gt215_pll_calc()

 drivers/gpu/drm/nouveau/Kbuild                |   1 +
 drivers/gpu/drm/nouveau/Kconfig               |  10 +
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   7 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |  10 +
 .../drm/nouveau/nvkm/subdev/clk/pllgt215.c    |   2 +
 drivers/gpu/drm/nouveau/tests/Makefile        |   9 +
 .../gpu/drm/nouveau/tests/nv50_head_test.c    | 260 ++++++++++++++++++
 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c | 124 +++++++++
 8 files changed, 421 insertions(+), 2 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/tests/Makefile
 create mode 100644 drivers/gpu/drm/nouveau/tests/nv50_head_test.c
 create mode 100644 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c

-- 
2.56.1

