Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23180606A685
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:45:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=L/aSas/S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D0BA110E042;
	Sat,  2 Jan 2027 10:45:20 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB26C10E042
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 10:45:14 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1798886713; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:mElpkYQIS6UKZKI2ZlV2gq0xwU4+
 92pke0JjSKqMwd0/KWfPgCtNWmbS8q42ayAya3DN8V3C8rxdkmKNJiixeSxTx+hTCrLzJcn3mr3
 1vPk5n9Q8NFEWque/BQhltSiaDU1ywOFl79k70kjMNfUYitu29JKKTMrkhOiRGYP7Gb1aH50YpT
 LUZ0dVuzDWxblQoTL8A1WPTbJG+rQYnOoH3IqUvmE7zUTy7gURI8YUP9JSWGRacjR6Mr689O/+2
 lotxNu/25ObiZnoPNof7Fbbl7q/DnwRsyGQ9PSnsYDMONc2DTgG0lh533wct9JCZmTvuTyMmLnt
 OdO1pGJwijH6hg==;
Message-Instance: m=1; h=sha256: DCmQnOwLUDCFHi9wQbg0UaplkF8SAd3vZdbvWrenwEU=:
 o+mq8v1VvbmhQp1OgXPaBuhnhaGb2ohZj18Egwf4R7c=, sha512:
 ciadjTlFiFYYCozm1K6D5cDFApUT8/dh5DZXCtESZzUfEHd4at9p26qaatMje+S+DGJ6pJqrZLjjlRiDuBdLNQ==:
 EgbYTkTXzp4PVEnzoa7ayrwjFRZL8P8oZZEYhNIG2Rxme77fNg++btjFtk9tkkfwTMuTRXD0PiwLqyLXvUF/bA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1798886713; x=1799491513; i=deller@gmx.de;
 bh=z0o1cpwzL26+32zIGBGfDDjON1YfQJGZMoAUfkdqyfY=;
 h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=L/aSas/Sr8VcUsiCMT9p+zGn/bDt6Y5ALK+sIZu537azNdee3Bp8RAMr/ikFX+lq
 XpD4ArBiXM5tgAl0qWZyDC1SjMhS25ZVFlTEjwjSkE7MJr/z90TjIW5LkxoefAAgx
 MQ/0JZSQXPvIF4/PK8bPk3fkJFe3yfQs/Xdtral3MGodvAL0tTTmmg10skwEXkrR8
 srR0/2dmmXLmmFFnGPe0142rAs/1iK9lePF7/0WclLzNC5pTwtGRf6mAwUHddWIfU
 QDzXteDh0Phup3ARR06laDektSV3LMtxvmiUj9lKMhpguKqjWHzuSrXmvZ844miVZ
 ob9eT5mhhp3fGNBXgg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MiJV6-1yGEgg3AdK-00nxOF; Sat, 02
 Jan 2027 11:45:12 +0100
From: Helge Deller <deller@gmx.de>
To: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Antonino Daplas <adaplas@pol.net>,
 Tyler Ross <ardentsynapse@vinculumcloud.com>
Cc: Thomas Zimmermann <tzimmermann@suse.de>, linux-serial@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] vt: don't draw the cursor of a hidden console
Date: Sat,  2 Jan 2027 12:44:42 +0100
Message-ID: <179889024318.77641.13512488977746197315.b4-ty@gmx.de>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102-hidden-console-cursor-v2-1-3f93c3eb456d@vinculumcloud.com>
References: <20270102-hidden-console-cursor-v2-1-3f93c3eb456d@vinculumcloud.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:gX187YHj+K4oBe6NpS86LjUl+lgJ2OFB1NqnmmXWo9/kATHxElz
 7VDlXrqsgW7+HZ6J/hdCICL/x55nrIReGOqoJ7xuvlSbC5EW0rjcQ7IhAqXTnM3gXJfZyw2
 e2P6yr9NXKKtDbBjXdMlCId1wdUJGYDNVgsprM/YH9TAZsHybMo84HZxyIQViMGP/S3s0UY
 iYSfOlyTeJCtDTZZ0ryJw==
UI-OutboundReport: notjunk:1;M01:P0:yzW8Fa8FsnY=;S4sXJS/ksqGnFCEJkG3IEV1fPM/
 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
 Ny8=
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 02 Jan 2027 03:52:30 -0600, Tyler Ross wrote:
> Setting a font on a background console with KDFONTOP, or writing its
> cursor position through /dev/vcsaN, puts a stray character on the
> visible console. To reproduce: place the cursor of tty3 on a letter,
> switch to tty1 and set a font on tty3. The letter shows up on tty1, at
> the cursor position of tty3, and stays until that cell is redrawn.
>=20
> Both paths call hide_cursor() for a console that may not be visible. To
> hide the cursor, fbcon draws the character below it, without checking
> whether the console is on the screen. The soft cursor has a similar
> problem: its saved character is shared by all consoles, so it can end up
> in the text of the wrong one.
>=20
> [...]

Applied, thanks!

[1/1] vt: don't draw the cursor of a hidden console
      commit: 947c9a09ecf38bd39d6c265ae33e059222c521ab

Best regards,
=2D-=20
Helge Deller <deller@gmx.de>
