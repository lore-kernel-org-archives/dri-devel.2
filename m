Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D1AD606A338
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 07:37:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kRhqUTfG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9836A10E18E;
	Wed, 23 Dec 2026 07:37:21 +0000 (UTC)
X-Greylist: delayed 605 seconds by postgrey-1.36 at gabe;
 Wed, 23 Dec 2026 07:37:15 UTC
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 471C810E18E
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 07:37:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Content-Type:MIME-Version:
 Message-Id:Date; bh=XVrPs58RKfuoaJy2l0yiZ05oL3ZPdy+qOh5pehm3ZOM=;
 b=kRhqUTfGw/ZywyWwx5ELaTjWCicfUAkrPDza76p0ih4RyGi2GKa07dFF/1hV9E
 IahxxwXsDTynz2A0xsbjaEodpQHomUOQ3+SV8e6LIahM7PWYvW+4a9Pl6McDMeMd
 1sCc4mEcAwz8pYHckjqnvOjgwJsz9jh5WypMS3V2b+YSI=
From: Yao Zhang <zhangyaohao@163.com>
To: dri-devel@lists.freedesktop.org
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 stable@vger.kernel.org
Subject: [PATCH] drm/auth: Remove the magic of a file from the master it is
 leaving
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: PygvCgA3mIWBeStroMr9NQ--.10406S2
Message-Id: <6B2B7981.416238.07620@m16.mail.163.com>
X-Coremail-Antispam: 1Uf129KBjvJXoWxXF4xWw4kKrW8Xr18tFWrKrg_yoW5CrWxpa
 1fGrZ8K3y8ta1IqFWxJ3W7XF1rA390qrWfWFsaq3y3u3WDZr1jya40k3y3Xry7tF1xAFyv
 qrn0y3yDWa1YyFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jOMa8UUUUU=
Date: Wed, 23 Dec 2026 15:37:12 +0800 (CST)
X-CM-SenderInfo: x2kd0wx1drxtrr6rljoofrz/xtbC7QIkD2sreYLm4QAA34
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

drm_getmagic() stores the drm_file in the magic map of the master that is
current at that time, without taking a reference.

When a file that is not master is promoted with the SET_MASTER ioctl
(drm_setmaster_ioctl() -> drm_new_set_master(), which requires
CAP_SYS_ADMIN), the file is attached to a NEW master object, but its entry
stays in the old master's magic map.

On close, drm_master_release() removes the magic from the file's *current*
master only. The old master therefore keeps a pointer to a freed drm_file.

The original holder of the old master never lost is_master, so its own
SET_MASTER goes through drm_set_master() and makes the old master current
again. drm_authmagic() on the stale magic then finds the pointer and writes
file->authenticated on the freed object.

Reproducer (as root, on any DRM device; vkms is enough):

    fdO =3D open("/dev/dri/card0");            /* becomes master, M_old      =
  */
    fdX =3D open("/dev/dri/card0");
    ioctl(fdX, DRM_IOCTL_GET_MAGIC, &x);     /* fdX -> M_old.magic_map[x]    =
*/
    ioctl(fdO, DRM_IOCTL_DROP_MASTER);
    ioctl(fdX, DRM_IOCTL_SET_MASTER);        /* fdX moved to a new master    =
*/
    close(fdX);                              /* M_old.magic_map[x] dangles   =
*/
    ioctl(fdO, DRM_IOCTL_SET_MASTER);        /* M_old is current again       =
*/
    ioctl(fdO, DRM_IOCTL_AUTH_MAGIC, &x);    /* write to freed drm_file      =
*/

KASAN, 7.4.0-rc3 (also reproduced on v6.12.0), x86_64 defconfig + KASAN + DRM=
_VKMS:

    BUG: KASAN: slab-use-after-free in drm_authmagic+0x96/0xf0
    Write of size 1 at addr ffff888004d81c00 by task drm_magic_poc/108
     drm_authmagic+0x96/0xf0
     drm_ioctl_kernel+0x128/0x170
     drm_ioctl+0x377/0x560
    Allocated by task 108:
     drm_file_alloc+0x41/0x460
     drm_open_helper+0xed/0x1e0
    Freed by task 108:
     kfree+0x10a/0x3a0
     drm_release+0x15d/0x1d0

With this patch the same program gets EINVAL from AUTH_MAGIC and no report.

The promotion needs CAP_SYS_ADMIN, so this is a correctness fix rather than
an escalation path; the write is a single byte into freed memory.

Full PoC and KASAN report available on request.

Fixes: a0af2e538c80 ("drm: Fix an unwanted master inheritance v2")
Signed-off-by: Yao Zhang <zhangyaohao@163.com>
---

 drivers/gpu/drm/drm_auth.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/drm_auth.c b/drivers/gpu/drm/drm_auth.c
index e5013b870ba0..780ab0e44dc1 100644
--- a/drivers/gpu/drm/drm_auth.c
+++ b/drivers/gpu/drm/drm_auth.c
@@ -175,6 +175,17 @@ static int drm_new_set_master(struct drm_device *dev, st=
ruct drm_file *fpriv)
 	fpriv->master =3D new_master;
 	spin_unlock(&fpriv->master_lookup_lock);
=20
+	/*
+	 * drm_getmagic() stored fpriv in the magic map of the master that was
+	 * current back then, without taking a reference. The entry is removed
+	 * on close from the map of the *current* master, so it would stay
+	 * behind in old_master and dangle once this file is gone.
+	 */
+	if (fpriv->magic) {
+		idr_remove(&old_master->magic_map, fpriv->magic);
+		fpriv->magic =3D 0;
+	}
+
 	fpriv->is_master =3D 1;
 	fpriv->authenticated =3D 1;
=20
--=20
2.47.3

