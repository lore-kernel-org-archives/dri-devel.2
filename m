Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CEC5606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 09:45:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=u3lwlCsL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA82C10FCF3;
	Tue, 15 Dec 2026 09:45:25 +0000 (UTC)
Received: from mail-244105.protonmail.ch (mail-244105.protonmail.ch
 [109.224.244.105])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B91D510FCF3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 09:45:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
 s=protonmail3; t=1797327913; x=1797587113;
 bh=khXQqDZOk184+vl10Zi+4Ld0olrngS0QzOlC4JPl1yI=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=u3lwlCsLTWGmomjafvmQ0oxnMxw77Rfq9uh7OeCVxowfrpe9gi3BruVdaFIhZS/dy
 DhdN43spwnW6OPBWEp5Uob5wqmgAQJhuiggiDkZsUVbUjJlNSQM1k0DcNHQfwiRBVo
 Fi2LRGSOsF/72jks61/vhkrHZ2VNtUSz3QDjoyI5J4q0KGjK7CxfMAdnsLPQcfxKA+
 A+Qn3gXNjj7e54iqZ6yDtw7l5WABhiIqzGm15cA/kaSm9JnHjnGVBR9nJ6ckKPR6hK
 ztTB8a5wa1jD3kYEtkSSmYRr5HUlokmgPuNzF6bgIdM0RKBV0zqS1MYwTjX+2vesNW
 XvAbCh369476Q==
Date: Tue, 15 Dec 2026 09:45:07 +0000
To: karpacho8@gmail.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Chun-Kuang Hu <chunkuang.hu@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Rex-BC Chen <rex-bc.chen@mediatek.com>, dri-devel@lists.freedesktop.org,
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH 0/2] drm/mediatek: Two fixes for the bind order
Message-ID: <003Ve9X5HMqE_QwlbdSQu7CJg4BiNHisQpFIImsuC56JnYdPYm5_dbv3aKjXc6-GFAl1NQwmqyEiUCLSEdjR41R2NWI9CryyEaACcOEqcY8=@protonmail.com>
In-Reply-To: <20261215-mtk-drm-probe-order-v1-0-67d5723e5fba@gmail.com>
References: <20261215-mtk-drm-probe-order-v1-0-67d5723e5fba@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 5d5b966728222a6dd2c426eda99eeb9639723d7b
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tuesday, December 15th, 2026 at 11:11 AM, Karp Arabachyan via B4 Relay <=
devnull+karpacho8.gmail.com@kernel.org> wrote:

> Two crashes in mtk_drm_bind() and the crtc it creates, found while
> bringing up the display of the Samsung Galaxy A13 (SM-A137F, MT6768),
> whose bootloader keeps its splash screen up when it starts Linux:
>=20
> 1. The OVL interrupt is left as the bootloader set it until vblank is
>    first enabled, while the vblank callback is already registered
>    before the crtc is initialized.
>=20
> 2. The bind goes on when the mutex device exists, whether or not its
>    driver has bound.
>=20
> Both were in our tree for the phone on v7.3, where the display binds
> from the bootloader's state. The OVL patch is the same code there. The
> mutex check ran there together with a second check in mtk_mutex_get(),
> which is not part of this series. The series is rebased onto
> next-20261214, where it builds without new warnings with W=3D1 (arm64)
> and passes checkpatch --strict.
>=20
> The MT6768 display support itself will come as a separate series.

There's an active mt6768 effort [1] for more than a year, with initial
support already on the list [2], and display support in the fork.
Before sending any mt6768 patches, please coordinate with us instead
of duplicating work.

[1] https://github.com/mt6768-mainline
[2] https://lore.kernel.org/linux-mediatek/20261126-6768-init-v1-0-abc364a2=
447e@protonmail.com/

Best regards,
Roman
