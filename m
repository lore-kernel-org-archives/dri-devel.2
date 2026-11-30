Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34BAC606A329
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 16:31:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bAuupd94
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9402D10F25D;
	Mon, 30 Nov 2026 16:31:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5F65710F25D
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 16:31:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 398D540DD1;
 Mon, 30 Nov 2026 16:31:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6589D1F00896;
 Mon, 30 Nov 2026 16:31:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796056287;
 bh=aGP82qnTeIyCkes4by16/SHhblSuny5E/SnhzohyBIU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=bAuupd94B0zhMvqlwI3goDIlYJWsr8jneonC/bIunAi8o/BIdRoTEpzVHKpP8/rkB
 Oxkx9RGWJbvQMO/4vJooLwwlifLJHLhKYvbHqOPbT2gvit5lnasFGakUG0xA3zFrh4
 83UiZYSHkByztdQNwSYUkmev7q5Wr2PN9zYs2HxcFjgFh+3s2ILmisrn+iKHQTW4mK
 YcP99g6AY/xpGspLIug3GnM8cKjLlc7k8NB7TTMUDF9GqWF3cQCzraHwEpzwoY+52b
 qnp1ygxf7kdXk60d/eLIMu+q1BIc0Iwx20EUXIpAZ/14nqJ8bDTXoPPY/Tb0HP1hiE
 YdXUtHgrY/R2w==
From: Danilo Krummrich <dakr@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: acourbot@nvidia.com, aliceryhl@google.com, airlied@gmail.com,
 simona@ffwll.ch, lossin@kernel.org, gary@garyguo.net,
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] gpu: nova-core: minor NovaCoreApi cleanup
Date: Mon, 30 Nov 2026 17:31:22 +0100
Message-ID: <20261130163122.603740-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261111161935.750047-1-dakr@kernel.org>
References: <20261111161935.750047-1-dakr@kernel.org>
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

On Wed, 11 Nov 2026 17:19:02 +0100, Danilo Krummrich wrote:
> [PATCH v2 1/2] gpu: nova-core: minor NovaCoreApi cleanup

Applied, thanks!

  Branch: drm-rust-next
  Tree:   https://gitlab.freedesktop.org/drm/rust/kernel.git

[1/2] gpu: nova-core: minor NovaCoreApi cleanup
      commit: 304a8a570af6
[2/2] gpu: nova-core: use pin-init self-referential support
      commit: e55a991e09e3

      [ Expand the commit message to explain lifetime variance constraints.
        - Danilo ]

The patches will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patches are queued up for the upcoming merge window for the next major
kernel release.
