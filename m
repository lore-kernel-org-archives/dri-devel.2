Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C4D6606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 21:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=mWkhl9/9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 118921122B8;
	Tue, 15 Dec 2026 21:16:26 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E91881122B8
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 21:16:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
 Reply-To:Content-ID:Content-Description;
 bh=VI9Wn3qWGsPTuQH/dJizC0DXw6IA7owtNsyNq+/uiyE=; t=1797369379; x=1798578979; 
 b=mWkhl9/9eDBef7CU5WSMPIFCwfw6YiEunpyBBAOoPFPWJQKPpOz5Mx4i0RvEvV0Mi42/MvepqAO
 49qlIUR/wN9wQF7unBRLLFWixgzY45uCFA+qLaswe6FQy8GeLbl7OKVdTeRdBnHhgi+cVNR2wn+i3
 NgTi51XDKuI6Pr395N93fNiRgIx6zu8DWKpsgNQdoxEqgVIDxcX6t3bgfrSuPqbpNU7NLndRBoJ2R
 YaThWruBzlRy5wIknSb0k2pkpblZny33vhnkTl3hpioGT4v3/RfbGErlaG4YS86dH1O29byWJMnkp
 JoYToxuX70ytPlICZCe9WoW9s0/xKiQCoANA==;
Date: Tue, 15 Dec 2026 22:16:07 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Rob Herring <robh@kernel.org>
Cc: Luka Panio <lukapanio@gmail.com>, lee@kernel.org, danielt@kernel.org,
 jingoohan1@gmail.com, pavel@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, deller@gmx.de, griffin@kroah.com,
 junjie.cao@linux.dev, mitltlatltl@gmail.com,
 dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org,
 devicetree@vger.kernel.org, linux-fbdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/6] dt-bindings: leds: backlight: Add Awinic AW99703
 backlight
Message-ID: <20261215221607.54a2686e@kemnade.info>
In-Reply-To: <20261215205028.GA2963397-robh@kernel.org>
References: <20261205005118.884885-1-lukapanio@gmail.com>
 <20261205005118.884885-3-lukapanio@gmail.com>
 <20261215205028.GA2963397-robh@kernel.org>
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 14:50:28 -0600
Rob Herring <robh@kernel.org> wrote:

[...]
> > +  label:
> > +    description:
> > +      Name of the backlight device, e.g. to tell several AW99703 on one board
> > +      apart.  
> 
> Based on the name you used below, shouldn't there be a link from the 
> panel to this node and that will tell you which device is which.
> 
There is one panel, two backlights, so you can adjust color temperature. There
is a similar pattern in e60k02.dtsi.

That is the intended use case:
https://lore.kernel.org/lkml/20261204-bl-aw99703-upstr-v3-3-b98b78720ac2@kemnade.info/

We do not have something better to describe such. Also there is no description
anywhere that these backlights are not needed to be turned on to see anything.

drm-driver/Panel it now almost top on my upstream-todo list and I am now starting
to have to courage to tackle it.

Regards,
Andreas
