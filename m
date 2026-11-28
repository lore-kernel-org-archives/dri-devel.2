Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3E0E606A699
	for <dri-devel@archiver.kernel.org>; Sat, 28 Nov 2026 17:27:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFgD5j8y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D9B6C10E7E8;
	Sat, 28 Nov 2026 17:26:58 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A956110E7E8
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 17:26:41 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2D82D61285;
 Sat, 28 Nov 2026 17:26:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1795886800;
 b=OGRqyXxtP3syVPgiOCma4evHM0AYP+6L0Iubl0/M7+q8DvJ512v1FNP41Lc8sfhEnG7D
 5Ue9QbVOAD0nrSCMMtyviNawb4rRVD3XmBayB6mnDohcMk+2OrSD7ij3VSz56UrXW+w5c
 WPj2nldyGU3GfYFqmRo98VCKSGuukJr3GthxrT3qul3tbghDwjjZfozhFx973sIs38uwn
 wIodaG5wgkP+R2hk8LuDIJzvYSkhJhgyppqKtkNs1W+u1uk9ZMg6+vYVOyN4UqC6SRcQq
 KGd60nEmwDWLquAEF0VQ6p8fNT5qgFObg7Ie5MaR8FcqtTcgBMTDbNc3z1hjwmbB7rQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1795886800;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=3Qu/Ib3dLZLI5i0LC+ghp0XXYJ46fS2cPAdf8V39l3Y=;
 b=hiCLfOgjnG/S73pNGe7fSYvxYh/LAd0whQmUy37glRLRCnCdFmPMmyE0bmCyiYmVGvG5
 jvlH+HjbcV4NBAZu5pQi2SJ6CF3RftvJEC25Ct3C9XwnsqdjUzhLiWvl0xjPAOfJIsIvQ
 6pONdmipeKLpGyoy0DD0ypfv4te4XzNSy81JF1RXohvi7nP0iq1rj8BPFc8F5o7f6QY4M
 nJq6VYI2eYMNKlr9rB+7jaGrGwGwO2oQ4yxlcfVr2PwJMaXYOt3TT7QFhQnZ6kXaEdd18
 QR1EDrY5gXPeJdECM17iOCX76ywPT6+xBdzYN4ZOkZdMr4aL29ZlfgWGKkkN9mPKtmQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 6C1181F00893;
 Sat, 28 Nov 2026 17:26:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1795886800;
 bh=3Qu/Ib3dLZLI5i0LC+ghp0XXYJ46fS2cPAdf8V39l3Y=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=SFgD5j8yNjIouAQQlxeBag2hbzEo4lAUgXpX59a2w9DO9g/UgHY6E+Dm/hSQNh2FI
 CmgxGJ8c/v53qoGlvw24DLdwooNn8Pu0fd7Laa4jKgsbIG59FE0QJObupwProC5aJv
 MMPvnN+MIcm5t1+5d+Dy7kdCQ/dxGj81bXlhHOnQeaHx+pPnFBtq6OPV3pSsfCLW42
 WKbAJP2dMTZfOwTtBwPMXTTL6OZebpB/S32+NaHdunqYR7s+U5gf66V6/MCJd8Jo0C
 DVwwpmeFCzN9f32nbg3WHrrT/ouhXsWx+q0ouJ+19JY4enfKVVSRsSeH5ErtL9k0QK
 pAtrRsau6Zhxg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id BE5B24E167;
 Sat, 28 Nov 2026 17:26:32 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Subject: [PATCH v5 00/17] drm/panfrost: Resume long jobs instead of
 resetting, and mapping error path fixes
Date: Sat, 28 Nov 2026 17:26:31 +0000
Message-Id: <20261128-panfrost-long-jobs-v5-0-e7d62045a676@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33PQW7DIBAF0KtErEMFg40hq9yj6mICY4coMRG4V
 qvIdy+kGyuysvzSn/c1D5YpBcrssHuwRHPIIY4ltPsdc2ccB+LBl8xAgJZSCn7HsU8xT/wax4F
 f4ilzqRsFpkNAJ1k5vCfqw88T/fz6z/n7dCE3Vak2ziFPMf0+V2dZe28HZskFh6YVxiqLZPxxu
 GG4frh4Y3VghjUBmwQUAoU2SnhU3tpXQq0JtUmoQhiB1BmvTK/plWhWBOhNoqmPqLazGqwjh2t
 iWZY/2VU3FI8BAAA=
