Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E4F5606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 06:34:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=onurozkan.dev header.i=@onurozkan.dev header.a=rsa-sha256 header.s=protonmail2 header.b=NM/Z0RwM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A0C0010E0BD;
	Sat, 12 Dec 2026 06:34:51 +0000 (UTC)
Received: from mail-106111.protonmail.ch (mail-106111.protonmail.ch
 [79.135.106.111])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2824C10E0BD
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 06:34:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=onurozkan.dev;
 s=protonmail2; t=1797057283; x=1797316483;
 bh=S8sBE+Huezrw5LMrWtC19SoPd86fzSBlDZ7jrlgYtOI=;
 h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=NM/Z0RwMnZsKe/ucDIUO/w/aqkEZ1nE2cQ4w7KjCYTnTTcBgWT7E4Ap+NoY5Q6zZi
 q1xrSIRkFLEqHKICPOQIQnSd4dhqAZLFFvtvaLY5sGRPx/SUya8Ko62apJc//CD1lp
 q1YYMeNvzzADwCsF8MRXvZ5gbG+PxKYm0vJ1jfDI61OoZR8FQxLiYdUisDYW2F2UtR
 4SxKkn93eB8tfoXxJFuyIAa38pm/KJaMQLaBf9xsSEHhV1XUM/L53s21Qe5wCJNAmu
 lc73HREnXWUJUlVZGvlVFCgUhBeWq4wX2G0a07W6gn9UStU19KubqDPfi5hB35h4Ty
 lY4eqYV58M7ag==
X-Pm-Submission-Id: 4jmc9l2NZqz1DDLH
From: =?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>
To: linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
 dri-devel@lists.freedesktop.org
Cc: dakr@kernel.org, aliceryhl@google.com, daniel.almeida@collabora.com,
 airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org, boqun@kernel.org,
 gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org,
 a.hindborg@kernel.org, tmgross@umich.edu, boris.brezillon@collabora.com,
 =?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>
Subject: [PATCH v10 0/2] drm/tyr: GPU reset infrastructure
Date: Sat, 12 Dec 2026 09:33:30 +0300
Message-ID: <cover.1797054767.git.work@onurozkan.dev>
X-Mailer: git-send-email 2.51.2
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for scheduling GPU resets on a dedicated workqueue. Track
the reset state to avoid queueing another reset while one is already
pending or in progress.

Use an SRCU based gate with mutex-protected reader admission to block
hardware accesses while reset work runs and wait for current users
before resetting.

Stop new reset requests during teardown and drain any queued or running
reset work before releasing the device resources.

This is the initial reset infrastructure only. It is not wired to a reset
source yet as those will follow in separate work.

Based on drm-rust-next commit dafa9218c3bf ("drm/tyr: reject firmware
sections with oversized data"), with workqueue v5 [1] and clock
typestate v7 [2] applied.

Changes since v9:
- Adapt the reset work item to the ScopedWork API in workqueue v5 [1].
- Adapt MMIO gating to the pinned firmware and MMU layout.
- Use the Clk<Enabled> conversion from clock typestate v7 which disables
  and unprepares clocks on probe failure.

v9: https://lore.kernel.org/r/20261122-tyr-reset-impl-v9-0-ed42d8f513ec@onurozkan.dev/
[1] https://lore.kernel.org/r/20261211-rust-workqueue-v5-0-c9f03cb01d5b@google.com/
[2] https://lore.kernel.org/r/20261209-clk-type-state-v7-0-98ad23e9dc4d@collabora.com/

Onur Özkan (2):
  drm/tyr: add GPU reset infrastructure
  drm/tyr: put iomem behind the hardware gate

 drivers/gpu/drm/tyr/driver.rs            |  70 +++----
 drivers/gpu/drm/tyr/fw.rs                |  20 +-
 drivers/gpu/drm/tyr/mmu.rs               |   6 +-
 drivers/gpu/drm/tyr/mmu/address_space.rs |  93 +++++----
 drivers/gpu/drm/tyr/reset.rs             | 242 +++++++++++++++++++++++
 drivers/gpu/drm/tyr/reset/hw_gate.rs     | 106 ++++++++++
 drivers/gpu/drm/tyr/tyr.rs               |   1 +
 7 files changed, 448 insertions(+), 90 deletions(-)
 create mode 100644 drivers/gpu/drm/tyr/reset.rs
 create mode 100644 drivers/gpu/drm/tyr/reset/hw_gate.rs


base-commit: 3eaaee951e45f1d0c3027c59393a9e44748bba6b
base-tree: https://github.com/onur-ozkan/linux.git tyr/reset-impl
change-id: 20260813-tyr-reset-impl-93e951f996b4
-- 
2.51.2
