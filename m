Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86CFF606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 19:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4HlY3Ko
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E838A10EC8C;
	Tue, 15 Dec 2026 19:32:53 +0000 (UTC)
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com
 [209.85.221.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3590010EC8C
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 19:32:48 +0000 (UTC)
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-490d59c3f0aso658285f8f.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797363166; x=1797967966; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=55iC76Nfp6chw6BXog5Wuy+/h/Mtc0ezkjPIHtwm/vc=;
 b=N4HlY3KosUd8xpAZtaQls8/wQt7lPfP7BwB6mWtsGfpFi1/VHZqCd0f1G7vwUCuxS/
 v+N1tassFJmvfYn5woSfz/G6P6OH1HgIKtXr9PEDENTd6xM1cQZfqxWdMYQ6PZNuuk09
 CUDcvIBA0RmwY/4SbqH3eLNhpvpydw4kys53wANRbcCWB3LGU5/48241sKoQR2SONpBR
 n5LC7CqG4UyST3Fdzkf3uoBjL1UpIIDxMDByLTsb1+SbhZeIDP5QLjngOnqLo9PRgLpn
 3LDDJtILQTFUMn64ZFWDt7c+Pwh2y//JxmSMBLDcmLjwzna38QinIeNhcEP09EwhebeK
 +eEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363166; x=1797967966;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=55iC76Nfp6chw6BXog5Wuy+/h/Mtc0ezkjPIHtwm/vc=;
 b=zfwzska9Jp8clTIx53Hmz6DAvv4UlgLH78YDgjMf0eIYQ+7jT6Jdqn5QofE+xI3hsb
 7QAvUJ5NZ1nps8g16Joc6UJJ/VywrbPhMY7SlDdb+oypshQKcBqIYMMR/kTRu1q2+Qw+
 awD8iUfffZk5s2RD0w5hEARvPM4/rxWuop0XrRmdRwCPSapjgGfDtVJZsjbofLFCzNKC
 rQxXShQGr5QEVbIAOx9UYqh8c7vuTtCvtRv0Kg9zab6e0ui+aSU0WCMKgD3udgxwPmdh
 TWOo67bSQTvHEq1Y4KTIwUKy+jjvAPSF1seawBLHKwRFtB5zH2knDjw2/3mYKsAwR7nu
 uQRA==
X-Gm-Message-State: AB4q+uGBLf8UXYVhyBKudWqA/5k9a/mak/Z9AaRuZ9T+dVAUUylbA6QI
 nWF9UwcFWrgXyfHS+CsPS1MT6FkeEKBhtWWfyJcLoTG3XByQi+yCo8f7
X-Gm-Gg: AZFdTZfP/LiF2czKef91pqNH2KUB4P4qSxvxnJL9eoh6jUZTwiATot9YisZLsTpZetw
 PD5doRJZ2+JoJFABm+baI1HOfo5TZo4ed5dvYMjj1cEvkX5AdFTfiz8w1QtFkostB6A+xhCSjMZ
 o/MmMW5whacW31Hs546sSPSsakh2cW8yinw0i8HNih0i5wGN+fg21s4gswTkg5SkmlhfnGvd+gf
 Y5o/TKDx9r24W9HmQUP2rW0WFJc0e3/FT08dbzCNCteV0mRkFGma4p3DHzVIWS2DpmKuVAPtrRX
 MILiETIvloV+RkBRiyurStEOdi5oTLeZ1iK/+wlFHUpEdP8KKqyKyDAi0tA/m23yvBICBSy4sgR
 jScvLuhuW/6+xLc3SUS++kR7pnfp/T6fCqsGHx75ZrB9AQ51uPJFn6+KFTAhIluE9a3oeq3ieTJ
 Wkmt/xoHfThBY5mdpSD1JSEQUwhPxnAftlzwHcjUdHffulE3X0YAug7K1b3xpZOjR1eNW95NfTl
 wcJeSq9GFDfDtt/5AJazh+1esRDwE4gVjf4mIQeiayVFP9mHyZb26VJk/EmlW014FWGAvPurdVo
 CRgy4FOsHMaY5qGYQn1LMeFAMCEUcNT927ORkFFJWRyTN5oBIGSCrkI55kbuzsz/ZQ==
X-Received: by 2002:a05:6000:27c5:20b0:4e5:5137:a642 with SMTP id
 ffacd0b85a97d-4ea5bb7e173mr444594f8f.12.1797363166344; 
 Tue, 15 Dec 2026 11:32:46 -0800 (PST)
Received: from alienfox ([87.201.31.233]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5be5d4cdsm424652f8f.31.2026.12.15.11.32.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 11:32:46 -0800 (PST)
From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org, Lyude Paul <lyude@redhat.com>,
 Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Mary Guillemard <mary@mary.zone>,
 nouveau@lists.freedesktop.org,
 Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
Subject: [PATCH v2 0/3] drm/nouveau: BAR2 sparse VMM and Hopper+ UFLUSH fixes
Date: Tue, 15 Dec 2026 23:32:24 +0400
Message-ID: <20261215193227.60877-1-mohamedahmedegypt2001@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series addresses some BAR2 issues exposed on GSP-RM GPUs,
including follow-up fallout from making the BAR2 io_mapping
write-combining:

1. Sparsify BAR2 VMM PTEs on GM200+ MMUs and keep unmapped BAR2 PTEs
   sparse rather than invalid. Now that BAR2 is WC instead of UC-, CPU
   prefetching during FBSR suspend can cross page boundaries into
   unmapped BAR2 pages and trigger GPU-wide MMU faults.

2. Implement XAL_EP UFLUSH for Hopper+ as legacy NV_PFLUSH does not exist
   anymore. This is important as r535_bar_flush() falls back to the
   hardware flush path while BAR2 is disabled during resume.

3. Issue mb() before the WC bar->flushBAR2 read in r535_bar_flush().
   Callers only issue wmb(), which does not prevent a subsequent WC load
   to a different address from issuing ahead of prior WC BAR2 writes.

Changes in v2:
- Patch 1: Use 12-char commit SHA for 4ffab70118f8 and set
  vmm->bootstrapped before nvkm_vmm_boot_ptes() so a 32-bit atomic iomap
  rollback cannot write invalid PTEs.
- Patch 2: Split out check_completed_token() using <nvhw/drf.h> and drop
  bar->lock in gh100_bar_flush() since each thread gets its own hardware
  token.
- Patch 3: New patch ordering WC BAR2 writes ahead of the flush read in
  r535_bar_flush().

v1: https://lore.kernel.org/all/20261214222318.17420-1-mohamedahmedegypt2001@gmail.com/

Mohamed Ahmed (3):
  drm/nouveau/mmu: sparsify bootstrapped BAR2 VMM
  drm/nouveau/bar: implement XAL_EP UFLUSH for Hopper and Blackwell
  drm/nouveau/bar: order BAR2 WC writes before the GSP-RM flush read

 .../include/nvhw/ref/gh100/pri_nv_xal_ep.h    |  9 +++
 .../gpu/drm/nouveau/include/nvkm/subdev/bar.h |  2 +
 .../gpu/drm/nouveau/nvkm/engine/device/base.c | 16 ++---
 .../gpu/drm/nouveau/nvkm/subdev/bar/Kbuild    |  1 +
 .../gpu/drm/nouveau/nvkm/subdev/bar/gh100.c   | 64 +++++++++++++++++++
 .../gpu/drm/nouveau/nvkm/subdev/bar/priv.h    |  1 +
 .../drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c | 12 +++-
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c | 16 ++++-
 8 files changed, 108 insertions(+), 13 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c

-- 
2.56.1

