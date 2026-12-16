Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E183606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 02:05:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dy629yuf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A74F811242E;
	Wed, 16 Dec 2026 02:05:50 +0000 (UTC)
Received: from mta0.migadu.com (out-124.mta0.migadu.com [91.218.175.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB7CC112451
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:05:43 +0000 (UTC)
X-Envelope-To: dri-devel@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=YmA+sNqVyw10x5Ovge45/OZnpJRxHATtBlMJadCZ888=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797386741; v=1; x=1797991541;
 b=dy629yufTMXGv1lizpuVZdT+cRh6KIotR4zhtYsYTBBzpE4NrqDAWr2wYWd3qID9Zt5erRzN
 +TeoPpy8sVkjOAtgavppLRPWX8w7gFzB4DG1zhRqXvxurgAx4nT87CA/VPqdxB44X2NxruBzTRV
 dfWDEw1+jhIU15mxGz2RUeAs=
X-Envelope-To: dri-devel@lists.freedesktop.org
Received: by smtp.migadu.com with ESMTPS id c6c29532d458d5b2;
 Wed, 16 Dec 2026 02:05:38 +0000
X-Mizu-Trace-ID: c6c29532d458d5b2
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: Tvrtko Ursulin <tursulin@ursulin.net>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Emil Velikov <emil.l.velikov@gmail.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm: Release the previous file owner from an RCU callback
Date: Tue, 15 Dec 2026 21:05:30 -0500
Message-ID: <20261216020530.2724046-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ca707851-b8d0-45cd-907e-848f88ab5431@ursulin.net>
References: <20261215-feat-drm-file-pid-rcu-v1-1-16ab249a68ef@linux.dev>
 <ca707851-b8d0-45cd-907e-848f88ab5431@ursulin.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 11:25:15 +0000, Tvrtko Ursulin wrote:
> I *think* I thought about the ping-ping case when writing this, but
> AFAIR did not think it was a realistic. Since now this proves otherwise,
> but sashiko is quite unhappy with the first draft of the solution, I
> wonder how (un)acceptable it would be to simply allow virtio-gpu to opt
> out from owner updates?

Nothing in the stall is specific to virtio-gpu, it was just the device
in my test VM. Any render node fd used by processes in turn waits in
synchronize_rcu() on every owner change, whatever the driver. An opt-out
would have to be set driver by driver, and those drivers would then
show the opener rather than the current user in fdinfo and in the
debugfs clients list, which is what drm_file_update_pid() was added
to fix.

v2 keeps updating the owner and addresses what Sashiko raised:

- If the callback cannot be allocated, it falls back to
  synchronize_rcu() and put_pid() as before, since the owner also gates
  SET/DROP_MASTER without CAP_SYS_ADMIN.
- The allocation is charged to the memcg.
- The owner is re-checked under filelist_mutex, so a racing update does
  not queue a callback for nothing.

v2: https://lore.kernel.org/r/20261215-feat-drm-file-pid-rcu-v2-1-9e23e6229f56@linux.dev

Thanks,
Qiliang
