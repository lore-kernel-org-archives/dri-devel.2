Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D9F1606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=readmodwrite-com.20260707.gappssmtp.com header.i=@readmodwrite-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BrQtHJ7Y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 26EDA10FBE0;
	Tue,  8 Dec 2026 15:43:49 +0000 (UTC)
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com
 [209.85.221.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B861910EA1A
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 13:38:12 +0000 (UTC)
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-492f0a1b685so2911458f8f.0
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 05:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=readmodwrite-com.20260707.gappssmtp.com; s=20260707; t=1796650691;
 x=1797255491; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=FgTG3PPnzdV+v5muSc0W617erz4c416c107m4sczl3M=;
 b=BrQtHJ7YddR3FzpiqA7mbZ5XxIC9CHHgfWZGDZKVpujCq90/M4P1wRMBJ39owyd3R9
 tw06b0E+mECWjeg++b+1Q7hpFskxoPEqc5HcMTVGujeHqfpLHGt9jpbY9w6zoiASTz+i
 4nlV0xRAFPPjzJ4KJcWIYQdmdYcJwCSNC0CMI4tpmDkPILZT6B0u9czhjA/C0FEsJ91x
 g4zzZBHApmSZFiQA8OEryhorePgM6K9veSrv7ytY/JVi7UWPYi4eyN83NZJRUQcb8ldC
 0UeKJX2HpAmOTUX7VhyMqDi3XJ8WTj7/qeIRRL8XJPqgHMmAMEN/fpL4WRK4f6yCvxje
 Z4Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796650691; x=1797255491;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FgTG3PPnzdV+v5muSc0W617erz4c416c107m4sczl3M=;
 b=gjVdpHdjSsRNnKzdb4G0IIn6pwTN8HR8i/3Jqi62WRPdD838LOmH04ugEwhkF4WZW6
 527G4g+AuIyUOzq7sZBwzg9eq8cjiRCr87bnqO8tZuNr+ytpivmtqkiqHf1bLIeqffKk
 G4GiTQqfj+DfaG0mfQIHLc2vhqTVe+it8nrYbdoJDTO/p5NTC0xAZ4xoP1D1XqV+72sK
 Y4q/HqRjJkV0QKQznX8twKY2UFmvYJ8m1vTrxak5MFJHVd5kQMwpRWxcauapTu+hSzMv
 IJ68de+jtARuPbrIy0zyAG8597171pPUnpZssGYYvmeCHZJEFGOGEn5nnA/mQfmiQcn/
 Iy0g==
X-Forwarded-Encrypted: i=1;
 AL+hErGMkxLxWqvPMMKxntOakgrsJN4e5WnDuVZyNIuNSUkdfE7D/1fhEArxQ+45OWPhWR0X3b5v5eTpGno=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFfAHvkOU0DFbdRzjsFLe4PAd8vtEB3ESnXT/tDJDUW7EzTOWBr
 TXeuuo9oojCt3q0Cu3xJZ9ZQ941zJFHdx+Qme35Wd/rxE3vb5+7XrMDV9xic6A5enXg=
X-Gm-Gg: AZFdTZdjPVbq8f2DvO4COPPkPwZuf/h5cvZvjOZHx0Pf5WeZpEXLdyCwIEXLozawnkT
 rRhXwG8xGaSj0aKsdA1z6N1SuJkSZAowkedO0ALi/yoDOLJbeUN0K5ZXXVYzIuiAiYPl75Zcf1P
 o435qBsKbwtlcU6s/nWyHDB27DAy/IeoLWlO6NE0fqVCYzebp4r/4Gh/dHlzLN7sL8NFBmbHtFB
 DUHn+yGyVkDfkWx3dUnkxmKalt8XZ+6m0cmS/8nkqEl28qmeUIunyNswglS0pbh0qpzCPlm5W9A
 sX1q05TGStCkfow3P1UX06SPbAen2g0hiE4Su7KC0iUL6Pao9pyC7M/d8DLa/H4oI6cK4Z2Em0Z
 HB9tbNXWPwTFG67Qtx/D7u75K8kxWWDo/7L9eNsM9Okm0qW8NUld1aapKTtF8gdlX5drwiRvU1a
 /jKQoVNhWOHOpHc3qGxBwOi5QmwAiUMj3ST4dSAS8qi1dVfp5ayc3WRXWmQuu/zSFvdGm+HY17U
 QUWzcvYLMQDnbNu8CNN4S67jXTr87oZ4lCY+bVGgoJOOfmKLaCzLkYEwG/t/djlvs3Y9rTUiChX
 a821BJg2h23L/mxhI4sNIm4uBLvaZZyE
X-Received: by 2002:a05:6000:2083:b0:4a5:b0ea:3f5c with SMTP id
 ffacd0b85a97d-4d1e263ea53mr22053651f8f.2.1796650690812; 
 Mon, 07 Dec 2026 05:38:10 -0800 (PST)
Received: from matt-Precision-5490.. ([2a09:bac6:37a8:294b::41d:3e])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ad151sm23850474f8f.15.2026.12.07.05.38.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 05:38:10 -0800 (PST)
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
Subject: [PATCH v5 00/10] stackdepot: store compressed frames in stack records
Date: Mon,  7 Dec 2026 13:37:57 +0000
Message-ID: <20261207133807.3175503-1-matt@readmodwrite.com>
X-Mailer: git-send-email 2.43.0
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
 include/linux/stackdepot.h         |  48 ++++--
 lib/Kconfig.debug                  |  16 ++
 lib/stackdepot.c                   | 179 +++++++++++++++++----
 lib/tests/Makefile                 |   1 +
 lib/tests/stackdepot_kunit.c       | 242 +++++++++++++++++++++++++++++
 mm/kmemleak.c                      |   4 +-
 mm/kmsan/kmsan_test.c              |   4 +-
 mm/kmsan/report.c                  |  28 ++--
 mm/page_owner.c                    |   8 +-
 mm/slub.c                          |  12 +-
 scripts/gdb/linux/constants.py.in  |   5 +
 scripts/gdb/linux/stackdepot.py    |  19 ++-
 13 files changed, 498 insertions(+), 75 deletions(-)
 create mode 100644 lib/tests/stackdepot_kunit.c

-- 
2.43.0

