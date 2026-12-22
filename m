Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9956B606A337
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 17:16:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hqLrBJbI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04E9810ECD6;
	Tue, 22 Dec 2026 17:16:38 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8061110ECD6
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 17:16:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A834F6145C;
 Tue, 22 Dec 2026 17:16:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 095601F000DA;
 Tue, 22 Dec 2026 17:16:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797959790;
 bh=n383YIYlSIbQxQhBxL54LqpJS4YJPlXjycpyebqokvQ=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=hqLrBJbI79HyfP1JwP6VdaeMseihu62TBuk7vWoE+98WqjjtxNNqLAEfzPF6yskvn
 YGKW/LsiF+bhdPJ3BLpjsKHIKF1T2S3+/NHtZF5AkkdfmjGBGk7nGeRN2hg8tlP+0V
 LwFujQ8i/TQjwAeKetCbKZLieGuPEaKyByrR4IeAUo/n/YDFQ85yDjMzWoofesdHuG
 mLxsagW+fkR2mp2Uhj8Eta7nNdgxhE9xQcDlw5/ElmaQBt1tixDa57lEEBv7MV+tR5
 zujbjWpeyyWFFyoUkbtegCEhLB0z9Oh9CUua2Ejx898r0dhEuAj/9GlKNLSRI4ex6z
 gAObmdaHsYo+g==
Message-ID: <sashiko-outbox-284698@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 06/22] phy: cadence-torrent: replace regmap with
 readw/writew
To: "Benjamin Robin" <benjamin.robin@bootlin.com>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261222-phy-cadence-torrent-ng-v4-6-5319a401a2e0@bootlin.com>
References: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
 <20261222-phy-cadence-torrent-ng-v4-6-5319a401a2e0@bootlin.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 17:16:29 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] phy: cadence-torrent: dev_dbg() in tp_reg_read() floods polling
  loops
--

commit 777ce733e388ef929c580fa30bf37c467f2dab4e
Author: Benjamin Robin <benjamin.robin@bootlin.com>

phy: cadence-torrent: replace regmap with readw/writew

This commit removes the regmap and regmap_field abstractions from the Caden=
ce
Torrent PHY driver in favor of direct readw()/writew() and readl()/writel()
helpers, and adds dev_dbg() tracing on each register access.

> diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cade=
nce/phy-cadence-torrent.c
> index 331269834d17f..3c65f8e35a2f2 100644
> --- a/drivers/phy/cadence/phy-cadence-torrent.c
> +++ b/drivers/phy/cadence/phy-cadence-torrent.c

[ ... ]

> +static u16 tp_reg_read(const struct tp_reg_base *ctx, u32 reg)
> +{
> +	u32 offset =3D reg << ctx->reg_offset_shift;
> +	u16 val =3D readw(ctx->base + offset);
> +
> +	dev_dbg(ctx->dev, "read: 0x%08X =3D 0x%04X\n", ctx->block_off + offset,=
 val);
> +	return val;
> +}

[Severity: Low]
Will this dev_dbg() flood the kernel log when tp_reg_read() is passed to
read_poll_timeout()?

In tp_dp_configure_rate(), four read_poll_timeout() loops pass sleep_us =3D=
 0
with a 5 ms POLL_TIMEOUT_US, so with dynamic debug enabled they call
dev_dbg() on every busy-wait iteration.  That evicts earlier register traces
and, on a slow console, can cause spurious -ETIMEDOUT failures.

tp_phy_on() also polls with tp_reg_read() for up to 100 ms.  Using a quiet
read helper for polling (like the readl_poll_timeout() loops for DPTX) and
logging once after the wait completes would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-phy-cadenc=
e-torrent-ng-v4-0-5319a401a2e0@bootlin.com?part=3D6
