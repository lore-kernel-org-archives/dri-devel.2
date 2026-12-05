Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CDC3606A322
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 00:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OOugt+oO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 98BD610E027;
	Sat,  5 Dec 2026 00:34:09 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AF09C10E027
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 00:34:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4EDFB40261;
 Sat,  5 Dec 2026 00:34:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BD611F0092B;
 Sat,  5 Dec 2026 00:33:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796430843;
 bh=q3jqYrktTcXw/j/V7ELZwv/+klstuJd35pMq6ltjdFg=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=OOugt+oODT/06V8F09LEcwAdSppOyKPCtduC2JPT+htBs3WMUxeZs1uS1TDHBIKI8
 M2qA+Yq99DmMnrjXoWf/5fG1JOiD2WakB2M1olqzfEPHedaVbOqtgBjRy/RA7f8mHI
 7RuiTNWxTHMFFvN1xR7FeHfDL1vMO5pUsFCJqmDLnWtIIIH2Uv9JgeANO2xHWeRE0o
 XylB1jJul4DANhtpY92b88ani5PjctfUI5ci/AepfLUKpGXIpwGzeVTN8qvdTqNc2u
 S9deOERpt88AGHGvLC6RFpjSMM9ffDGImV0RWuDQ+gu8xdVrgb5+hxZt+Fq19lFXDU
 f6LgNTWm1Nvag==
From: Danilo Krummrich <dakr@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: aliceryhl@google.com, daniel.almeida@collabora.com, airlied@gmail.com,
 simona@ffwll.ch, lossin@kernel.org, gary@garyguo.net, ojeda@kernel.org,
 boqun@kernel.org, bjorn3_gh@protonmail.com, a.hindborg@kernel.org,
 tmgross@umich.edu, tamird@kernel.org, acourbot@nvidia.com,
 work@onurozkan.dev, dri-devel@lists.freedesktop.org,
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] drm/tyr: use pin-init self-referential support
Date: Sat,  5 Dec 2026 01:33:57 +0100
Message-ID: <20261205003357.3793892-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130231950.955224-1-dakr@kernel.org>
References: <20261130231950.955224-1-dakr@kernel.org>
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

On Tue,  1 Dec 2026 00:19:34 +0100, Danilo Krummrich wrote:
> [PATCH v2 0/3] drm/tyr: use pin-init self-referential support

Applied, thanks!

  Branch: drm-rust-next
  Tree:   https://gitlab.freedesktop.org/drm/rust/kernel.git

[1/3] drm/tyr: clarify resource lifetime names
      commit: 51932b07e8b7
[2/3] drm/tyr: use pin-init self-referential support
      commit: 7285598a80e5
[3/3] drm/tyr: use ScopeGuard for firmware loading cleanup
      commit: 8229b49c97bb

The patches will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patches are queued up for the upcoming merge window for the next major
kernel release.
