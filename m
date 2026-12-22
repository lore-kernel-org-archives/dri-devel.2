Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 115A4606A338
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:25:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lURsXd3F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C62610E924;
	Tue, 22 Dec 2026 16:25:02 +0000 (UTC)
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com
 [209.85.221.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AECBE10E851
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 16:24:55 +0000 (UTC)
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4eff4679153so700583f8f.2
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 08:24:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1797956694;
 x=1798561494; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=p6w9knx2GsfbsDVel7SVxNRE9mqkJgfTUeVz1rUfEQw=;
 b=lURsXd3FQ5uR/t20IlT3xFbYtxgII0bYun/Mb/Ha4uWHJtrqQ5KhgrZlkD2vcsU+MN
 ob787zUZVeatqNmctmBNONH8zT2ko6jxt9VYoDQrd4zXpa0QGOrejDJaI3IPzdgcsmNK
 ETEsZtzK+Iz+dQI7OlJglbS0SlC/VDFadE3VFKTffjfJyOr75IWUrCnsS1+oIALUEzbf
 T8onTb9jrQAdULZ2yM3CcGcaeDJU+YN8gLgCv0Id5qJtfZlYMQ/vVilx3IEcBKj6m2H2
 zIu6tuZTy7dFvwA3+IF5gF+qe09us3vpThyAvRSk7VyxqWQu+cr4xnCzbPAQ4Hd43aJl
 lL4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797956694; x=1798561494;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=p6w9knx2GsfbsDVel7SVxNRE9mqkJgfTUeVz1rUfEQw=;
 b=CZdJ9K2d7Vj0wfOKjn7fIe+uzoovqCiPa8yJ1KXOFMLg6YUyjbLojFwEpAnSsS7mbq
 qZDdY5rGKk1Jm6HpxWf7RsnSzljzopoGjgYPoWTiO/+zyEksdF1HPLxqPEGWuaLcL+Kk
 PpmstD6ZREBrVDfal/Wfnyo5x9baotlNUiin3u/BsQDUPonYLHDB04UPJv7DCQUD83Hz
 38l6wgVAy7RjYo4TgCF2lcjOez4OfaoyHTACDl6ra8qeTVUO+QMqNbQywZEjodCnBCKM
 0YpW7Ody5LKtALgZmgHBqk946qRui5heFZYHfClRf6G6PVN62fmrPDbE4LChULlIc78q
 MkrQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEMUpAOMDwlENwzya0SxDZpzharJUsARDZmtkZMexO1WxminoxGw25jSmAFAPUUXo9w70hRhtMkWr0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFXKnBhCzGiPMaylG5joOyBA8yKg/8j1e3PnpDieZxjTgJBX7Oc
 wfUetAj+0+bsGN5s3u7BSRo/0aNXanpjX/AStYLFhLJKCCldvRdyGGSQOc2yLxv7VHo=
X-Gm-Gg: AZFdTZcP7qmr/oSeZzo42gmAcT50mSO6cmSqkf+aig9mOtprJxYwU2CwIuohDJV2FRe
 udk4FIYMwqB6YWYn/DL+wh2q/om2ErN/40DwfcfJAPjPdSKlh77v9mC+BpxT3u1h1IWpMcihtVx
 xZ3QALLIKqn10oB/Vn+s5Y2sxlIb9cVlaCh1S3QY6ykZ8b45RMYqJTfAbWfBr3VpnVZEWqd/CLQ
 JZfvX5FQGF/gJ9OxF6m9WwVI45cwi7uEUZd7Vv5X3NcwU5wfX/isxwuMoRk1qmUCpEAaRM91n71
 kmpzdQaR9ezgJQzjgDDQxN7Q2fn+/T0W09Zs80v4PubTjEGtdWL3HzHt+Hy84CNHuPFLfWdE8j/
 JNuRIS4NjYXRIovCYYofMcKa6fFKFkofcXEzM0CoeqFpTJTHsEHWrbeCAuLKM1UHp2+DnY2z86a
 Nt2KVNDCspnSGbwYJkRr6kwnGbeyqvIjq6XUit2aIJop1TFm8FaDjBgbjjM6O3MRi/R9lxFzkPX
 PBjA/xHtrspaK2KnTne4DuFmEtJq+vGCLUqlI/DbWqFnopyVWN5qf/JlYCpG3fw2DeFZs7PE0F5
 xTadWImU2mjHgx4cC03mnVRyc700ruzY/WRF7Gi1JzWRi5EO4YbYNX9Eg1pnpdG4crWxKaEwGJL
 Xcg==
X-Received: by 2002:a5d:584f:0:b0:4ef:f799:ceac with SMTP id
 ffacd0b85a97d-4f00dc011c8mr5162509f8f.32.1797956693814; 
 Tue, 22 Dec 2026 08:24:53 -0800 (PST)
Received: from mfleming-Dell-Pro-Max-14-Premium-MA14250..
 ([2a09:bac6:37aa:278::3f:cf]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe6eb15bbsm14470322f8f.42.2026.12.22.08.24.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 08:24:53 -0800 (PST)
From: Matt Fleming <matt@readmodwrite.com>
To: Andrew Morton <akpm@linux-foundation.org>, Marco Elver <elver@google.com>
Cc: Alexander Potapenko <glider@google.com>,
 Andrey Konovalov <andreyknvl@gmail.com>,
 Dmitry Vyukov <dvyukov@google.com>, Oscar Salvador <osalvador@suse.de>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
 David Rientjes <rientjes@google.com>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Jani Nikula <jani.nikula@intel.com>,
 Jan Kiszka <jan.kiszka@siemens.com>, Kieran Bingham <kbingham@kernel.org>,
 Omar Sandoval <osandov@osandov.com>, Caleb Kan <calebkan1106@gmail.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 kasan-dev@googlegroups.com, dri-devel@lists.freedesktop.org,
 kernel-team@cloudflare.com
Subject: [PATCH v6 00/10] stackdepot: store compressed frames in stack records
Date: Tue, 22 Dec 2026 16:24:41 +0000
Message-ID: <20261222162451.986282-1-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Matt Fleming <mfleming@cloudflare.com>

Hi,

Cloudflare runs KASAN on pre-production servers, and on some of them
stack depot keeps running out of pools even with stack_depot_max_pools
raised to 65,536. Once the depot is full, new persistent traces get no
handle and later KASAN reports lose the allocation and free history.

v2 of this series tackled that with a trie that shares common frame
prefixes. Marco asked how much of the saving came from compressed frames
alone [1]. It turns out we can get a decent saving with just frame
compression and none of the trie complexity.

When every frame of a persistent record is within +/-2 GiB of _stext,
the record stores 32-bit offsets from _stext instead of unsigned longs.
Evictable records are always allocated at maximum size, so they stay
uncompressed.

On our production KASAN hosts this reduced stack depot pools per 1000
stacks by 41.5% on x86-64 and 27.1% on arm64. arm64 saves less because
we run a lot of BPF programs, and their code lives outside the +/-2 GiB
range around _stext that can be compressed.

Compressed records aren't contiguous unsigned long arrays, so callers
can no longer borrow stack depot's storage. Patch 1 fixes an existing
bug in DRM code the series touches. Patches 2-8 move every
stack_depot_fetch() user to stack_depot_fetch_into() or the print
helpers and then remove stack_depot_fetch(). Patch 9 stores compressed
frames, and patch 10 teaches the GDB helper to decode them. Debuggers
outside the tree that read stack_record->entries directly, such as
drgn's stack_depot_fetch() helper, will need to check
STACK_RECORD_COMPRESSED.

Changes in v6:
- KUnit: skip the tests when stack depot is disabled, for example with
  stack_depot_disable=on (sashiko, Alexander).
  stack_depot_disabled is no longer static so the tests can check it.
- KUnit: truncate the stack_depot_snprint() output at half its length
  and check that it was truncated, so truncation is tested on every
  configuration (sashiko).
- KUnit: use fake frames below _stext so filter_irq_stacks() cannot
  mistake one for IRQ entry text and shorten the trace (sashiko).
- kmsan: pass the buffer size to kmsan_print_origin_with_buf()
  (Alexander).
- Call kmsan_unpoison_memory() once before the loop in
  stack_depot_print() and stack_depot_snprint() (Alexander).
- Add Alexander's Reviewed-by to patches 1, 2, 4, 8 and 9, and
  Catalin's Acked-by to patch 3.
- Rebase onto v7.4-rc7.

Changes in v5:
- Drop the per-architecture hooks and store frames as signed 32-bit
  offsets from _stext on all 64-bit kernels (Andrew). This compresses
  the same frames on x86-64 and arm64, and extends compression to other
  64-bit architectures, including UML.
- The GDB helper decodes frames with a single _stext-relative decoder.
- stack_depot_fetch_into() now WARNs if the caller's buffer is smaller
  than the stored trace, instead of silently returning 0.
- New patch 1 zeroes the DRM contended lock backtrace buffer, which
  printed uninitialized memory when the stack depot save failed.
- Rebase onto v7.4-rc4.

Changes in v4:
- Write *frame in the generic arch_stack_depot_frame_decompress() stub
  so callers never use an uninitialized value (sashiko).
- Use the address of _text in the GDB helper rather than relying on its
  debug info type (sashiko).
- Rebase onto v7.4-rc3.

Changes in v3:
- Drop the trie backend, the stackdepot.trie_enabled boot parameter and
  the trie KUnit tests.
- Drop STACK_DEPOT_FLAG_COUNTABLE. page_owner reads traces with
  stack_depot_fetch_into() instead.
- Remove stack_depot_fetch() now that it has no users.
- stack_depot_print() and stack_depot_snprint() decompress one frame at
  a time instead of copying 16-frame chunks.
- Store compressed frames directly in hash records, using the u16 size
  and u16 flags header layout from v2's COUNTABLE patch.
- The GDB helper decodes compressed frames instead of rejecting trie
  handles.
- v2's patch 1 landed as 8f56ea8e0706 ("stackdepot: stop preallocating
  after the final pool").

Thanks to Caleb, who wrote v1 and v2.

[1] https://lore.kernel.org/all/CANpmjNMP=NdD8ZE9rPwikUBcLwc8V=J648X05YGPn41yAZ5hmw@mail.gmail.com/

v1: https://lore.kernel.org/all/20260817-stackdepot-trie-v1-0-53870ca1651b@cloudflare.com/
v2: https://lore.kernel.org/all/20260908-stackdepot-trie-v2-0-1996d5cef732@cloudflare.com/
v3: https://lore.kernel.org/all/20261113185702.1332171-1-matt@readmodwrite.com/
v4: https://lore.kernel.org/all/20261119153143.4099483-1-matt@readmodwrite.com/
v5: https://lore.kernel.org/all/20261207133807.3175503-1-matt@readmodwrite.com/


Caleb Kan (5):
  stackdepot: add caller-owned stack trace fetching
  mm/kmemleak: use stack_depot_fetch_into() for leak reports
  kmsan: use stack_depot_fetch_into() for origin reports
  mm/slub: use stack_depot_fetch_into() for owner tracking
  drm/locking: print deadlock backtraces with stack_depot_snprint()

Matt Fleming (5):
  drm/locking: Zero the contended lock backtrace buffer
  mm/page_owner: Read stack traces with stack_depot_fetch_into()
  stackdepot: Remove stack_depot_fetch()
  stackdepot: Store compressed frames in stack records
  scripts/gdb: Decode compressed stack depot frames

 drivers/gpu/drm/drm_modeset_lock.c |   7 +-
 include/linux/stackdepot.h         |  51 ++++--
 lib/Kconfig.debug                  |  16 ++
 lib/stackdepot.c                   | 181 +++++++++++++++++----
 lib/tests/Makefile                 |   1 +
 lib/tests/stackdepot_kunit.c       | 249 +++++++++++++++++++++++++++++
 mm/kmemleak.c                      |   4 +-
 mm/kmsan/kmsan_test.c              |   4 +-
 mm/kmsan/report.c                  |  29 ++--
 mm/page_owner.c                    |   8 +-
 mm/slub.c                          |  12 +-
 scripts/gdb/linux/constants.py.in  |   5 +
 scripts/gdb/linux/stackdepot.py    |  19 ++-
 13 files changed, 510 insertions(+), 76 deletions(-)
 create mode 100644 lib/tests/stackdepot_kunit.c

-- 
2.43.0

