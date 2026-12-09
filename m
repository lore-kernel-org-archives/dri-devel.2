Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 602DC606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:52:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailfence.com header.i=brianwitte@mailfence.com header.a=rsa-sha256 header.s=20240605-akrp header.b=qJJki1Td
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A11931123CF;
	Wed,  9 Dec 2026 15:52:02 +0000 (UTC)
X-Greylist: delayed 388 seconds by postgrey-1.36 at gabe;
 Wed, 09 Dec 2026 03:51:47 UTC
Received: from mailout-l3b-97.contactoffice.com
 (mailout-l3b-97.contactoffice.com [212.3.242.97])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9782310E31C
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 03:51:47 +0000 (UTC)
Received: from smtpauth2.co-bxl (smtpauth2.co-bxl [10.2.0.24])
 by mailout-l3b-97.contactoffice.com (Postfix) with ESMTP id CE8186B06;
 Wed,  9 Dec 2026 04:45:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1796787914; 
 s=20240605-akrp; d=mailfence.com; i=brianwitte@mailfence.com; 
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From; 
 bh=6ZXbUugX0D1lMaYxLSIAW3IIn6Rp1xtmPKfhg0KBTc8=;
 b=qJJki1Tde4XWyTIPyjt7QPTgj7Hc4qpdjKFvGe6uttLqkvVUM6DnLPBk+O11Xyk0
 CXTHaNwNrGex4+pd22V1xFdqFA5+DSWTy10fD3Vay8rXOLStsJRfMLgxne5YDcWloVs
 RA95X5X6BBYvon6rjRX3IrxFOJbfYAsbA91sSnasCNs8i6ooGN9aeZMnn1m4maA4hxu
 TgTc6QNf/iCHSrNUhBmQl0D1whuwF1aYWJTO43xIpFGwS+TetmLwKLnb7CMNqkl3NRV
 MPchBkGZgEU7uytlfIQapKcmLj2ENu4lE2eKywLT1a4yxYBprkCVdI8G8xPpidCIdWo
 t9rquKfLpA==
Received: by smtp.mailfence.com with ESMTPSA ;
 Wed, 9 Dec 2026 04:45:13 +0100 (CET)
From: Brian Witte <brianwitte@mailfence.com>
To: Maarten Lankhorst <dev@lankhorst.se>, Maxime Ripard <mripard@kernel.org>,
 Natalie Vock <nat@pixelcluster.dev>
Cc: Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 =?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, dri-devel@lists.freedesktop.org,
 cgroups@vger.kernel.org
Subject: [RFC] cgroup/dmem: which cgroup should a buffer moved back by another
 task be charged to?
Date: Wed, 9 Dec 2026 04:45:14 +0100 (CET)
Message-ID: <20261209034500.665907-1-brianwitte@mailfence.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CO-INDEX: bvYWFv5Qpb4kypdfGTZ7mwOaNzSma1ocPfkugjXZ2x0=
X-Mailman-Approved-At: Wed, 09 Dec 2026 15:51:55 +0000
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

Today TTM charges each VRAM allocation to the dmem cgroup of the task
that makes it, and eviction to GTT frees the allocation and its charge.
So whoever moves a buffer back into VRAM pays for it, not the buffer's
owner. For amdkfd:

  owner allocates the buffer        -> charged to the owner's cgroup
  buffer is evicted to GTT          -> charge dropped
  restore_process_worker, a kworker
  in the root cgroup, moves it back -> charged to the root

That is wrong because, for the owner's cgroup:
 - dmem.min and dmem.low no longer protect the buffer:
   a 4 GiB buffer under a 5 GiB dmem.min was evicted again in 5/5 runs.
 - dmem.max no longer limits it:
   a 2 GiB buffer stayed in VRAM under a 1 GiB dmem.max.
 - dmem.current no longer counts it:
   it read 140 MiB with the 4 GiB buffer resident.

Measured on an AMD R9700 GPU on drm-misc-next, with one eviction and
restore before each test.

I have a local fix that records the creating task's dmem cgroup on the
buffer and charges every VRAM placement to it, as memcg does for a page
swapped back in. Attribution then looks right. What I am unsure about
is the limit. When a task other than the owner moves the buffer back
and the owner is at its dmem.max, should the charge:
 - a) fail, so TTM evicts the owner's other buffers or falls back to
   GTT (the memcg swap-in behaviour), or
 - b) always succeed, leaving the owner over its limit until its own
   next allocation?

With a) the owner's dmem.max holds, but the owner's limit can now
affect other tasks. In my tests a KFD process whose dmem.max was
lowered below its page tables stayed stopped until the limit was
raised, because page tables have no GTT fallback, and a task using a
buffer shared by an over-limit creator ran from GTT.

With b) no task is affected by another cgroup's limit, but dmem.max
does not bound buffers that other tasks move back.

Cgroup limits and shared buffers seem to be a reliable way to start a
long thread, so I would rather ask before posting than after. I can
see good arguments for both, which usually means I am missing
something. Which would you take? I can post whichever seems best.

Thanks,
Brian
