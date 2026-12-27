Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9E61606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 19:07:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rOHyx5Dy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2E090899B3;
	Sun, 27 Dec 2026 19:07:20 +0000 (UTC)
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com
 [209.85.221.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D5C9C899B3
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 19:07:13 +0000 (UTC)
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4f157907a7dso891817f8f.2
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 11:07:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798398432; x=1799003232; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5NSnspU7fR5vadjDMxR+6ErtGNkMBm36pGzT3fG2pOo=;
 b=rOHyx5DywoVxVO19fZGV46QfYCdUQWXI1cyKWMZlvHbzqxIsWmf5+gJJMmew4Mdz+e
 MJjmlEG7sddAKvj4on7eVu7RAWgt+AQqnAgXyEIc3HyzGPL6CpDtAF99khUX1+UXVsU4
 Y0jR+JIC9KNgsDsLw20uVQS388NN2h+lu/YhfqkniHhNt0PnY+TugL0QcZYZnEhGrxwy
 bDJXKZzWiTFbRwhanGA1hWznyWgLufijXmElLJPVoFKRtZ3jZjQZktruawkjkpskKs1k
 cuUKLp+BHjCiSOjxO/LlYaoBYZtXvqPF1bMRsDEzbwz5WafkuZvqwD5yc5RR3P/IjFh3
 eUIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798398432; x=1799003232;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5NSnspU7fR5vadjDMxR+6ErtGNkMBm36pGzT3fG2pOo=;
 b=AiQVHHKrrXsvSyJv059PCOJpezJ9bxDWyqvRX8fFE+rsoPwRjIa1BoGbK95NbQVGGF
 kedzczvtyc5b4oNnu1fxdJ0vzFxPzND3+XDZpHr8aEYlE9JTCDdP0r9cVuDcqZJTzsOE
 srDviqLh29JDRsuGMUKmu+sUMLkM2W4BPbD4LMHd5abQ7LIExssrfcY9Z2QFb+14ytuy
 XiuNSEcf69OOHOeCI82B1T//aVLKkp/ghBOIg8lge3kZOqDZGCwml/to7ceDs1vZsF55
 dVJ/V4cKUCc9r28RxXif1Z+RJkQAxrTRMmGBfKMSsAA8i/L9VJ5wqHH/YGcxZfXqOA8+
 zvgw==
X-Forwarded-Encrypted: i=1;
 AL+hErHuNkvcOG8odOLyJk3qfJOdRlUgtOnkABVwG+twyeJd+YrvOKLEWTujKDdSiLw8YU5a4eL7vWe/qdY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHzddR/8sdQonWc0rYolDUgJKrsYSArJ7OlRvU4x9X8GWx2jYRQ
 yD0I669LiSKnrY/1083zUvMNekR//AUQ+cgBiyV72TKjCKRQRnESpGA0
X-Gm-Gg: AZFdTZdEHw9SwYR4QBLw0n4d9qKWwAVW8Fxi0Z1xcS1hKovN111UmexHaPBe1PLRF18
 umzunOgFli5Ej8cV5R3Ow7TawkuKDyOGsLZ/DEnrOrCUYo3ocKDhizWMfIK2sKMX+u3yEy9n/X/
 MbZ9t/lpYC3O1jYmPZ29+8mtPsPOkah2S3KIpPIW9pF/PWjnOtwZZCsDE+vnIMm/ZT28pg9/D1V
 hwXJNWBOe46GE50DTNhxjQ7Ldg707BvMNrYKGQVK9SSld91rlfVu/LhgZ49cjVAcTDbNPOyxfVY
 KlF91fTNjCZ4YIyD+ppwOkzVP3py9eJQUlVvQPBuTDvu3Keg02aB6AmYzSrKLxor5AWGrq319mF
 uXGQwkla0sod9imwaUZHVLE9ob+TFwn9VOqyCPABOTO/tb068myu0eKUq6p+4pAJtn+ODyzCQGK
 uYxXZ96Eop3SV4MY2MQSww43K3yu/CrAidR3V9RhebYN3qjZmAwju4/A4Hhg115HkS0h/CFoXUp
 e+SDgzVVNAXDdnuZGti0fJiIswpz3IXq3BiOW7UmbKDReUC+HbB6Kx7n6FDuBp2TimEEjL7Z5vs
 fYP7o6boQrlKD5fOHnzc1x/RC+uirZBn0OzJXIYn9kCibLji/yIOtEmInYKnuLosrLRBbBNCzxV
 AdmbImdCkxlrCtEQ64FXWkBZyrMHVSQ/JZQ==
X-Received: by 2002:a05:6000:2407:b0:4f1:4ee7:431c with SMTP id
 ffacd0b85a97d-4f14ee7438dmr16699741f8f.43.1798398431944; 
 Sun, 27 Dec 2026 11:07:11 -0800 (PST)
Received: from sebokgyul (20014C4E32CDF6001DBA4CC705D27875.dsl.pool.telekom.hu.
 [2001:4c4e:32cd:f600:1dba:4cc7:5d2:7875])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef09175d3asm56811080f8f.40.2026.12.27.11.07.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 11:07:11 -0800 (PST)
From: Gyula Sebok <gyula.sbk@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Shashank Sharma <shashank.sharma@amd.com>
Subject: [PATCH 0/2] drm/amdgpu: fix PTEs for GDS/GWS/OA and doorbell BOs
Date: Sun, 27 Dec 2026 20:07:08 +0100
Message-ID: <20261227190710.877490-1-gyula.sbk@gmail.com>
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With a GDS, GWS, OA or doorbell BO mapped, an unprivileged process with
access to the render node can read and write VRAM of other processes,
and in some configurations system memory too. I have a reproducer and
can send it and the details off-list.

I tested this on an RX 6900 XT passed through to a VM. With the patches
GPU accesses through the GDS and the doorbell mapping fault, and radv's
primitives generated query, which uses a GDS BO on this card, still
works. For GWS and OA I only checked that the PTEs are no longer valid.

Gyula Sebok (2):
  drm/amdgpu: don't set the valid bit for GDS/GWS/OA PTEs
  drm/amdgpu: don't set the valid bit for doorbell PTEs

 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

-- 
2.56.1

