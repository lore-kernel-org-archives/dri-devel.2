Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD7BD606A684
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NDaDB5gn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3379510E878;
	Thu, 10 Dec 2026 15:59:27 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C02610E878
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:59:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A3547441D0;
 Thu, 10 Dec 2026 15:59:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 594471F00936;
 Thu, 10 Dec 2026 15:59:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796918360;
 bh=oW+ZUjV03JGvOEROxBjvDjhIy3i+r5vwnWMwReUkw1o=;
 h=Subject:From:In-Reply-To:Date:Cc:References:To;
 b=NDaDB5gnbIZY+mswty7mf3jSXUQtKyZpflHYX7TJqu9Ps0v9hS3Smj0DdAG33Dgy3
 Wjig9M+K58eneSG5TtuEbJMRnIWmS+556VYGgGrTmEUOTcwb4CpZ3DNewepzLWHewW
 9eMV9F5GopBHWR+WFGAmpQLyCEEfsIiaQlvL3oWjjCDxXgTFdv5yR9Oy/vreKDofK/
 8kjBwPY9VwhWx93oVyKXdq1FzhaAxwTDeQrrJTFDsUUFpKF31WyXte/AP0D2M1R8g+
 usXg1angLKoMcwtWwVefr6v16TZZfB9IZux5MVh6w99S88C9SrCzNwITpB+CirBGTn
 fxobnC6icBxyg==
Received: from smtpclient.apple (localhost [127.0.0.1])
 by Daniels-MacBook-Air-2.local (Postfix) with ESMTP id DE2FC69A0458;
 Thu, 10 Dec 2026 12:59:17 -0300 (-03)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] rust: drm: expose pinned registration data
From: Daniel Almeida <daniel.almeida@kernel.org>
In-Reply-To: <20261209161032.1613851-1-dakr@kernel.org>
Date: Thu, 10 Dec 2026 12:59:07 -0300
Cc: aliceryhl@google.com, airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org,
 boqun@kernel.org, gary@garyguo.net, bjorn3_gh@protonmail.com,
 lossin@kernel.org, a.hindborg@kernel.org, tmgross@umich.edu,
 tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev,
 alvin.sun@linux.dev, nova-gpu@lists.linux.dev,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 rust-for-linux@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <257C3E28-E247-4E66-AD03-81F4D7990561@kernel.org>
References: <20261209161032.1613851-1-dakr@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
