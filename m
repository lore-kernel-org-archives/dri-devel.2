Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D4C4606A685
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 13:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EOcApnaB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CFC7610E37B;
	Sat,  2 Jan 2027 13:23:52 +0000 (UTC)
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com
 [209.85.216.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B5DB410E5D8
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 13:23:46 +0000 (UTC)
Received: by mail-pj1-f49.google.com with SMTP id
 98e67ed59e1d1-3bb73409ab1so6388312a91.3
 for <dri-devel@lists.freedesktop.org>; Sat, 02 Jan 2027 05:23:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798896226; x=1799501026; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=vgyaCevHdV4OAGfhaoJ3Ph7aoyrqc7khcPxRvzlYPBQ=;
 b=EOcApnaBp7l2lSV3tMfL6yEm450OquKpCTOuvE2+gNdn9a9Qkqqv8T0B2EtrBwZAZm
 J3gHHXWO5911cRU7WuT1/ewdi3yyfL5zjDINFcsrMPpFOo/rL0IwZAO9ur0aZfbNsKqu
 D7OFLOKD6kAiaqNX6N2HtHhZYyMc1slW/vGMeomi5KDIzTpJU80oH2QFntkDD17mqgcu
 Kuqe1EgXSG/3pdLmBa9G0bQWvn97XjSyHtqL53eiqjVunSXcd+aCSl06TAq8zAJS6Ts2
 ri7aC5GmtIEoOiOIFparBfjKsynbROm6jKYEaUjqsldHthKrOjlQimOLshf09mT5Mytb
 oZcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798896226; x=1799501026;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=vgyaCevHdV4OAGfhaoJ3Ph7aoyrqc7khcPxRvzlYPBQ=;
 b=LamxIluyqN7m2ZmWIFufucRIZzDI9vuswjPrBzKPtDZR9DqS2vtADVLd7PijzaUD+i
 Rz4oUlUCrn9Cwc7uBncHVigTvNP0eI75JMfAXMWX35MmhxlwWZhcnPBcK+q7OV6OU6Ml
 Z91z+yvJ+zxuCGnJ9kNDVnk8Tp1cYDx/TBdnC9+jvzD895tIbNkpTAcXMKzb9Z91DyAi
 lR9Jma2HLLIlfoqq4xGcXi1qZDrpfMfSV39WZN5PY5tBnAu4HFDKz1mCF4YAVJhfFIni
 XkLEEnOBsKTKIAdvRCsIK+xSjKbm9uYEosKUc9A0051ZGmnLW/HSwQVOwSwf34Jgfd0Z
 CZwQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEWYxmn6YjbwX3M0BEBAg1J3ITIW2RI019n3uUC8tADIhHW80lz/QzdvF3ut9kLEMVeIaHpyINRQQ8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHpqNxswNtp1rOghUoNi4RY2Win75+3UInbxYL+rEYvNDvlMuQ+
 IQNF1WHV745KQlkRmQ/ZHEpbSsZyzHHYcMpFI7mVjyZP6H452hrIlw5JSxRapw==
X-Gm-Gg: AZFdTZd9SDfpgu7RlFCirWt5PF2v9hT1tF6AFxhkW/2WgvSm00T9RZh9O8rxdz/dLD0
 gOPMVOEEb3tiLGrefzuH4fNPNdM7aukJPh1qunjlNzTj5fyqu9+CJ1Cx199NhKqfERIYTaVDucg
 clcljn8x6wXbdQwh3iRzm5cEaYuJUy2+POLJq3ZcwBZdkmOUSmiDLnDWcagfOq1DXjwl01NSFC5
 kdOWriVCiFXVkxHoINH7Te//uL2DVrJ4p3DzlMtsR52CSefEuVmeTaPdGB/ejJzjrI5Az3kUBvW
 hXgXzfFcFg78EzO7CMhT67sZetQZRPkkPuQMltzN1C/YdKH1o2PSUrKijrDV6MhBoJ4DvxAOeW7
 cl6jLCYd6+SoiIjMVH9+2OnLwH02SkhwAOb9VkDqOMSKvgTP2RhIGKjg72OtAPWvJvHqNhBp4i8
 /GVQ+k+nedH2Oc/O3bLPpMd7nrZ3wuruHQsMnVQ4omWlnzgAOSkpYcPp8Ygj7GLIMbYHnP+Ew1H
 ta+bOLmd2QgZqHVQfRvBchWZ60h+U9SzdeqBo8DuFE0ByZS/y6JMT5CJpkX8WwLtLWrm8zZWSjs
 vTkMLZQeXJgPoVfBlr8ReptyTTbpOxyJqEpgKVKd2h5yqYc=
X-Received: by 2002:a17:90b:3849:b0:3bb:9967:dda3 with SMTP id
 98e67ed59e1d1-3bbbb7dc7f8mr31559249a91.47.1798896226063; 
 Sat, 02 Jan 2027 05:23:46 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb6fb3441asm68065061a91.5.2027.01.02.05.23.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 05:23:45 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Subject: [PATCH 0/5] drm/sched: Clean up lockless reads of entity->rq
Date: Sat, 02 Jan 2027 22:22:58 +0900
Message-Id: <20270102-drm-sched-rq-v1-0-b38c5ba4db6c@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIADT6OGsC/z2O227DIAxAfyXieVTYEC7RNO0/pj44QBrWJm0hq
 SZV/feRdtrjsezjc2cl5hQL65o7y/GWSjrPFeCtYX6k+RB5CpUZCjQCBPKQJ178GAPPV95K1wa
 wgOA1qyeXHIf089R97V9c1v47+mVzbBs9lcj7TLMft9Fyy8vxzMul+L/7HK9rrVheEnahxY+1o
 WvIemcA2mHQA/XWaR2UAqkVSaA+oBXGEiFsnimWQs/2rnmv6RoQLRiFUu6cwFZw4K/XuzWX9ZT
 mz3SgU6KdP08f/50VprR0TR8BDGkTNOjoJBqnnRKOXDugIOnRWt2qQbH94/ELkpghF1IBAAA=
X-Change-ID: 20270102-drm-sched-rq-5395d18121c6
To: Matthew Brost <matthew.brost@intel.com>, 
 Danilo Krummrich <dakr@kernel.org>, Philipp Stanner <phasta@kernel.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Nayan Deshmukh <nayan26deshmukh@gmail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 amd-gfx@lists.freedesktop.org, linux-doc@vger.kernel.org, 
 Gyeyoung Baek <gye976@gmail.com>
X-Mailer: b4 0.15.1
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The FIXME in gpu_scheduler.h and "Add locking for runqueues" in todo.rst
ask to check whether entity->rq can be read without the lock, or whether
locking has to be added.

This depends on whether rq can change during the read. rq can only change
when a new job is armed while the entity's queue is empty and the finished
fence of the last popped job is signaled.

Based on this, all reads in drm-sched were checked and cleaned up as
follows. No new locking was added.

Patch 1: Read job->sched where an armed job is handled

  It is the same value as entity->rq->sched, but it does not change after
  the job is armed, so there is no need to consider whether the lock is
  needed.

Patch 2: Read rq before clearing the dependency in the wakeup callback

  While the dependency is set, the job does not leave the queue, so rq
  does not change either. Therefore no lock is needed.

Patch 3: Remove leftover wake_up_all() from drm_sched_fini()

  This is a cleanup for patch 4.

Patch 4: Fix a bug where flush misses its wakeup

  If the entity moves to a different scheduler while flush is waiting,
  flush is not woken up. Fix this by moving the wait queue from the
  scheduler to the entity. flush no longer reads entity->rq.

Patch 5: Document the rules for reading entity->rq

  Document the rules in a comment and remove the FIXME. The places where
  amdgpu reads entity->rq directly are not covered by this series and are
  left as a TODO.

This series is based on Tvrtko's series [1], since it modifies functions
added there.

Testing:

- All drm-sched KUnit tests pass with lockdep enabled.
- The problem in patch 2 did not reproduce without a delay, so it was
  confirmed by adding a 200ms delay. With the fix, it no longer occurs
  even with the same delay.
- The bug in patch 4 was confirmed with a separate KUnit test written to
  reproduce it, and is gone with the fix. The test is not included in this
  series to keep the review effort low.
- amdgpu is only compile-tested.

[1] https://lore.kernel.org/dri-devel/20261228174233.90250-1-tvrtko.ursulin@igalia.com/

Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
---
Gyeyoung Baek (5):
      drm/sched: Read the scheduler of an armed job from job->sched
      drm/sched: Read rq before clearing the dependency in the wakeup callback
      drm/sched: Remove leftover wake_up_all() from drm_sched_fini()
      drm/sched: Fix missed flush wakeup when the entity changes scheduler
      drm/sched: Document the rules for reading entity->rq

 Documentation/gpu/todo.rst                 | 15 ++++++-------
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.c    |  2 ++
 drivers/gpu/drm/scheduler/sched_entity.c   | 27 +++++++++++++++++-------
 drivers/gpu/drm/scheduler/sched_internal.h |  4 ++++
 drivers/gpu/drm/scheduler/sched_main.c     |  5 -----
 drivers/gpu/drm/scheduler/sched_rq.c       |  3 ++-
 include/drm/gpu_scheduler.h                | 34 +++++++++++++++++++++---------
 7 files changed, 57 insertions(+), 33 deletions(-)
---
base-commit: be117a67d616e9327969409a95f20a3c288654f4
change-id: 20270102-drm-sched-rq-5395d18121c6
prerequisite-patch-id: a8c97115ff6fab8966d441364a31abd28078aa21
prerequisite-message-id: <20261228174233.90250-1-tvrtko.ursulin@igalia.com>
prerequisite-patch-id: 2cbd5e862afc143f556ddaa51f7af6debf05fbd4
prerequisite-patch-id: a3d3ebab341e1c4265beb89a4a8e1a38e6c31d31
prerequisite-patch-id: 1edbb7a8e1d305c3e64ba426e2f019f15e68cc30
prerequisite-patch-id: 7a9fd67211b92784d810167be3a3d31dfe3de205
prerequisite-patch-id: 5cc4191b26a29736c050de58968458868dbfabe1
prerequisite-patch-id: f8fa3ef35321eac375cfc89f18a794ef119dc720
prerequisite-patch-id: 7c8180e3ffdceb3c9cdacf00e5cdd9c3fde45a3e
prerequisite-patch-id: f4dc3c9bfaf618e6d78643fe007a1fc2b3c70a7f
prerequisite-patch-id: 9cd398f6a590fe89da20e07f8fb4191ab06b1203
prerequisite-patch-id: f53e891d58131350e1cbd05ccec9a6310bcdb5c9

Best regards,
--  
Gyeyoung Baek <gye976@gmail.com>

