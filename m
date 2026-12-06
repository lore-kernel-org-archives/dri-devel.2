Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4514C606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 18:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TqriJroB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ACC8C10E219;
	Sun,  6 Dec 2026 18:01:11 +0000 (UTC)
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com
 [74.125.82.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A970710EE51
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 18:01:05 +0000 (UTC)
Received: by mail-dy1-f181.google.com with SMTP id
 5a478bee46e88-38190551625so3189904eec.1
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 10:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796580065; x=1797184865; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VVPK9KmyChDQ0h7T4qm3pd4KWCulFBv8KZP8vlMUt0U=;
 b=TqriJroBTcLUwNxC8bsKHCogC8Qd0pKBQBYej/SVsPGexT9iEev/Jp9L/JL43pA2EB
 qh0IxC/w6AWcS/+xdSqJDMRl+G8ncDo0FmyzX1ZkQ4UpUeHClHTMOfTaH4bcnk7Ps9mw
 Ril6tSJQvEVy5u/f8KScUOiWRJS1/Td0EHh8bSJF9EkYklbxMnEVe5A9htTQ3mWk1Cyj
 Ru79Sd9IJEKOUMVtbejEMMlsLiHVyN3fE7Xc0iJ1gFc8KB2bxoSI99/It8li/A5uP3n9
 pen7DvaoxYQqRz4B1/RJ46r3Et+oIZxUiMMVRrk+3kJH37SmezO3eAKNoKRz7tx8RwEJ
 Ds0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796580065; x=1797184865;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VVPK9KmyChDQ0h7T4qm3pd4KWCulFBv8KZP8vlMUt0U=;
 b=LEMxoxTXNXYjagHVsWd3XGXDgI0HEDHWP7vKe8im8MRwhQYosNy4/WW2UZkAUU1pej
 Ct+0+Cck6kPGxXYXDalVjq1n7jt/TpX+0swrUfEpnbxO9AdqE/B5q/DTNHPiij90E0+t
 FgUhyMPrwLQJ6K84dab3pBy9MGBUJDaGWrLemdhTFaBScbB11VY6RI+EdfOYyHNEupY3
 /9/Uwz7JLVVpftNZnBpBYMRlvoF77/H0KdRRP6OmdtJ+EmoDCl8NcfupXEVSxzOE4K94
 XTVpfxVtIYIbn0US16n8hlLvR/Yv636FIZ77yy5RAe+IPpn2L4R9KOZ63ZbaXtEd+v/q
 w8ng==
X-Forwarded-Encrypted: i=1;
 AL+hErHhJg5zPMvcTR1yTrGfTCWEoD5T0A9ZqwZ4k3/qCSVkg+7rGX3AnRNwTcXCXTQ7PVdtcD+pQkp6T4o=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFHdHgB5ZTcOa0kWNf17vemwQmp3uEua0UhkritiPFQ5wWUh4ER
 xuWoMkwaB8xVFyT3adiGyODOq+KMJenVtrpcPZNvYcabLFzUAQ0j0ZmE
X-Gm-Gg: AZFdTZdmibhOMG/3UyVod1gl6BuJdLEC/9F0cPs1y+oTDu5nT+Y6uQ1jgu415ARBq2U
 ltiRLFnI0EMl2cKf5/jVVUMrltLlX/f3Z1qR4KcNSxJi3zHonUPbQ5vU7tIKYzeP/t1P9VdvS+T
 hPyFcvVIO2dQgFagSw+pADpyxLWTY4BiJ3KGsnKNolJnkuolV6NRZI/B+cf670BSRCY8nH5Z8Uc
 oFX8PEBbMlCOVenbVscoLrMpmtopx+nUvjcv7RihFspQR2arcvdwuJwOGqZ+WK4sB0drF0XboX8
 mB0Aqs/1hNRtqAbnbI26kBFCw/Oiezky49X2EJ2yn3tEWRecXUO41uF/MF9vDBu4dPY9JJ0WMvz
 GhYj5Am0b3Gu5R36eZ+ux9bOox1dU2E9MN30TMewTaQDTyNsFJOBjwQXaWZja87X/gFFSUqNK2d
 N+v5rgmus5rOo82dqdQC1gYUKDL5ePxmHm5I+528OXFpC8w5+bI5oJmpYrP1EyhMwdevmvLbXcv
 UoveKxOSKm0t6fB+930uaX6TK1QcZupK+wNx+XEraFzCLVhaVstk/LCIys596MpqtSXCjqPWnaL
 bgm/Cj73nAPAFb4jEg4Uea+UFvjZKGtsXyvfKA==
X-Received: by 2002:a05:7300:2d06:b0:386:a7f2:88e2 with SMTP id
 5a478bee46e88-387521bed53mr11901787eec.23.1796580064637; 
 Sun, 06 Dec 2026 10:01:04 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3875222ff7fsm36023443eec.25.2026.12.06.10.01.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 10:01:04 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, nouveau@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, kunit-dev@googlegroups.com,
 linux-kernel@vger.kernel.org, Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH v5 0/2] drm/nouveau: add initial KUnit test suite
Date: Sun,  6 Dec 2026 15:00:56 -0300
Message-ID: <20261206180058.4148-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206164205.172896-1-muniquefeitoz4@gmail.com>
References: <20261206164205.172896-1-muniquefeitoz4@gmail.com>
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

Changes in v5:
- Move the nouveau_nv50_head_kunit module naming in tests/Makefile into patch 1/2.

Munique Feitoza (2):
  drm/nouveau: add KUnit tests for dispnv50 head helpers
  drm/nouveau: add KUnit tests for gt215_pll_calc()

 drivers/gpu/drm/nouveau/Kbuild                |   1 +
 drivers/gpu/drm/nouveau/Kconfig               |  11 +
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   7 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |  10 +
 .../drm/nouveau/nvkm/subdev/clk/pllgt215.c    |   2 +
 drivers/gpu/drm/nouveau/tests/Makefile        |  12 +
 .../gpu/drm/nouveau/tests/nv50_head_test.c    | 260 ++++++++++++++++++
 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c | 124 +++++++++
 8 files changed, 425 insertions(+), 2 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/tests/Makefile
 create mode 100644 drivers/gpu/drm/nouveau/tests/nv50_head_test.c
 create mode 100644 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c

-- 
2.56.1

