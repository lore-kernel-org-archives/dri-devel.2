Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 917E6606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:37:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F0uhXbx7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DAFC010E0CD;
	Sat, 26 Dec 2026 15:37:14 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E489810E0CD
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 15:37:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D9F72600BF;
 Sat, 26 Dec 2026 15:37:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DFC31F000DA;
 Sat, 26 Dec 2026 15:37:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798299427;
 bh=C6q5kcg6KW3P2myDoWfL4mkRO6YVi4G80JPg9E9tbFw=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=F0uhXbx7geqPalF4E9Tr7LiNCEQeT4AtKrZ+/z0Ep9OzKQm7SwYF0LmKW4PCjSYFv
 ZwanOxdtLVrzSkeQ170zYwgdrkKv5NOt7g2q8tN6VImxwXz/PF0eJmOb/x2eBxldOq
 plfKHgNPRj3ER+/WP5mZASJzxa7ipp3/KAnsPtjl2dM1HgAjZu+wNR2CS7jleQtk+f
 NY1AW+wsEqZnytiWSr3PFlD0b2jnsGEeIq43Y4HIpqy9SFk1lnmA8temyBgCjONFGj
 pIxM+RanQoZLh0g9Iaqh2I3KxHpCgZ/Pwd9ty1QSa4QoGcjRgKXFvK3lPUJAM2Ahig
 UsWQqcyRgkE4Q==
Message-ID: <sashiko-outbox-289071@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] drm/exynos: Replace create_singlethread_workqueue
 with alloc_ordered_workqueue
To: "George Karagounis" <taterraster@gmail.com>,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261225164003.53845-2-mail@taterr.org>
References: <20261225164003.53845-1-mail@taterr.org>
 <20261225164003.53845-2-mail@taterr.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 15:37:07 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/exynos: Author and Signed-off-by email addresses do not
  match
--

commit 3305567c0c6c61956b7207d0cce3803eeddd9748
Author: George Karagounis <taterraster@gmail.com>

> drm/exynos: Replace create_singlethread_workqueue with alloc_ordered_work=
queue
>
> create_singlethread_workqueue() is deprecated. Replace it with
>
> alloc_ordered_workqueue().
>
> The g2d workqueue processes 2D command buffers submitted via
>
> userspace ioctls. It is not part of the memory reclaim path,
>
> so it does not require a rescuer thread. Use flags=3D0.
>
> Signed-off-by: George Karagounis <mail@taterr.org>

[Severity: High]
Should the Author email address (taterraster@gmail.com) and the
Signed-off-by email address (mail@taterr.org) match?

scripts/checkpatch.pl warns when the From/Author and Signed-off-by email
addresses differ.  Aligning the git author metadata (or adding a matching
From: header) with the Signed-off-by address would resolve this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225164003.5384=
5-1-mail@taterr.org?part=3D1
