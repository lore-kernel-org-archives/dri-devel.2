Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5238F606A683
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 11:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mImxgIgW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B365510E5BE;
	Fri, 18 Dec 2026 11:56:40 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4EE1E10E5BE
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:56:35 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2BF9D4544E;
 Fri, 18 Dec 2026 11:56:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE66C1F000D9;
 Fri, 18 Dec 2026 11:56:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797594995;
 bh=R5cwKQEwfWwUk/9/JvpS0oEfdFusTKB+LHV5sR8VQ5w=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=mImxgIgWVtVpir6m3Gex8lBuJpzthdkJxK4w8B0VKtE/nhqFJ/bJESrzymgiZOoll
 EK9qmDZrd65eCcEYEtTZh/FNPLPpbKAqGOMo9f8Iw72sjkWry47j9BH1Hw9KWyIXp4
 OihmTrTp0+lMdOc6ccp7nJZ1LnqAiQM1pgulRc0VS3rvWhq9FfDOZM7Bw4+tO/KAjj
 NKqW1mfgHI+7RAi+iLyVjuZzOiRilmHOhEbWoff77wOVS1ekJ71abj+hNH1GJWRfH/
 ddby5e7MyocR/di/MDi2SpSxqx8g1DVMX030sE/T7g+ALOidiFz/5sUniX88jUs+Fr
 vrY6xGJvxVnxg==
Message-ID: <sashiko-outbox-277524@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] accel/qaic: Read usr->qddev inside SRCU read lock in
 qaic_postclose()
To: "Ziyue Luo" <yyymoon3@163.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261218114428.44476-1-yyymoon3@163.com>
References: <20261218114428.44476-1-yyymoon3@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 11:56:34 +0000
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] accel/qaic: commit message misstates qddev->users_mutex lifetime
--

commit bb9e1b1430a3cb4cf58271c218ebbf122a7d07ba
Author: Ziyue Luo <yyymoon3@163.com>

accel/qaic: Read usr->qddev inside SRCU read lock in qaic_postclose()

This commit moves the read of usr->qddev inside the srcu_read_lock()
critical section in qaic_postclose().

> If qaic_postclose() loads a non-NULL qddev before acquiring
> srcu_read_lock(&usr->qddev_lock) and is preempted, synchronize_srcu()
> does not wait for it. qaic_pci_remove() can then complete and release the
> devm-allocated qdev via devres_release_all(), leaving qaic_postclose() to
> dereference freed qdev (qdev->dev_lock, qdev->dev_state) and
> qddev->users_mutex upon resuming.

[Severity: Low]
Is the commit message accurate about qddev->users_mutex being freed by
devres_release_all()?

In create_qdev(), qddev is allocated with devm_drm_dev_alloc() and
qddev->users_mutex is initialized with drmm_mutex_init(), so neither is
freed until the final drm_dev_put().

In drm_release(), drm_close_helper() runs qaic_postclose() before
drm_minor_release() drops the open file's drm_device reference.  That keeps
qddev->users_mutex alive throughout qaic_postclose(), leaving only qdev
exposed to use-after-free from devres_release_all().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218114428.4447=
6-1-yyymoon3@163.com?part=3D1
