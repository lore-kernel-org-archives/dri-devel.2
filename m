Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A59EB606A325
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 21:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0qukK2u
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0523710E184;
	Sun, 29 Nov 2026 21:34:55 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5805F10E231
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 21:34:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3915E61105;
 Sun, 29 Nov 2026 21:34:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 718F81F00899;
 Sun, 29 Nov 2026 21:34:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1795988087;
 bh=tQJO836/CRAQexTKqfWw2ybEFeH1DjYH1Fjc0F74iNY=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=e0qukK2uc2ZZE/EBnpkgGOu6kdBxwVIXEUozQ4cEFhMX8Zovq2JPrD/3dCUoujxEY
 BnIcHZ8C8+TemsPxjDP0+kMfw8IcDAz8DfNFsnLRjebadZ62Jd3MqNhxfq4aD4C4VB
 W47UUzNAUw8RWXyIXfumEYhfwnhd76kAnC/yx8FXULjT7UH49AbyF7IyZv89ru0qwd
 MyR24X7Q7NBLRmNfk2lKzVUSsDiO/Mbx6IA2USSUrtBtl6a5i94mgiF8m/+0/PJowr
 Tyv+jAyvE4+NeoHcw2Lv/3XOrun1vbEgb1g+PdDdOQugTgi3NsAFbnj1fo5cIVoK9H
 hI3erETgbpR3w==
Date: Sun, 29 Nov 2026 16:34:30 -0500
From: Brian Masney <masneyb@kernel.org>
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Aaro Koskinen <aaro.koskinen@iki.fi>,
 Andreas Kemnade <andreas@kemnade.info>,
 Kevin Hilman <khilman@baylibre.com>,
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>,
 Russell King <linux@armlinux.org.uk>,
 Paul Walmsley <paul@pwsan.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Sandy Huang <hjc@rock-chips.com>,
 Heiko =?iso-8859-1?Q?St=FCbner?= <heiko@sntech.de>,
 Andy Yan <andyshrk@163.com>, Ulf Hansson <ulfh@kernel.org>,
 linux-clk@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-omap@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org,
 dri-devel@lists.freedesktop.org, linux-pm@vger.kernel.org
Subject: Re: [PATCH 0/6] clk: Improve consumer field in debugfs clk_summary
Message-ID: <awyaZluUxJKkStsG@x1g10>
References: <cover.1795094688.git.geert+renesas@glider.be>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1795094688.git.geert+renesas@glider.be>
User-Agent: Mutt/2.4.3 (2026-10-09)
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Geert,

On Thu, Nov 19, 2026 at 02:40:33PM +0100, Geert Uytterhoeven wrote:
> 	Hi all,
> 
> When a driver uses of_clk_get_from_provider() to obtain clocks, the
> latter show up as "deviceless" in the consumer column of the clk_summary
> file in debugfs.
> 
> This patch series aims to improve that, by introducing a new variant
> dev_clk_get_from_provider() that also takes a consumer device.
> When callers provide it, the consumer's name will be shown in the
> clk_summary output.
> 
> Sample clk_summary change snippet on R-Car H1 Marzen:
>     - sata 1 1 0 62500000 0 0 50000 Y deviceless    of_clk_get_from_provider
>     + sata 1 1 0 62500000 0 0 50000 Y fc600000.sata dev_clk_get_from_provider
> 
> Overview:
>   - The first patch removes the unused "dev" member from struct clk and
>     the "dev" parameter from clk_hw_create_clk(): it felt wrong to add
>     yet another user of clk_hw_create_clk() passing a useless device
>     pointer,
>   - The second patch introduces the new dev_clk_get_from_provider()
>     function,
>   - Patches 3-6 convert users to the new helper:
>       - The Renesas clock patch was tested on R-Car H1 and H3, and
> 	should work fine on other Renesas SoCs,
>       - The Rockchip HDMI patch was only compile-tested, but is probably
> 	fine, too,
>       - The OMAP2+ patch definitely needs testing,
>       - The Renesas pmdomain patch depends on work in progress.
> 
> This series has been tested on R-Car H1, H3, and X5H.

Jerome and I reviewed the core changes on patches 1 and 2. Feel free
to add those to the Renesas clk tree if you'd like.

Brian
