Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE95C606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 01:47:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nsn/hMkb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 393EC10E4CB;
	Thu, 24 Dec 2026 01:47:09 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0BC6D10E4CB
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 01:47:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AAA5540520;
 Thu, 24 Dec 2026 01:47:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79DC91F000D9;
 Thu, 24 Dec 2026 01:47:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798076822;
 bh=XpNAXPDlSl0DsG9Dt2V8W5ETugC6NjIOIuQM1PAXMXs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=nsn/hMkb0kABnt3sbGrcQgXiyIR9ZpwljImEHHmPS4lZ02fzppGwUduucnkAZSq5u
 Ko0nGPk8fP4eLE6LHy5f9ZSYFRzTAyOhpW6/7LZQw9BaPBsJL/FOu4M+nUUSNPe9uG
 6mQ+Uy+ySxfpdYFGR0fm5lAHpFIdmTI2M9D9IaMQbQzJKzRHbLHpQFLmBUgbdRs8+o
 j6mhQ6gDCfJQ5a7BoZvEdLvJ3yl8p4fkKPjDw761JhIcyAU2gnuvkgSa1KY8ur+dE+
 tJum5NyuYpHb4SpKMZ0xVH2xDCIwD2ca3XJBbemPKYdjsdfzmQ8zQEOO+qAPrnMl3j
 akme5k3NBt3xg==
Message-ID: <sashiko-outbox-286736@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/atomic-helper: Cache CRTC active state before
 signaling hw_done
To: "Munique Feitoza" <muniquefeitoz4@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261224013333.136410-1-muniquefeitoz4@gmail.com>
References: <20261224013333.136410-1-muniquefeitoz4@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 01:47:02 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/atomic-helper: missing Fixes trailer on wait_for_vblanks()
  UAF fix
--

commit 578a271aa26913a2cf9648ff0f2fef07af1c2288
Author: Munique Feitoza <muniquefeitoz4@gmail.com>

> drm/atomic-helper: Cache CRTC active state before signaling hw_done
>
> drm_atomic_helper_commit_tail() and drm_atomic_helper_commit_tail_rpm()
> (as well as tegra_atomic_commit_tail()) call
> drm_atomic_helper_wait_for_vblanks() after drm_atomic_helper_commit_hw_do=
ne().
>
> Once hw_done (and flip_done) is signaled, a concurrent commit can complete
> drm_crtc_commit_wait(), tear down its old_crtc_state (which is this
> commit's new_crtc_state), and free it while drm_atomic_helper_wait_for_vb=
lanks()
> is still dereferencing new_crtc_state->active.
>
> Cache new_crtc_state->active in state->crtcs[i].active inside
> drm_atomic_helper_commit_hw_done() before signaling hw_done, and read it
> from there in drm_atomic_helper_wait_for_vblanks() using
> for_each_old_crtc_in_state().
>
> Tested with DRM KUnit (667/667 passed) and the syzbot reproducer under
> KASAN with VKMS and fbdev emulation in QEMU/KVM (zero errors).
>
> Reported-by: syzbot+0f999d26a4fd79c3a23b@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D0f999d26a4fd79c3a23b
> Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>

[Severity: Low]
This fixes a use-after-free in drm_atomic_helper_wait_for_vblanks()
introduced when nonblocking commit support added the post-hw_done vblank
wait.  Should this include:

  Fixes: 9f2a7950e77a ("drm/atomic-helper: nonblocking commit support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224013333.1364=
10-1-muniquefeitoz4@gmail.com?part=3D1
