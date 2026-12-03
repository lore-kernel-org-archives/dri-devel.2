Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CEAA606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:06:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B/PBfiYq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 09AD310EB11;
	Thu,  3 Dec 2026 00:06:51 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A0B341126AE
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 00:06:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B52B761E31
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 00:06:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E5BB1F0089B
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 00:06:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796256403;
 bh=5fHkrnk3EDcFSFXUIOAl1O9eRjnzBbumS+7jeNiilzo=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc;
 b=B/PBfiYqvqUKQlOQMiTdsIZ/C84UhQmoj3bsqOTunryADrPofB8xwhsiHyhIToGXm
 EEuX6WsI9P2/JI3X0oNQbZdbLgbPeA9jH9eH+d7FYo/sbCsRLAr0G3fBqk/GaLgsQ9
 bSS7SUhe+DEiIKPGubXJ+e9DnV2nYVWrjc1Wewbr9vrIXcv8v7xHypRJlJZ8Ch79ui
 xqrBLO6jKijtwOQ8+3TXpkGb+1ZTRgdhoC+jC4jDGgcY8v+4dFGi/odxdv1qgBKhsv
 SpGHDBfkibnkuZ28sDNb+ykOu3kmRK+BnUkKN0mYwtIZrwzZW4xr1t+hy4ALk6VKYC
 qs5S1skSN28YQ==
Received: by mail-dl1-f41.google.com with SMTP id
 a92af1059eb24-1b546061d58so7302978c88.1
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 16:06:43 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErFlevhSfo6CQVb3Q4CUVPam9+4iy3TrDErsakJInWbmtVj1nKrBGvjd5TO7s0K2dcB53S2osjsot1s=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9Lx6l89Mni4JKEePI/+ll/ATPvkeALAaFiwTuyKD1no1IFbbu9
 PHqSLdyYr9ypTPm+/ls88WKX2zOoSoJzpjB+6t9TFn5gioAmaRpCGG450Hl1erHOS4DmDF9IUbK
 flzrv7JTHZ7MCUcoKem0gtwN+FQuhkw==
X-Received: by 2002:a05:701b:4546:10b0:1b5:a9e0:7f with SMTP id
 a92af1059eb24-1b5a9e00254mr13701264c88.6.1796256402889; Wed, 02 Dec 2026
 16:06:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126003311.49008-1-iasnezhkov@gmail.com>
In-Reply-To: <20261126003311.49008-1-iasnezhkov@gmail.com>
From: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Date: Thu, 3 Dec 2026 00:04:27 +0000
X-Gmail-Original-Message-ID: <CAAOTY_8wMdp6hhvjP6wYPkniKTp+HBx1COMLeWAV15bx6_1+qA@mail.gmail.com>
X-Gm-Features: Aa3M54rz9spgquZy1CMjSmv5NUSJBqPccEHriHEozS1toJaFbyMKkBPvj9D3nv4
Message-ID: <CAAOTY_8wMdp6hhvjP6wYPkniKTp+HBx1COMLeWAV15bx6_1+qA@mail.gmail.com>
Subject: Re: [PATCH] drm/mediatek: dsi: return tx_len for write transfers in
 mtk_dsi_host_transfer()
To: iasnezhkov@gmail.com
Cc: chunkuang.hu@kernel.org, p.zabel@pengutronix.de, airlied@gmail.com, 
 simona@ffwll.ch, matthias.bgg@gmail.com, 
 angelogioacchino.delregno@collabora.com, dri-devel@lists.freedesktop.org, 
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org> =E6=96=
=BC
2026=E5=B9=B411=E6=9C=8826=E6=97=A5=E9=80=B1=E5=9B=9B =E4=B8=8A=E5=8D=8812:=
33=E5=AF=AB=E9=81=93=EF=BC=9A
>
> From: Ilia Snezhkov <iasnezhkov@gmail.com>
>
> Per struct mipi_dsi_host_ops .transfer() documentation in
> include/drm/drm_mipi_dsi.h, on success .transfer() must return the
> number of bytes transmitted for write packets or the number of bytes
> received for read packets.
>
> mtk_dsi_host_transfer() currently sets recv_cnt =3D 0 for non-read
> messages, returning 0 instead of msg->tx_len. Callers checking for short
> writes against msg->tx_len observe a spurious 0-byte transfer.
>
> Return msg->tx_len on successful write transfers.
>
> Found and drafted with an AI coding assistant.

Applied to mediatek-drm-fixes [1], thanks.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/chunkuang.hu/linux.git/=
log/?h=3Dmediatek-drm-fixes

Regards,
Chun-Kuang.

>
> Fixes: 21898816831f ("drm/mediatek: add dsi transfer function")
> Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
> ---
