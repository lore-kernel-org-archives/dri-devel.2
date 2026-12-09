Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08935606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 21:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H9O1ZDfc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 738541126EA;
	Wed,  9 Dec 2026 21:35:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 24A1B10ECBA
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 21:35:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AFEEF4499F;
 Wed,  9 Dec 2026 21:35:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F2D31F00A07;
 Wed,  9 Dec 2026 21:35:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796852115;
 bh=oW+ZUjV03JGvOEROxBjvDjhIy3i+r5vwnWMwReUkw1o=;
 h=Subject:From:In-Reply-To:Date:Cc:References:To;
 b=H9O1ZDfculYUkdj1cx/rqllR6fbbCvhntbQbjnbHJEmu9kyQ8X74QoSy8HH9BkHRY
 Ehr7HkC5xxmPTGXT6DVx0k0snAMa9ffswIhX1ApQQpFHwqAJKS6qho7KvUj65k2+hm
 /V0OK5pYdD+l3jmJnwg/aSQcKBbHOuP3ebfok4fU4ATFdn2Ls2Ap0o24eM0H3J/v/6
 At6lc4nmicS0O+dU4mlUFANfkIArxOJYT5CatdFw/OSzcxDx5sNM4oMZS+G5DLolRp
 q3CVV/Nd4d2fy11vW8PBFTrJjCg68vXyaw3K87jqGSs7WuAgfgYQIKeZvEHPvaGSGX
 vw9x/YqQUAjvw==
Received: from smtpclient.apple (localhost [127.0.0.1])
 by Daniels-MacBook-Air-2.local (Postfix) with ESMTP id 83A7D69855D7;
 Wed,  9 Dec 2026 18:35:13 -0300 (-03)
Content-Type: text/plain;
	charset=us-ascii
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2 1/2] drm/tyr: get preallocated gpuva before mapping
 starts
From: Daniel Almeida <daniel.almeida@kernel.org>
In-Reply-To: <20261207-b4-mark_failed-v2-1-ff64d4da1553@collabora.com>
Date: Wed, 9 Dec 2026 18:35:03 -0300
Cc: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org, sunke@kylinos.cn, alvin.sun@linux.dev
Content-Transfer-Encoding: 7bit
Message-Id: <9348E871-4458-44AD-9BF0-70CEFCEA583F@kernel.org>
References: <20261207-b4-mark_failed-v2-0-ff64d4da1553@collabora.com>
 <20261207-b4-mark_failed-v2-1-ff64d4da1553@collabora.com>
To: Deborah Brouwer <deborah.brouwer@collabora.com>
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
