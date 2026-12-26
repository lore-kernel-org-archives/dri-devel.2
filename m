Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F0A0606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 18:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=beGCSa1S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6404F10E661;
	Sat, 26 Dec 2026 18:19:59 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 10FB710E661
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 18:19:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3D7E861109;
 Sat, 26 Dec 2026 18:19:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C97301F000D9;
 Sat, 26 Dec 2026 18:19:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798309191;
 bh=9+3gC/s1+tZiRko8aaKnDm9dusI478WCkLVo+xRTSbM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=beGCSa1SzVTtJO9RarCiI9uPB8tDwXQMpIs9wpydPg6RCr+uO9RgBBdvohABTz00V
 6uitMJLoQPCXApc8thX82w0/UPxYuEkv5ZjYjuHEsILAusyjpzInvp3xXRA32yp37H
 GDdLO/LXtDHhtabBuvF1pPn7jv75XYlzz1zsqlSyjLMZkvS70NNa453l7czLNe6Oew
 m4VlnfjZG53hz+qKsZ2qBaZn4s64pGqXjGKKgU38KCD1rCbbmqpID+di30DxMTy9wH
 qvzrSG0+zkqk48IQ8mPqC9ffr3uRkZ6anUuZw7AkPn6LXeUlK9dP4hS9nkIMAno0QV
 +eJZubFQCGdjQ==
Message-ID: <sashiko-outbox-289155@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/msm/mdp4: Enable MDP4 clocks in mdp4_irq_postinstall()
To: "Bin Kong" <0x200kb@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <20261227-lumia-12-mdp4-irq-postinstall-v1-1-934daf634b34@gmail.com>
References: <20261227-lumia-12-mdp4-irq-postinstall-v1-1-934daf634b34@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 18:19:51 +0000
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
- [Low] drm/msm/mdp4: Fixes trailer cites wrong commit aa80a4a5190e
--

commit a3dff8193a504d5b2b8a5f2243b3f8aae7023819
Author: Bin Kong <0x200kb@gmail.com>

> drm/msm/mdp4: Enable MDP4 clocks in mdp4_irq_postinstall()
>
> mdp4_irq_preinstall() and mdp4_irq_uninstall() bracket their MDP4
> interrupt register writes with mdp4_enable() and mdp4_disable(), and
> mdp5_irq_postinstall() similarly wraps mdp_irq_register() with runtime
> PM. However, mdp4_irq_postinstall() calls mdp_irq_register() without
> enabling MDP4 clocks, causing mdp4_set_irqmask() to write
> REG_MDP4_INTR_CLEAR and REG_MDP4_INTR_ENABLE while MDP4 clocks are off
> during msm_irq_install().
>
> Bracket mdp_irq_register() with mdp4_enable() and mdp4_disable() in
> mdp4_irq_postinstall().
>
> Tested on Nokia Lumia 1020 (MSM8960 MDP4).
>
> Fixes: aa80a4a5190e ("drm/msm: kexec fixes")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Kong <0x200kb@gmail.com>

[Severity: Low]
Should the Fixes tag point to c8afe684c95c ("drm/msm: basic KMS driver for
snapdragon") instead of aa80a4a5190e ("drm/msm: kexec fixes")?

Commit aa80a4a5190e ("drm/msm: kexec fixes") only added mdp4_enable() and
mdp4_disable() around mdp4_irq_preinstall() and mdp4_irq_uninstall(), leavi=
ng
mdp4_irq_postinstall() untouched.  The unclocked register write in
mdp4_irq_postinstall() has been there since the driver was introduced, so t=
he
trailer should be:

  Fixes: c8afe684c95c ("drm/msm: basic KMS driver for snapdragon")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-lumia-12-m=
dp4-irq-postinstall-v1-1-934daf634b34@gmail.com?part=3D1
