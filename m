Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C290606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 08:02:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQrwDGUO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B2AE810E1D9;
	Tue,  8 Dec 2026 08:02:44 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A12BD10E1D9
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 08:02:38 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5817641821;
 Tue,  8 Dec 2026 08:02:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBD891F0092B;
 Tue,  8 Dec 2026 08:02:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796716958;
 bh=md/5w6vZmI8gyFLw1x09c/ytf2e/A0aCY/ICJbPpTLw=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=dQrwDGUOR+/B4Q+EV7VgaD8QvJYtcd6U3sxojV136vmgVqnCQDpxQDG4qJtFJWOJ0
 O3NrwYsaRJk7ToDFfxQp0mapyRK1l70oYUcLhTYyrYVu4W7fao16ABK3wWCvQWlJjI
 Tm+mbXMVdp6PuY3AGkzuQt8na4eSjfuXA7iD7RRNay8TCQYdifjy5iw7TcL5YouSOx
 vqEnrrWffMaiUhBLeI335uwOhD9okhipwNS4DZ3dmweMqu/AF/XBVDi/lDZiKc0XEi
 RcT4cA6TytOK+PnG7WPDB99+SOwWLX/MZzjeG1mWn0DOvHgLtIh6UtqpdAuMzzMtUL
 QSD/7xh0c9T1Q==
Message-ID: <sashiko-outbox-255962@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] arm64: dts:
 imx8mm-phyboard-polis-peb-av-10-ph128800t006: Fix display glitches
To: "Andrej Picej" <andrej.picej@norik.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, Frank.Li@kernel.org
In-Reply-To: <20261208075341.1718159-4-andrej.picej@norik.com>
References: <20261208075341.1718159-1-andrej.picej@norik.com>
 <20261208075341.1718159-4-andrej.picej@norik.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 08:02:37 +0000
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: missing Fixes trailer for introducing commit
  f7a77fb14c7f
--

commit 8d27b995043995cebb1614661ad90331826f3a94
Author: Andrej Picej <andrej.picej@norik.com>

> arm64: dts: imx8mm-phyboard-polis-peb-av-10-ph128800t006: Fix display gli=
tches
>
> The PH128800T006-ZHC01 panel randomly shows line glitches on this board.
>
> The SN65DSI83 takes its LVDS clock from the DSI clock, so it runs at the
> nominal pixel clock of the panel, and the LCDIF pixel clock is exactly
> the same. With the pixel clock slightly below the LVDS clock, the
> glitches are gone. Set the DSI burst clock to the nominal 434.4 MHz and
> the pixel clock to 72.375 MHz, with video_pll1 at twice that rate, the
> same as for the ETML1010G3DRA overlay.
>
> Link: https://lore.kernel.org/all/20261127093953.3541816-1-andrej.picej@n=
orik.com/
> Signed-off-by: Andrej Picej <andrej.picej@norik.com>

[Severity: Low]
This fixes display glitches on the PH128800T006-ZHC01 overlay, so stable
backport tooling will not track it without a Fixes tag.  Should this
include:

  Fixes: f7a77fb14c7f ("arm64: dts: imx8mm-phyboard-polis-peb-av-10-ph12880=
0t006")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208075341.1718=
159-1-andrej.picej@norik.com?part=3D3
