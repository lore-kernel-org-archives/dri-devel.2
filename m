Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46D5B606A326
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:52:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=e3Zbqazn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A82B9112A53;
	Wed, 16 Dec 2026 15:52:42 +0000 (UTC)
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com
 [165.173.180.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 75E80112A57;
 Wed, 16 Dec 2026 15:52:36 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1797436345; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=dWp6pT8yr5yqeZt+uxCRAc15RujahlR89PoIrxc+1xDTbjQ2bk/7UM15mx6GTai/nakRvODrXWebFBDcHcZT6IeeiG2pA+FJXET4E1XI5IqUJb/pp7y9+SGhmiJcDlAnkgWC9s3vf3HWNSQ+sliw+jlG/IbeHI04QM65qZscGmc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1797436345;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=0IrTjD+wK24pGEMZdhO1hZZriAmhZ25vxqCx3Nf6fPc=; 
 b=jASINRg2WejuauiKS7ZcjDVGJ2p3NWDJikKPakveHx7xxY389IGlyk9PG2UhENuHpkqyJCuo/PjW9TSHwi608bKZadJO39TfMkyOjTtehW/jIly+1xWQxgRlfooRvZr0Ukd23QYB79B56zmglk+/vRu5bzYAVrdl+Fhgo7t9Vb8=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=nicolas.frattaroli@collabora.com;
 dmarc=pass header.from=<nicolas.frattaroli@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=e3ZbqaznfnIopqy8H38Ikj4a7oF8JJFzzfHH6HYrPzcy9ednzeBK4ArJyM7sD1VxrQAFajaHlQDBdUcqkcAAC0edqrQSJ59HaRTwTOZfThVRn9NR8KPPQfemVFVUo2f71sedooA0WI0plFJpN1zz7X9zrfAVAw5i6FqqQvTOiTA=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=0IrTjD+wK24pGEMZdhO1hZZriAmhZ25vxqCx3Nf6fPc=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797436343771823.1616362486625;
 Wed, 16 Dec 2026 07:52:23 -0800 (PST)
From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
Subject: [PATCH v2 0/2] Fix drm_sched_fini wqueue stop race
Date: Wed, 16 Dec 2026 16:51:55 +0100
Message-Id: <20261216-drm-sched-fini-race-v2-0-ca8319d70f99@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22OwQ6CMBBEf4Xs2TVsMYqe/A/joS2LrBGqbSUaw
 7/bgkePk8y8eR8I7IUDHIoPeB4liBtSUKsCbKeHC6M0KYMq1ZZIVdj4HoPtuMFWBkGvLePeUqN
 0bYzZbSEt755bec3U03nJ4WmubGNG/RqeH890F5caGB0Yret7iYcin/QSLM4YzOdICokg4zoJ0
 fn37DzSvP7p1X/1RkLCfV1WzLVOmpujdbebNs7rdXqE8zRNX6osdnkJAQAA
X-Change-ID: 20261123-drm-sched-fini-race-9c1d2a8bbb76
To: Matthew Brost <matthew.brost@intel.com>, 
 Danilo Krummrich <dakr@kernel.org>, Philipp Stanner <phasta@kernel.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 kernel@collabora.com, intel-xe@lists.freedesktop.org, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We've been told of a NULL pointer deref stack trace in
drm_sched_run_job_work() on systems running panthor during teardown of a
GPU context. The affected customer reported that by disabling the work
items in drm_sched_fini(), rather than cancelling them through
drm_sched_wqueue_stop(), the crash would go away. The reason was that a
job could persist beyond the wqueue_stop, since they can be re-armed by
one of the other work items being processed on a different CPU.

Upon looking at the code I realised that drm_sched_wqueue_stop() was
actually broken in several subtle ways that go beyond just changing
which function of the workqueue APIs should be used.

Signed-off-by: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
---
Changes in v2:
- Get rid of flawed pause_lock mutex
- Use SRCU to define and sync with a critical section, and turn
  pause_submit into an atomic tristate for running/stopped/teardown that
  prevents starts during teardown
- Add patch to fix up the only other pause_submit user, which is Xe.
- Link to v1: https://patch.msgid.link/20261128-drm-sched-fini-race-v1-1-9803ee8aa8b4@collabora.com

To: Matthew Brost <matthew.brost@intel.com>
To: Danilo Krummrich <dakr@kernel.org>
To: Philipp Stanner <phasta@kernel.org>
To: Christian König <ckoenig.leichtzumerken@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Boris Brezillon <boris.brezillon@collabora.com>
To: Thomas Hellström <thomas.hellstrom@linux.intel.com>
To: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: dri-devel@lists.freedesktop.org
Cc: linux-kernel@vger.kernel.org
Cc: kernel@collabora.com
Cc: intel-xe@lists.freedesktop.org

---
Nicolas Frattaroli (2):
      drm/sched: Prevent wqueue from restarting during teardown
      drm/xe/guc: Replace direct pause_submit access

 drivers/gpu/drm/scheduler/sched_main.c | 58 +++++++++++++++++++++++-----------
 drivers/gpu/drm/xe/xe_guc_submit.c     |  2 +-
 include/drm/gpu_scheduler.h            |  6 ++--
 3 files changed, 45 insertions(+), 21 deletions(-)
---
base-commit: d12827a002b365044301cd9900a879c7f3a4bc86
change-id: 20261123-drm-sched-fini-race-9c1d2a8bbb76

Best regards,
--  
Nicolas Frattaroli <nicolas.frattaroli@collabora.com>

