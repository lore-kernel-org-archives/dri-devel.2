Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C5BA606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 10:34:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gNSCOjr/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AB4A810E813;
	Sun, 27 Dec 2026 10:34:04 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B1B3F10E813
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 10:33:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8929B6023D;
 Sun, 27 Dec 2026 10:33:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CCB71F000D9;
 Sun, 27 Dec 2026 10:33:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798367636;
 bh=SuR7Y3p8XQogPG3ELbgsqvqQ4MuBrZVYYVB3CAS3wxs=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=gNSCOjr/8LnRavgEVntjRbwKQL5Dvr7rpQsQT/nBYvut9KXebeA+uxygFvu8r4h2b
 ZNuSftuuYbSi4lyV39pOyDnBaDsq4aQMraBkKdCbSe5DIKtXvXcd6GGfeOSAPm5HUM
 555ln66+ia0Wjzk17/XnSxvhvEizo0j1WLD63RWrhH0DLcOvLKtiwZ5iw9FTXUwxY2
 t5pBZvFAU8c5HzqXJg/jk0WwH58M+JM+wMsZO4VGSS27nsclkICzfni8EcRLgbzlnZ
 l//8Q+svOOS3hZmvJhoOzu5iUCZnHUGceVG4fvQ3f33nbU7tGSRGBygXcUu37rawSL
 vehPW2I9iy6cg==
Message-ID: <sashiko-outbox-289535@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] drm/nouveau: Replace
 create_singlethread_workqueue with alloc_ordered_workqueue
To: "George Karagounis" <taterraster@gmail.com>,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261227102456.7865-2-mail@taterr.org>
References: <20261227102456.7865-1-mail@taterr.org>
 <20261227102456.7865-2-mail@taterr.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 10:33:55 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	T_PDS_OTHER_BAD_TLD autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/nouveau: commit Author and Signed-off-by email addresses
  mismatch
--

commit 9ab24615d4a5077578c199a1554b5c2a555f7512
Author: George Karagounis <taterraster@gmail.com>

> drm/nouveau: Replace create_singlethread_workqueue with alloc_ordered_wor=
kqueue
>
> create_singlethread_workqueue() is deprecated. Replace it with
> alloc_ordered_workqueue() in nvkm_disp_new_().
>
> create_singlethread_workqueue() passes WQ_MEM_RECLAIM, so keep it.
> disp->super.wq runs the display modeset supervisor handlers
> (nv50_disp_super(), gf119_disp_super(), gv100_disp_super()).
> nv50_disp_atomic_commit_core() waits for the core notifier, which
> hardware completes only after disp->super.work acknowledges the
> interrupt; out-fences are signalled afterwards in
> nv50_disp_atomic_commit_tail(). Reclaim or TTM eviction waiting on
> those fences must not starve this workqueue, so the rescuer is required.
>
> No functional change intended.
>
> Signed-off-by: George Karagounis <mail@taterr.org>

[Severity: High]
The Author header uses taterraster@gmail.com, while the Signed-off-by
trailer uses mail@taterr.org.  This email mismatch triggers a
checkpatch.pl warning; should the Author header and Signed-off-by tag use
the same email address?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227102456.7865=
-2-mail@taterr.org?part=3D1
