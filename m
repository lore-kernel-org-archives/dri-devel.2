Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63981606A333
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V+eYWYSr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AA85110FC02;
	Tue,  8 Dec 2026 15:44:06 +0000 (UTC)
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com
 [209.85.214.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A89710F8D4
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 09:56:39 +0000 (UTC)
Received: by mail-pl1-f178.google.com with SMTP id
 d9443c01a7336-2f09190e85fso8081085ad.3
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 01:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796723798; x=1797328598; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WKGOtD99bJXtO3D/LeZI/xR8RrIP/jGZr+0coMDChc4=;
 b=V+eYWYSr0A0MAOjn0hERoReld7jfHnWgj2O+yA9JDeS2qLy1UqicIJYwKHcowXCkbG
 gMdHSz6cPicgZVViQy/4CIqzhThsPB2Mjn7qJH6rLxAYdf9VWOkAY98XmwILqsIMMzO/
 MaDAWBtO4YaIx+FXN0S9PMH8vTEl1pcNYiGYgVgK58Ybh/4Z4fQD3Joojfdf43p80Uc8
 0g88QYwQuIWIfikClyBmYYEgRNq8+xrnRMv96grjhhIpVVGlZALUkBqrohTGvJ3vbIGq
 prg4cWz2uRbf3UVc0FCCmQft4Fs+MA7i0pGxUX75+GoE2rVjQOMvSBPCOTKSSswxkORn
 rjGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796723798; x=1797328598;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=WKGOtD99bJXtO3D/LeZI/xR8RrIP/jGZr+0coMDChc4=;
 b=opHassMQgLVpbnfDCcaZhvhAqkqjc00pAz7vwtBiYkxR4eVQz/b0935MR9eIzoeOml
 b8u6B3udpRlRZR2BTzsGIP3wB4phpyhXCspVa7MaFYRcSQpSGSgwj7PAYNXfsQBTxv9N
 k1mC0E+ZM6TpJP3joJ1kzQTF40qT1cf6lHcBI02XExbf61a6K41wnt0UZSU0rPQiBYyZ
 cww2bMkj1YeelwIo/3fuhsc4XPmJauxT1B+UqieiPmTI8stMC5NkkpKNC8OJW/BMCCRT
 aeMAFAcb4BWZs9Pw58+YMwzZkAk33w54d78/NMVOeCcAdgODy3Ee8Jhj3pKpRhaNi2/V
 a+2A==
X-Forwarded-Encrypted: i=1;
 AL+hErHFDi2S//GJrYSxWMyECfJ9KsPhggv+kYW7ib39xQ3N8RLATUoLx50sohtj9nOQdDRJXRe+TloS36A=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFCDWu0Cblj8bW2nHdFgreNySSQxZnFJsGpj8HlQmZYX61W3f9i
 knqPpgshetovTEEuKMJbygVMiVZbicV/CKhexpIAllemtA6hqbf91Hva
X-Gm-Gg: AZFdTZeUlU0qGwH2AlzyGCF2OOOlQbghvw/uA8XZsMl8oKbNZgqKK/LQ62BY+R2zAlu
 YdJJU99W6orFQrikBvNirXCRyZedL1kmZezIvghBniQ6hLwinFU0XomRLSLhdNsJ7u7K1JV5Of2
 uTVS+vfmHG186I9yycrjcdXds778aJvF/SEVOQ6DqB6kCfoDPBmHHScQQePelHQz3U2RuYk7opT
 GtSgSW6x0A+TUKjjEBt1+iYHx2bIKBbPvxy3LBljgucnxzkQBT/44W5OPzsG1S6eZkaYKHsEaMj
 DIZzQKqEep9zol6S7/mJZtGrWcx05gLZdG8QFJ9C7JbPpiVRqFfhQOkMJYhgczkGaEiuCpJm1Af
 ni8CUhk3OQfhTDZipmLi5Q2PQPrGYi89s6E4Ncl1ljCx+BCn1WzvGRLk2CMQTl0AFk0f4iY4MPB
 FRJ8HTrhBOjStlCGIhdFhXsezd4n03JPSNHH6s0vRPK9wEhWRvNdXfpgodgQD5z/1W8RyNHacgD
 rH652XlR2NC2gqWNBQ/9d13p06K2168nX3XaL9oJuciz8niRFptDDnaHoFCaGGudJ9c2SGGzUu7
 NiyLVYn2o6LZ0j+DZn8FfCifOQKPt+r05Cj+WEZmONmtfYk=
X-Received: by 2002:a17:902:e546:b0:2ef:ef37:bc50 with SMTP id
 d9443c01a7336-2f1e83eebbbmr171601085ad.2.1796723798529; 
 Tue, 08 Dec 2026 01:56:38 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b793fe6dsm66356265ad.44.2026.12.08.01.56.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 01:56:38 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Qiang Yu <yuq825@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 lima@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Li Sheng <wirsbf@gmail.com>
Subject: [PATCH v2 0/2] drm/lima: fix crashes and overflow in error task dump
Date: Tue,  8 Dec 2026 17:56:31 +0800
Message-ID: <20261208095633.2973963-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208085104.2881023-1-wirsbf@gmail.com>
References: <20261208085104.2881023-1-wirsbf@gmail.com>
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix two bugs in lima_sched_build_error_task_list():
- Patch 1 saves pname and pid on lima_sched_task at submission time so
  error dumping no longer dereferences task->base.entity (cleared to
  NULL in drm_sched_entity_pop_job()).
- Patch 2 checks u32 size additions with check_add_overflow() and uses
  __GFP_NOWARN for kvmalloc().

Changes in v2:
- Split out the task->base.entity NULL dereference fix into patch 1/2
  and log task->pname / task->pid safely in patch 2/2.
- Pass __GFP_NOWARN to kvmalloc() in patch 2/2.
- Drop the inaccurate duplicate-BO claim from the patch 2/2 commit
  message.

Li Sheng (2):
  drm/lima: fix NULL entity dereference in error task dump
  drm/lima: fix integer overflow in error task dump

 drivers/gpu/drm/lima/lima_drv.c   |  3 +++
 drivers/gpu/drm/lima/lima_sched.c | 43 ++++++++++++++++++-------------
 drivers/gpu/drm/lima/lima_sched.h |  5 ++++
 3 files changed, 33 insertions(+), 18 deletions(-)

-- 
2.56.1

