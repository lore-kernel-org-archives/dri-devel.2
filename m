Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA26606A691
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 20:50:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SCr6y9lV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 047AF10EC6D;
	Wed,  9 Dec 2026 20:50:26 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6FB5610EC6D
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 20:50:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0501540C25;
 Wed,  9 Dec 2026 20:50:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6DF91F00A07;
 Wed,  9 Dec 2026 20:50:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796849419;
 bh=QcjKLubVaznqcfKullK8v05yt3iReg5/3YgtqwvYd7s=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=SCr6y9lV1GNTu3UGlIdKlHTRKjbcNOyRXESMQK5AtN170JqUIkScDhdLiUkfqSnos
 bibAObXshN0vz59J+4iWFVVZhyBWwn8BlEzS0cv2p0NKUF0ZKMjCh70XoSgOEfmzNW
 nYYwVCvB5ZErwsrzHxDFcO6ptD3NTWKN9kkydZwuD7ObbuXfm2yRCYDOvRhgIoHCMK
 Qg/cb5AeqwTkZwfIX8voF62fe7z/CgWOh2+OS6ZQdwROsjJeRy1XCJrWly/w65fiLZ
 BEdp1kzTkJqhc7gTiOxNA6I9iiYOvl60yNyCXRHN2aH5LDtX42tvIgB8fui0bZQpfj
 Smf3nBv8os3tQ==
Message-ID: <sashiko-outbox-259667@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/meson: encoder_dsi: assign priv before
 drm_bridge_add()
To: "Yuanfu Xie" <yuanfuxie@stu.pku.edu.cn>, dri-devel@lists.freedesktop.org,
 linux-amlogic@lists.infradead.org
Cc: neil.armstrong@linaro.org
In-Reply-To: <00E1E4CD-DCDD-4193-B9EB-6EB3231FA5F1@stu.pku.edu.cn>
References: <00E1E4CD-DCDD-4193-B9EB-6EB3231FA5F1@stu.pku.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 20:50:19 +0000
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
- [Low] drm/meson: inappropriate Cc: stable tag for unreachable probe
  race
--

commit f9c0da6fcd02b08d2d3ca6efdc6bc11b17f53232
Author: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

> drm/meson: encoder_dsi: assign priv before drm_bridge_add()
>
> meson_encoder_dsi_probe() publishes the DSI bridge before storing the
> driver private data: drm_bridge_add() runs at
> drivers/gpu/drm/meson/meson_encoder_dsi.c:135 and the assignment
> "meson_encoder_dsi->priv =3D priv" follows at :137.  The bridge comes
> from devm_drm_bridge_alloc(), which zero-initializes the whole
> container, so ->priv is NULL until the assignment.
>
> drm_bridge_add() links the bridge into the global bridge_list and
> releases bridge_lock before it returns, so from that point a concurrent
> of_drm_find_and_get_bridge() can obtain the bridge and call its ops.
> meson_encoder_dsi_atomic_disable() loads ->priv and then writes
> priv->io_base + _REG(ENCL_VIDEO_EN) with no check in between; an
> atomic_disable() that runs while ->priv is still NULL reads
> NULL + 16 (offsetof(struct meson_drm, io_base)) and the calling task
> dies in the oops.
>
> A v7.3 KASAN kernel with the unmodified driver, with a test module
> looking the bridge up from another CPU and calling atomic_disable()
> inside the window held open by a kretprobe for 1000 ms:
>
>  BUG: KASAN: null-ptr-deref in meson_encoder_dsi_atomic_disable+0x29/0x50=
 [meson_drm]
>  Read of size 8 at addr 0000000000000010 by task repro/80
>  CPU: 1 UID: 0 PID: 80 Comm: repro Tainted: G           O        7.3.0 #1=
 PREEMPT(lazy)
>  Call Trace:
>   <TASK>
>   meson_encoder_dsi_atomic_disable+0x29/0x50 [meson_drm]
>   b85_kicker_thread+0xfa/0x130 [b85_kick]
>   kthread+0x1dc/0x220
>   ret_from_fork+0x3ca/0x530
>   ret_from_fork_asm+0x1a/0x30
>   </TASK>
>  BUG: kernel NULL pointer dereference, address: 0000000000000010
>  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
>
> No in-tree caller reaches this bridge inside the window: the
> atomic_* callbacks only become reachable through drm_dev_register(),
> which runs later in the same probe.  The window itself is two
> statements of probe time; the report above was produced by an
> out-of-tree, root-loadable test module that looks the bridge up and
> calls atomic_disable() directly, with a kretprobe widening the window
> for testing.
>
> Assign ->priv before drm_bridge_add() so that the bridge is only
> published once its private pointer is set.
>
> Fixes: 42dcf15f901c ("drm/meson: add DSI encoder")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

[Severity: Low]
Should Cc: stable@vger.kernel.org be dropped from this commit?

As the commit message notes, no in-tree caller reaches this bridge before
drm_dev_register() runs later in meson_drv_bind_master(), and reproducing t=
he
window requires an out-of-tree module.

Documentation/process/stable-kernel-rules.rst restricts stable backports to
real bugs that affect users and excludes theoretical race conditions without
an exploitation path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/00E1E4CD-DCDD-4193-=
B9EB-6EB3231FA5F1@stu.pku.edu.cn?part=3D1
