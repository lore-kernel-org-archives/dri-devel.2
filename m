Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA19E606A325
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:36:31 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 38BCB10ED89;
	Mon, 30 Nov 2026 08:36:31 +0000 (UTC)
Received: from mail-ua1-f44.google.com (mail-ua1-f44.google.com
 [209.85.222.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 146BB10ED82
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:36:30 +0000 (UTC)
Received: by mail-ua1-f44.google.com with SMTP id
 a1e0cc1a2514c-99c042cee7dso5365062241.1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 00:36:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796027789; x=1796632589;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=3P9ZgqYw5WWK0o4YGL0p/92OR0gE4QcgDteYN4dpyLk=;
 b=DSl6YG5XAYeI3S9wLQOsH7cI7/IPAWXPiR/xkwPzp87nTDatiwzuQaxaEJIw9G2h7N
 LwNhT14RI+Q1pFxYj2INy0IkfNjcDqd9VjrcBv2dB0d44f+Fb1IxjdRW2+GMuLogA9MC
 GHX1hViQevWQn1Sn35EgBmBioZFOYi29C16zusBjoWhFybiqIr/wIKOS7iZrS0T8Lxgb
 gr6k2epnUngHWPsokjbLh1iSHeuvtR8ka5dXH0Xw8A9NqgNIuJjS1n7N1r39PdoCedg2
 96A93L0qLFUH5/ObW9JjGkpivgJkOebSFf4AeD/ZFJUGyaQLgPFTCOAr/r54CsUB6kjp
 bCow==
X-Forwarded-Encrypted: i=1;
 AL+hErEBpCpmsRyh8v13MZfnbwzQZ8dawUT0lcEM4ZtZZTBJaNlWGquYc2tw/uhFC0Fq6cSGSeFrxWd5pJg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9oKE3gtfQE8sKMF6NZqk7XwgyPC1ygo/AKuy0gqR2DgNkZuy25
 fu3otu/4Da9kC25WGzsP+MuzbOJa/JNxskm3K0oSHM/t621uU0mswokkAif3el5V
X-Gm-Gg: AZFdTZeojB28vkMqAZGfTtPZywQNQzUEhCeZAwOKHPvvLc7L9PGs0ZRmfWsmAP37DYn
 1PZiwFqLtaIndCpSP6LsPxqSwhqNhed6iokpTSRxZbebezxEph3DyfQ3bSlf0tNtg76tRTu9DBL
 phTDHo2qmdZwKKFrHDSQGU81E0jfZWMmw1cnsuI/pM3+oMAfi8QsKavJgibLoIUlsrueP7j4KmK
 w/odxcyFLKUOC1Ihvy7lI4tS+5zaPRf8bXCYi9EMFHBrFck8SqEOork2ZcGKVpw/+qCelLY96um
 dTu2TOJB66k0JMfEQeCbBMPOzFhl2Xi0GjpHzmJ1CTDhtRp3oHca2fGBMiO9x/zJW6EnWpuDU0K
 Z1o4zPYhtmIXNeaQE8tilbPbcikK+OV5g1UDnmYCisy3OLXajtNW4ncCLBMIT5izROGjQ8wSjn8
 2y8WcUPI7nGKCRpQZpjYZL/4gkMNYSyWBHhZ+PehVnOAq/w4U7XqxmC6c4sMxfAOAZdVydjLAMB
 3rrnppiad3xNdg+ab/fuKD9aJUrdwrTCWMVuOiqGx2SeYedJf3TmeuCuE8gR919o1TU+Wk1iYO4
 xJn66MqXtJZ1dNN56PxJwEMclyTx8c58HAiJOyisBwSvkOn/jz5qcaEWUZ4T4ZRH/paI2qE=
X-Received: by 2002:a05:6102:b11:b0:7d6:3d9a:4da2 with SMTP id
 ada2fe7eead31-7d7396157aemr20349789137.26.1796027788939; 
 Mon, 30 Nov 2026 00:36:28 -0800 (PST)
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com.
 [209.85.221.174]) by smtp.gmail.com with ESMTPSA id
 ada2fe7eead31-7d6e81cee49sm34552041137.8.2026.11.30.00.36.28
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 00:36:28 -0800 (PST)
Received: by mail-vk1-f174.google.com with SMTP id
 71dfb90a1353d-5eac319a6c2so6952667e0c.0
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 00:36:28 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErGBUSd1JXUr9ML3ydT9toXIErWAgxDxy0udNs9bapsST0Hj2Iz5HkxZx+KNz+Tg4s9f5Z2ReiIKb/E=@lists.freedesktop.org
X-Received: by 2002:a05:6122:4f9a:b0:5ec:b6d7:9c86 with SMTP id
 71dfb90a1353d-5ee8af4a6a9mr20982604e0c.18.1796027788396; Mon, 30 Nov 2026
 00:36:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1795094688.git.geert+renesas@glider.be>
 <awyaZluUxJKkStsG@x1g10>
In-Reply-To: <awyaZluUxJKkStsG@x1g10>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Mon, 30 Nov 2026 09:36:17 +0100
X-Gmail-Original-Message-ID: <CAMuHMdW+QFNBpYPmBvPhXop9DFfOKk5Rtr8T1WX0O1UPok=kbw@mail.gmail.com>
X-Gm-Features: Aa3M54ppsbAw07rxi7d6jCOCNz-g8XEpE29N79D0meWC2wdxWntNl2AIVEscFPY
Message-ID: <CAMuHMdW+QFNBpYPmBvPhXop9DFfOKk5Rtr8T1WX0O1UPok=kbw@mail.gmail.com>
Subject: Re: [PATCH 0/6] clk: Improve consumer field in debugfs clk_summary
To: Brian Masney <masneyb@kernel.org>
Cc: Aaro Koskinen <aaro.koskinen@iki.fi>,
 Andreas Kemnade <andreas@kemnade.info>, 
 Kevin Hilman <khilman@baylibre.com>, Roger Quadros <rogerq@kernel.org>, 
 Tony Lindgren <tony@atomide.com>, Russell King <linux@armlinux.org.uk>,
 Paul Walmsley <paul@pwsan.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Sandy Huang <hjc@rock-chips.com>, 
 =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
 Ulf Hansson <ulfh@kernel.org>, linux-clk@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-omap@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 dri-devel@lists.freedesktop.org, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Brian,

On Sun, 29 Nov 2026 at 22:35, Brian Masney <masneyb@kernel.org> wrote:
> On Thu, Nov 19, 2026 at 02:40:33PM +0100, Geert Uytterhoeven wrote:
> > When a driver uses of_clk_get_from_provider() to obtain clocks, the
> > latter show up as "deviceless" in the consumer column of the clk_summary
> > file in debugfs.
> >
> > This patch series aims to improve that, by introducing a new variant
> > dev_clk_get_from_provider() that also takes a consumer device.
> > When callers provide it, the consumer's name will be shown in the
> > clk_summary output.
> >
> > Sample clk_summary change snippet on R-Car H1 Marzen:
> >     - sata 1 1 0 62500000 0 0 50000 Y deviceless    of_clk_get_from_provider
> >     + sata 1 1 0 62500000 0 0 50000 Y fc600000.sata dev_clk_get_from_provider
> >
> > Overview:
> >   - The first patch removes the unused "dev" member from struct clk and
> >     the "dev" parameter from clk_hw_create_clk(): it felt wrong to add
> >     yet another user of clk_hw_create_clk() passing a useless device
> >     pointer,
> >   - The second patch introduces the new dev_clk_get_from_provider()
> >     function,
> >   - Patches 3-6 convert users to the new helper:
> >       - The Renesas clock patch was tested on R-Car H1 and H3, and
> >       should work fine on other Renesas SoCs,
> >       - The Rockchip HDMI patch was only compile-tested, but is probably
> >       fine, too,
> >       - The OMAP2+ patch definitely needs testing,
> >       - The Renesas pmdomain patch depends on work in progress.
> >
> > This series has been tested on R-Car H1, H3, and X5H.
>
> Jerome and I reviewed the core changes on patches 1 and 2. Feel free
> to add those to the Renesas clk tree if you'd like.

I had planned to send a v2 with an "of_"-prefix added to
dev_clk_get_from_provider(), and the OMAP2+ patch dropped.
Thanks!

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
