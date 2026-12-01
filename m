Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51046606A320
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 19:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LVKiSKMo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B49E810E90D;
	Tue,  1 Dec 2026 19:20:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8732C10E90D
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 19:19:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 12D3D402AE;
 Tue,  1 Dec 2026 19:19:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C56291F000C1;
 Tue,  1 Dec 2026 19:19:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796152797;
 bh=FDMyzBPw6Z6tSyOxXANXQlQh3k5S0mO+rwUAmjyx5mQ=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=LVKiSKMoAuj8onxaRLG7Dr1qBjT60jDlexsX1fINdlMsu7iBen7x4tcNuZ/iv1ykp
 n82DcbOEEWTY0TJVh6FTuCsfw424xNn9yo5SlpXdIUC9yFTAUW0IhxUKNaNLdZu8lZ
 UJMHUiwem/VNTFgRbj/2B/NEt0se5XJ5ibvOub/swbRPjMUpCTalWox2NFdEoAcB5j
 rMNeGF1Sel3hWQm0omyloETu3SUSwZpth3QVkdOTOrlrJh8Hyf95mFn9OOWQDbxlca
 GBU0nZFbsx5usumurVN8DQ0Pg7AlhSzLHYDc7g+aT4cmjH0VKTQYgNvfB1ljlTTnlU
 FV4FF4vSK2xAQ==
From: Danilo Krummrich <dakr@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: acourbot@nvidia.com, aliceryhl@google.com, airlied@gmail.com,
 simona@ffwll.ch, lossin@kernel.org, gary@garyguo.net, ecourtney@nvidia.com,
 jhubbard@nvidia.com, nova-gpu@lists.linux.dev,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] gpu: nova-core: prepare GpuMm for shared access
Date: Tue,  1 Dec 2026 20:19:52 +0100
Message-ID: <20261201191952.1452375-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126213652.3716162-1-dakr@kernel.org>
References: <20261126213652.3716162-1-dakr@kernel.org>
X-Patch-Reply: applied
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 26 Nov 2026 22:36:01 +0100, Danilo Krummrich wrote:
> [PATCH 0/4] gpu: nova-core: prepare GpuMm for shared access

Applied, thanks!

  Branch: drm-rust-next
  Tree:   https://gitlab.freedesktop.org/drm/rust/kernel.git

[1/4] gpu: nova-core: mm: serialize PRAMIN access
      commit: 7ababc20f587

      [ Update the PRAMIN comments to refer to lock release and explain the
        rationale behind the existing restriction on reclaimable allocations.
        - Danilo ]

[2/4] gpu: nova-core: mm: use shared references to GpuMm
      commit: e12d79a3482e
[3/4] gpu: nova-core: mm: initialize GpuMm in place
      commit: 6065956b4e47
[4/4] gpu: nova-core: mm: remove SharedPramin
      commit: 73a8f8366b23

The patches will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patches are queued up for the upcoming merge window for the next major
kernel release.
