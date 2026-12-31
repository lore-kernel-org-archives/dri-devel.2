Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3943A606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 15:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=gjLelrMk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7B20D10E3F5;
	Thu, 31 Dec 2026 15:41:40 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A260310E41E
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 15:41:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
 Reply-To:Content-ID:Content-Description;
 bh=k2c1mL9l7nRRrjIgRnQeGBaIG70UyLBqCpnOz27hsJE=; t=1798731693; x=1799941293; 
 b=gjLelrMkO9HrBwgzAR+b6nl0IjmEv+Ee/JjZtNBe3Tcr0ufgu6zE4XEi2nz8NW+5PLz4DldoIV5
 ymlEuxaFgtVUdTQsQMGevjlZ2exlD1BbWbcpU1Jtc7EXCD6i0sTObjFmOnkFWVtHU1orv8Yk14ili
 6Nxg2WI8mcEtw3mOhj86RRQNtq5CNy3ODmTbicgvSvHh3f+WKuRCkegJh42Igz8LFmdGp8NCE6/WJ
 Ec4XmljGWQOPg3rbIxNiyE+3AUrTTczOoHKvKmMQe+BLgtcVJDb1Lv0Mw6d0yprR/aIqSn82GlYsZ
 sajDhtgaZUUgNpAc5YsnK+gYyfCyipOzH23w==;
Date: Thu, 31 Dec 2026 16:41:06 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang
 <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann
 <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Andrzej Hajda
 <andrzej.hajda@intel.com>, Robert Foss <rfoss@kernel.org>, Laurent Pinchart
 <Laurent.pinchart@ideasonboard.com>, Jonas Karlman <jonas@kwiboo.se>,
 Jernej Skrabec <jernej.skrabec@gmail.com>, Luca Ceresoli
 <luca.ceresoli@bootlin.com>, Marek Vasut <marex@denx.de>, Aaro Koskinen
 <aaro.koskinen@iki.fi>, Kevin Hilman <khilman@baylibre.com>, Roger Quadros
 <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>, hns@goldelico.com,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-omap@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 01/11] dt-bindings: display: panel: Add panel for
 Epson Moverio BT-200
Message-ID: <20261231164106.3834a9ca@kemnade.info>
In-Reply-To: <39d05f3b-1954-4a32-beda-38bf04841e67@kernel.org>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
 <20261228-b2-panel-via-bridge-v2-1-d33db8c0c0b5@kemnade.info>
 <20261229-hairy-blue-seagull-af8556@quoll>
 <20261229104013.1f715b7b@kemnade.info>
 <39d05f3b-1954-4a32-beda-38bf04841e67@kernel.org>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 29 Dec 2026 14:01:00 +0100
Krzysztof Kozlowski <krzk@kernel.org> wrote:

> On 29/12/2026 10:40, Andreas Kemnade wrote:
> > On Tue, 29 Dec 2026 09:23:38 +0100
> > Krzysztof Kozlowski <krzk@kernel.org> wrote:
> >   
> >> On Mon, Dec 28, 2026 at 12:09:54PM +0100, Andreas Kemnade wrote:  
> >>> The Epson Moverio BT200 has two DPI panels with SPI control
> >>> input in its glasses. The chip is unknown and not feasible to
> >>> non-destructively find out more, so just add a more generic
> >>> compatible.
> >>>
> >>> Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
> >>> ---
> >>>  .../bindings/display/panel/epson,panel-bt200.yaml  | 52 ++++++++++++++++++++++
> >>>  1 file changed, 52 insertions(+)
> >>>     
> >>
> >> Feedback from Sashiko looks reasonable and I do not see it being
> >> responded to. Dropping from DT Patchwork.
> >>  
> > What do you expect? A new patch series within hours? A mail "I will change it"
> > within hours? I will send mails if I think something is questionable. and
> > include changes done in the cover letter?  
> 
> Sorry, it was just a template answer, of which indeed the "do not see
> ... " is not applicable. Goal was just to let you know the status in DT
> patchwork.
> 
Looking at MAINTAINERS, I see you are not only DT Maintainer, but also
for reset-gpio: So regarding shared gpio usage here, my plan was to defer
that problem (drop patch 9( and after
https://lore.kernel.org/lkml/eb0dd38d-b3b4-4131-bf40-7045c8b447c2@gmail.com/
is in, make reset-gpio use gpiolb of quirks (not needed for my usecase but
for backwards compatible with broken DT, see
4d6d0a4639a335df10598e6a4373299bc3f167c0) and convert the bridge driver to
use a reset controller rather than direct GPIO to avoid any side effects
of enabling HAVE_SHARED_GPIOS. Do you agree with that idea?

Regards,
Andreas