X-Change-ID: 20261110-panfrost-long-jobs-1643287a2ac1
To: Boris Brezillon <boris.brezillon@collabora.com>, 
 Rob Herring <robh@kernel.org>, Steven Price <steven.price@arm.com>, 
 =?utf-8?q?Adri=C3=A1n_Larumbe?= <adrian.larumbe@collabora.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795886791; l=4105;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=tbGXclzDNAiP/j4k7NypV21beVZq1GlBQ+HrjBtK+lE=;
 b=T+np9opIWW5EvZmOEOKmlyWVLoHcIjSSqJjNLA98w5T3XAnuVB/jEIK2nxSL2IwqWNsnCWApd
 COUuI0H/kAxCGB6pkX2shyMG2RNdIp3s59q4oiGA2+WQCa0lsdJOPMq
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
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
Reply-To: aiyengar1990@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes for problems found running the GLES, Vulkan and OpenCL
conformance tests with Mesa on a Mali-G31 (Allwinner H616), and for
problems Sashiko found around them:
- 1-4, 14, 15: reset and timeout paths vs power management, heap BO
  cache sync, a mapping being freed.
- 5-8: BO mapping error paths.
- 9-13: races around panfrost_reset().
- 16: soft-stop and resume a job still active at the timeout.
- 17: name the BOs around an unhandled page fault.

Open points: a job that keeps reaching task boundaries is never killed;
stopping a long job holds all slots (here at most 349 ms); 16 can go
separately.

Tested v4 on v7.3 with Mesa 26.2: no regressions in 1196 dEQP/KHR
cases and 9 OpenCL CTS groups; v5's 15 was run through the reset and
long-job tests. 2-4 and 9-12 were not reproduced.

Developed with Claude (Anthropic) as coding assistant (investigation,
code, commit messages); I reviewed them and ran the tests.

---
Changes in v5:
- Patch 15: job_lock around the mask and the IRQ thread's unmask
  instead of a second mask write (Sashiko on v4). The hard IRQ
  handler still does not touch the GPU while it is suspended.
- Link to v4: https://patch.msgid.link/20261126-panfrost-long-jobs-v4-0-23579629ceca@gmail.com

Changes in v4:
- New patches 1, 14 and 15 (Sashiko on v3). Patch 2 clears
  reset.pending in runtime resume and leaves system sleep to patch 1.
- Shorter commit messages and comments; test results in 1, 6, 7, 14
  and 15.
- Renumbered: v3 1-12 are now 2-13, v3 13 and 14 are now 16 and 17.
- Rebased onto the current drm-misc-next.
- Link to v3: https://patch.msgid.link/20261113-panfrost-long-jobs-v3-0-80ae78d38f6e@gmail.com

Changes in v3:
- Patch 1: disable the reset work across system sleep (Sashiko).
- New patches 7, 10 and 11 (Sashiko); shorter messages and comments.
- Renumbered and rebased onto the current drm-misc-next.
- Link to v2: https://patch.msgid.link/20261112-panfrost-long-jobs-v2-0-a06830da3d99@gmail.com

Changes in v2:
- New patches 1-3, 7 and 8 for Sashiko's findings on v1.
- Patches 6, 10 and 11 reworked and v1 4/7 dropped after Sashiko's review.
- Renumbered and rebased onto the current drm-misc-next.
- Link to v1: https://lore.kernel.org/r/20261110-panfrost-long-jobs-v1-0-24508939ae8d@gmail.com

---
Arun Iyengar (17):
      drm/panfrost: Freeze the reset workqueue during system sleep
      drm/panfrost: Power the GPU up for a reset queued from the MMU code
      drm/panfrost: Refuse to sync the CPU caches of a heap BO
      drm/panfrost: Don't take a reference on a mapping that is being freed
      drm/panfrost: Don't WARN when a GEM mapping cannot get its pages
      drm/panfrost: Unwind a failed GPU mapping without dropping its pages
      drm/panfrost: Give back the pages of a heap chunk that failed to map
      drm/panfrost: Don't WARN for a heap folio a neighbouring chunk filled
      drm/panfrost: Don't signal a job cancelled from _NEXT at a reset as done
      drm/panfrost: Don't cancel a job that completed during a reset
      drm/panfrost: Drop the cycle counter only for a job that holds it
      drm/panfrost: Don't take a job that was never started for done
      drm/panfrost: Wait for the soft-stopped slots with the live slot status
      drm/panfrost: Keep the GPU powered in the job timeout handler
      drm/panfrost: Keep the job interrupts masked during a reset
      drm/panfrost: Soft-stop and resume a job that outlives the timeout
      drm/panfrost: Name the BOs around an unhandled page fault

 drivers/gpu/drm/panfrost/panfrost_device.c |   1 +
 drivers/gpu/drm/panfrost/panfrost_gem.c    |   3 +
 drivers/gpu/drm/panfrost/panfrost_job.c    | 259 ++++++++++++++++++++++-------
 drivers/gpu/drm/panfrost/panfrost_job.h    |   3 +
 drivers/gpu/drm/panfrost/panfrost_mmu.c    | 145 ++++++++++++++--
 5 files changed, 337 insertions(+), 74 deletions(-)
---
base-commit: 8a6e49c8557d3ba0fe4c7f1cb7f428289b13bfed
change-id: 20261110-panfrost-long-jobs-1643287a2ac1

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>


