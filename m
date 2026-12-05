Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B9C0606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 17:16:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hz3a3JvD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1BDF689067;
	Sat,  5 Dec 2026 17:16:47 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DEC8F10E1B9
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 17:16:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 13B9E60D60;
 Sat,  5 Dec 2026 17:16:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76E451F0092B;
 Sat,  5 Dec 2026 17:16:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796490999;
 bh=paEK3hxY1hEGH8Pks6fivqIgxE3ttPTi7QPkI0rg1WQ=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=Hz3a3JvD6Fwt9bXwY5z6l8/Bmm5QVEYIj99N8zJID3BjGhE4hTLxdYLppYbSsH59A
 CHH5vuNQrQ7qF4n5pQLFKlLN8q/ctF9ThS0xvCoOL8qpQab0qaB+cHXMQzWzE+TYkX
 hW1SrlW8O3PK0D+oXjIlFlzHbY+1t08a0+yrjsRjFayi3nabextC9biNtPghGfXv64
 AYci2SklXnDLifHBw/8PbEai1mXIM+MjsLcPsgDhzCv3lzFCZrTyTYU/kKIoiVjT2r
 98rgHq/REAIWqEw+85XeDArz9a9ZB8vn+k4HDYZ8LC0rD2D68A0/mS306e9sFVEV3n
 xKOG1GZsiNHcw==
From: Danilo Krummrich <dakr@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: acourbot@nvidia.com, nova-gpu@lists.linux.dev,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] gpu: nova-core: mm: document fence signalling lock
 dependencies
Date: Sat,  5 Dec 2026 18:16:36 +0100
Message-ID: <20261205171636.4040557-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203215019.2870117-1-dakr@kernel.org>
References: <20261203215019.2870117-1-dakr@kernel.org>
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu,  3 Dec 2026 22:50:02 +0100, Danilo Krummrich wrote:
> [PATCH 1/2] gpu: nova-core: mm: document fence signalling lock dependencies

Applied, thanks!

  Branch: drm-rust-next
  Tree:   https://gitlab.freedesktop.org/drm/rust/kernel.git

[1/2] gpu: nova-core: mm: document fence signalling lock dependencies
      commit: d3dfbaa8e747
[2/2] gpu: nova-core: mm: move TLB register access behind the mutex
      commit: 113a13cae8c3

The patches will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patches are queued up for the upcoming merge window for the next major
kernel release.
