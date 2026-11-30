Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51335606A335
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 23:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHCI5grD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF09210F556;
	Mon, 30 Nov 2026 23:20:04 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 35DAB10F34A
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 23:19:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 28080611C9;
 Mon, 30 Nov 2026 23:19:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5296C1F00896;
 Mon, 30 Nov 2026 23:19:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796080796;
 bh=hPBoY1RQQPa9jxBM2o+tzW6HXJYWQgRB7ElWH8xeitU=;
 h=From:To:Cc:Subject:Date;
 b=aHCI5grDnQYStW2Az8El63f4/uyYmqlhsAQWdT8UT8nfAYZvviyb38xWWfsur+0Pa
 214Rs1eH1xBCpP432A8Hxn7k0Q0KIBvb3IhxfFq8NEcRHi/Ql6USLGbFOpViIHY/dx
 K+I0jeucWkN9t7j8sElrtyuc6RWb1O113AWV6ETpbYfYfjODpJYQhpUyaUJHKGAade
 28vLT57z9ngQrJs8jwVfTaxVvfIirPV7+pMHsbrw3n3rhY7CuTCQzsCGZ60kAKAAjP
 hi4By4cGWp3/AWpCpkytOqIcjwr+ksx7i/fbBSSnyhEpo0t4K/8yMGohu25A/tn/7M
 iS8CIM36TUu6A==
From: Danilo Krummrich <dakr@kernel.org>
To: dakr@kernel.org, aliceryhl@google.com, daniel.almeida@collabora.com,
 airlied@gmail.com, simona@ffwll.ch, lossin@kernel.org, gary@garyguo.net,
 ojeda@kernel.org, boqun@kernel.org, bjorn3_gh@protonmail.com,
 a.hindborg@kernel.org, tmgross@umich.edu, tamird@kernel.org,
 acourbot@nvidia.com, work@onurozkan.dev
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/3] drm/tyr: use pin-init self-referential support
Date: Tue,  1 Dec 2026 00:19:34 +0100
Message-ID: <20261130231950.955224-1-dakr@kernel.org>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series uses pin-init's self-referential support to replace Arcs for
resources whose lifetimes are bounded by their owners.

It also cleans up lifetime names and simplifies firmware loading cleanup with
ScopeGuard.

Changes in v2:
- Use generic names for covariant lifetime parameters and resource names
  for invariant ones.
- Include VmAsData, GpuVmData, the VM operation types and PtUpdateContext
  in the lifetime cleanup.
- Drop the pin-init lint suppression patch and temporarily allow
  clippy::multiple_bound_locations in Tyr instead.

Danilo Krummrich (3):
  drm/tyr: clarify resource lifetime names
  drm/tyr: use pin-init self-referential support
  drm/tyr: use ScopeGuard for firmware loading cleanup

 drivers/gpu/drm/tyr/driver.rs            |  38 +++--
 drivers/gpu/drm/tyr/fw.rs                | 151 +++++++++----------
 drivers/gpu/drm/tyr/gem.rs               |  15 +-
 drivers/gpu/drm/tyr/mmu.rs               |  56 ++++----
 drivers/gpu/drm/tyr/mmu/address_space.rs |  54 +++----
 drivers/gpu/drm/tyr/tyr.rs               |   5 +
 drivers/gpu/drm/tyr/vm.rs                | 175 +++++++++++------------
 7 files changed, 247 insertions(+), 247 deletions(-)


base-commit: abfb640b2374e26de8ff81d488c39d8254db538e
-- 
2.56.1

