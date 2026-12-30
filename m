Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0727606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 17:58:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SVTIp9cd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 44DC710E7AB;
	Wed, 30 Dec 2026 17:58:16 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C1AF710E441
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 17:58:09 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bd88ecdb6cso69471285e9.0
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 09:58:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798653488; x=1799258288; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=12ZLCEFP/JDC3f6165vk4xHaeWOsichz7ihTLWOBY/s=;
 b=SVTIp9cdIUWnd9jbt2y+oTkpLetVympQ826g/BQAJ6779GPTgxc/FyRJGtcRozJ3dK
 +iLt0cy2Sw/KqJcbCJP2E9JE6cWaPZoT80RirP5mQ0v8dD624QYnVTbKEJ8jFGF33OnR
 QUTcYxjIVJNM3zaCaAZkX/vuqaYVPLWsfuVMxrwofsJH65uVhRJavSVwhl7yCnni/Tvx
 seBOCkWn95erIz1H+rlG99/Njpwv+5ZaB3q2dt4jjxCMQMP9qx//Txx054YanKHJO4e2
 pSWWzq6yW1G0b/0lZ3rRWOOSnzG8OADCM0PG/lBqliAr0c8olql9fnomlt2G57bmdvbq
 v/pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798653488; x=1799258288;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=12ZLCEFP/JDC3f6165vk4xHaeWOsichz7ihTLWOBY/s=;
 b=2gwje5akOt6rt9aSn+jFTjIFLgyBeBeIpY+MJu8I+a9LTVKmgQ7NyyPz6LwPK/eR6z
 ic7E22y74BztJV5L/98tlz43J/zzaud4tEG30UDViukwfrmayHXPsvGvW0BTHEhMUF8j
 0u2jE7fnoW3HSPYDg5BWePup4LJPnY+SxB+QmZb6I1D/4HTD4sovxC3aKkk35Ok7YTkl
 yNyHuYRcJP0/WJS/V5L9s3DftjjU7t32gjTkeR7TZX2kOvdDUMUxbVHkC0EwpDcslcjM
 IEAGE+5/5hFgxi0zUaimGBliyzC0ka1KJLgMRPLF1cSFmtNnSdvBEUFof5ncJmCnkb7T
 tjfg==
X-Forwarded-Encrypted: i=1;
 AL+hErErfbZXRHIKa7JTewWt6RfFSrIR/AYE4v0v7oFEGkDffhU+TPwFgFb2Qdzf+HsaE5Bw9i6DIh9idKw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGRvPu6hz5nKI/bkwNZyVSBktgyl5mHGNXV49X9sGvypy5LQTgQ
 h3F6f/WWj0wbYZK0Ji1t3mKeseZlc0Vjzs2beXdKjXe5Xr5d8NsItC3z
X-Gm-Gg: AZFdTZcaXgKlZpEtqH4FS6Jrcj2WEmnXndxVHENCEaN0dXOurFMIvAMb70wZrFFWY5W
 vGRZ3peI/Ow6O9qhUfniVp8crdAFH60/vvLo6Xv3oEAJemxoXSTSN6I/XckGdUI2WIDTd4NDGSp
 p4F6RdLoOw8oCpltVE1fMc5HNSEZKwe4IMIGFOEnDH0xyKLlaRo2uJTZfuERcJUDNaVZP28Xh3U
 7eCB/Gdc3YRjdBkko8lBvcODC4HXherN09P+Qif60JfD94rWUbLkyngzuxcK+hLYbwDKSW5rfF/
 fEJ84RrrLLBLxUKUVrrl7e/+bT5QkzfgP0ssFz9DEoTj3u3esxCfPEe9KQ1sE+gK/fkTfe5mX6R
 GbQ6bg6h+KfJuHOyuo+9YZ17YA66gH64dK6tQTQMI1ZlVoKyNRxwXicCgFPGuyxZ0zVXwb5z3ZS
 igoc+Agj4GlZ/nwO1webDH9X84GoaBwgsa0h2kgnD8FSzL1XLP3lw4298UeeaHJqJeIc5N8m9cC
 fi9f4zs0qAAVpss+UOs0tv/Szuy98a9DnZGNoscoWG9SZUHBsY/akqePBB3w0m8HIvl+TipWNDn
 ShWTBh0vLINPbIAJDS43ajL8xmG2zf+bWnOwJRb3Uo7Mxa8fsapc6l9BgxtqFQ+luSNZ5spI6fv
 8pc48uevrvRoBlWxige7e5eS6xBptU5ZpSA==
X-Received: by 2002:a05:600c:3e87:b0:4bd:945e:e134 with SMTP id
 5b1f17b1804b1-4bdcf8cfb56mr402932255e9.25.1798653487980; 
 Wed, 30 Dec 2026 09:58:07 -0800 (PST)
Received: from sebokgyul (20014C4E32CDF6001DBA4CC705D27875.dsl.pool.telekom.hu.
 [2001:4c4e:32cd:f600:1dba:4cc7:5d2:7875])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm500428795e9.0.2026.12.30.09.58.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 09:58:07 -0800 (PST)
From: Gyula Sebok <gyula.sbk@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Felix Kuehling <felix.kuehling@amd.com>, Philip Yang <Philip.Yang@amd.com>,
 Vitaly Prosyak <vitaly.prosyak@amd.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, stable@vger.kernel.org
Subject: [PATCH v3 0/3] drm/amdgpu: fix three userptr races in amdgpu_cs
Date: Wed, 30 Dec 2026 18:57:35 +0100
Message-ID: <20261230175738.261074-1-gyula.sbk@gmail.com>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

v2 could put old pages back into ttm->pages, Sashiko found this. That's
fixed in 2/3. 1/3 is the same as in v2 and 3/3 is new.

I tested this on an RX 6900 XT in a VM with KASAN and lockdep. The oops
and the stale page reads I got without the patches are gone. I tested 3/3
separately on top of v2, the results are in its notes.

v2: https://lore.kernel.org/r/20261230152754.8294-1-gyula.sbk@gmail.com
v1: https://lore.kernel.org/r/20261225032700.373286-1-gyula.sbk@gmail.com

Gyula Sebok (3):
  drm/amdgpu: keep the hmm ranges in the CS parser
  drm/amdgpu: compare the userptr pages with the BO locked
  drm/amdgpu: invalidate stale userptr mappings when a CS fails

 drivers/gpu/drm/amd/amdgpu/amdgpu_bo_list.h |   2 -
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.c      | 135 ++++++++++++--------
 drivers/gpu/drm/amd/amdgpu/amdgpu_cs.h      |   4 +
 3 files changed, 84 insertions(+), 57 deletions(-)

-- 
2.56.1

