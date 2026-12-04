Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE6B5606A32D
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 17:45:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NzRGpsVV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6187F1130AC;
	Fri,  4 Dec 2026 17:45:22 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8F5AE1130AC
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 17:45:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BEC6F61406;
 Fri,  4 Dec 2026 17:45:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B47231F0093B;
 Fri,  4 Dec 2026 17:45:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796406315;
 bh=gE+eiW7miPUaE/VN672cVOznyDXp1y0HkR4/quM21yg=;
 h=Date:Subject:Cc:To:From:References:In-Reply-To;
 b=NzRGpsVV1w9Oj1myHOh+xxQzLD99nWTKo1myoHh2DPUFRWpjX5Zg6Tqy1hR446pHt
 BvmofMSDkpmuu24yrAq6NCtIWeMLdeXvd2l2+E4DdQvCg9FqvaHB7zNgql07Mgvxrw
 JjLurBuAwOMZEew4699pNS2uC50Fh3ScnNpuQcwx7YWrZFudJDQKXVXppWBM7cNvwT
 7zjllqlpxcQ5/dyXNcGODGyU9E8LPLwFADMGyV748GAHGTyYhUOgHLp4q6FdxuLHUe
 hoYItl3YJ92kM6MXpv5hOOmZwd+xcvIaG40K9z70froYKc5s/S2n8Et86C0TEOtkZf
 YVdxczwt27vcg==
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 18:45:11 +0100
Message-Id: <DNC4W2KYFG3Z.88YJ1SFR43S2@kernel.org>
Subject: Re: [PATCH] rust: gpu: buddy: tie allocations to the allocator
 lifetime
Cc: <nova-gpu@lists.linux.dev>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>
To: <acourbot@nvidia.com>, <aliceryhl@google.com>, <airlied@gmail.com>,
 <simona@ffwll.ch>, <lossin@kernel.org>, <gary@garyguo.net>,
 <ecourtney@nvidia.com>, <jhubbard@nvidia.com>, <matthew.auld@intel.com>,
 <arunpravin.paneerselvam@amd.com>, <joelagnelf@nvidia.com>
From: "Danilo Krummrich" <dakr@kernel.org>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
References: <20261126221108.3768637-1-dakr@kernel.org>
In-Reply-To: <20261126221108.3768637-1-dakr@kernel.org>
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
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Nov 26, 2026 at 11:11 PM CET, Danilo Krummrich wrote:
> Let the allocator's lifetime constrain the lifetime of its allocations,
> rather than having allocations keep the allocator alive through
> reference counting.

While this is accurate (and I hate to have it backwards), after doing some
investigation, there can be a real implementation cost of adding this lifet=
ime.

Given that this is self-contained though, I think it is better to keep it a=
s-is;
the practical benefits are minor.
