Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B175606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 13:36:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kDnrR0Pc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 88E8C10E600;
	Fri, 18 Dec 2026 13:36:09 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3C96A10E600
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 13:36:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7452160A4D;
 Fri, 18 Dec 2026 13:36:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BE4D1F000DB;
 Fri, 18 Dec 2026 13:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797600962;
 bh=s+NEPHAUZj2Z93K00K79HFMrMzc+n8b+kXQ2oxFmNMk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=kDnrR0PcZFYKP0s70ntjZ0c7T6E74or2PLOSYCcC42SlxkVqZKXZvrr8M0/Drk9IS
 wyS1GvZW4rCXWv+dc41GNZWgHKxtmsDJIWd24wTSgm4WxDbzdlaJqR6FHNj075q8in
 HUwgsA8Pst5MOYFgUWAb3miljl5R3BO1hmgYCvkxDd/+sZ9b8ZDKgCHMoj0wk9G49I
 pC/dsF6tcJ03m70invVD6dnsi+3BiiuRoPqZhVqLngeKRUvUjHZcdX/xoVMIq6sitW
 aspRVYaVeUKF08HetSzucqGv96oLebb73hK1WbGc4mBcJXxK8ZtM2E+GI8/yz/nXtw
 R0GZheLF9hySQ==
Message-ID: <sashiko-outbox-277798@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/vkms: fix CPU lockup when a commit spans two CRTCs
To: "Oarora Etimis" <oaroraetimis@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218-vkms-lock-scope-v2-1-3b7cfe30f337@gmail.com>
References: <20261218-vkms-lock-scope-v2-1-3b7cfe30f337@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 13:36:01 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/vkms: Fixes tag cites configfs commit instead of locking
  commit
--

commit 01a5eba3faebdaf70606814238222e8aa4e39f73
Author: Oarora Etimis <oaroraetimis@gmail.com>

> drm/vkms: fix CPU lockup when a commit spans two CRTCs
>
> Hold vkms_output->lock across event handling and the composer_state
> update in vkms_crtc_atomic_flush(), drop the now empty
> vkms_crtc_atomic_begin() hook, and keep event_lock under the output
> lock.  With two CRTCs in one commit this avoids the old begin/flush
> split re-enabling interrupts while the second output lock was held and
> deadlocking the vblank hrtimer.
>
> Fixes: 64229b846a7e ("drm/vkms: Allow to attach connectors and encoders v=
ia configfs")
> Cc: stable@vger.kernel.org # v6.19+
> Reported-by: Joel Winarske <joel.winarske@gmail.com>
> Link: https://lore.kernel.org/all/CABKMkP+JCX7V_WPM4u4bVFU4ZKxeQY3Ax7nnLr=
Mk9E5V8jMf5Q@mail.gmail.com/
> Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>

[Severity: Low]
Does the Fixes tag point to the right commit?

64229b846a7e ("drm/vkms: Allow to attach connectors and encoders via
configfs") only exposed possible_encoders in configfs and did not touch
vkms_crtc.c.

The vkms_output->lock split across vkms_crtc_atomic_begin() and
vkms_crtc_atomic_flush() was introduced earlier, so this should be:

  Fixes: 6c234fe37c57 ("drm/vkms: Implement CRC debugfs API")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-vkms-lock-=
scope-v2-1-3b7cfe30f337@gmail.com?part=3D1
