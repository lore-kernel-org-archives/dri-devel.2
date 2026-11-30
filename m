Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C648606A32D
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 12:32:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=mary.zone header.i=@mary.zone header.a=rsa-sha256 header.s=key1 header.b=jgNkRUqT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8420010E6A8;
	Mon, 30 Nov 2026 12:32:24 +0000 (UTC)
X-Greylist: delayed 364 seconds by postgrey-1.36 at gabe;
 Mon, 30 Nov 2026 12:32:18 UTC
Received: from mta1.migadu.com (out-141.mta1.migadu.com [95.215.58.141])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9931B10E6A8
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 12:32:18 +0000 (UTC)
X-Envelope-To: dri-devel@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=Fh4YkUgloKBF0lA7LdWR6HfwI8SXbldPfo3J6DdcvNM=; 
 c=simple/simple; d=mary.zone;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796041936; v=1; x=1796646736;
 b=jgNkRUqTgKei+o6DQpdW7Fq2l5lKJpbkDKA43gOYWs9zT1Fvq96ebxHMDQR/5l46iTqwKyOS
 8GxTRdzECijxD1z2ntXSMtgzwGAhc1EW8q7moRmzMVL9pydobtUHZHsD5gJRjv9iCK329LHO1fy
 rU+j8HZdIbrnGGVGzyAY3zlz7KDQDQ4O9SPurSE+344ILWAvBNyuJ4H55+9dIDIovCMoIC+AioV
 EKErolpbdQh0YvYZZQaPkmL2yK48QMGRRxUhKzU6zgq3HPVeOJZZaSWupguOogpS4X5cTjZCBDo
 no68i3wJj88As63gd7PfXgf/maOi3iVpzBIO9FrHZAf3Q==
X-Envelope-To: dri-devel@lists.freedesktop.org
Received: by mta12.migadu.com with ESMTPS id 03dba98bf0d43601;
 Mon, 30 Nov 2026 12:26:10 +0000
X-Mizu-Trace-ID: 03dba98bf0d43601
X-Migadu-Flow: FLOW_OUT
From: Mary Guillemard <mary@mary.zone>
Subject: [PATCH 0/3] drm/nouveau: Support larger GPFIFO ring buffer size on
 Maxwell+
Date: Mon, 30 Nov 2026 13:26:09 +0100
Message-Id: <20261130-nouveau-gpfifo-increase-v1-0-80aa3e2db253@mary.zone>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+1AtLTUXKV0MZgfO5tEEpSCe
 PdC3wHeic7m7IhyovHw7rUgyjgIlo+VleoJUTCF6RHGMGup+0Hbdd2y56pelkbr1GQ3zva8M6e
 EQbA1Zv/+59f7un6kw0PraQAAAA==
X-Change-ID: 20260109-nouveau-gpfifo-increase-da3e9a85efdd
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Mary Guillemard <mary@mary.zone>
X-Mailer: b4 0.14.3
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
X-Spam-Status: No, score=-16.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series increases the limit of the GPFIFO ring buffer to 32768
entries on Maxwell and later.

This allows up to 16382 entries to be used by userspace instead of
the previously 510 entries and should help having more pushbuffers in
flight.

Signed-off-by: Mary Guillemard <mary@mary.zone>
---
Mary Guillemard (3):
      drm/nouveau/chan: Store channel allocation details in nouveau_channel
      drm/nouveau: Unify GPFIFO ring buffer max count query
      drm/nouveau: Increase GPFIFO ring buffer size on Maxwell+

 drivers/gpu/drm/nouveau/nouveau_abi16.c | 37 +++++++++++++++++++++++++++------
 drivers/gpu/drm/nouveau/nouveau_chan.c  | 23 ++++++++++++--------
 drivers/gpu/drm/nouveau/nouveau_chan.h  | 19 +++++++++++++++++
 drivers/gpu/drm/nouveau/nouveau_dma.h   |  3 ---
 4 files changed, 64 insertions(+), 18 deletions(-)
---
base-commit: a3146757147e62a0385ec22d3b9006a46f9d888a
change-id: 20260109-nouveau-gpfifo-increase-da3e9a85efdd

Best regards,
-- 
Mary Guillemard <mary@mary.zone>

