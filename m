Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97CEF606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 15:27:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=i5nUU5f6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 06B4310E171;
	Wed, 30 Dec 2026 15:27:54 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E2ECF10E171
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 15:27:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
 Reply-To:Content-ID:Content-Description;
 bh=H4tcE1YIBGPGyuQdrQi6q8ZiXr4pHXv/nkOVrDPoing=; t=1798644467; x=1799854067; 
 b=i5nUU5f6OTQSzS9ABtgb+HoNF0oRHga7ZxsnEM+I/gcTD22Is9AwNzQpLREA447ozdl7EwIPb4Y
 DDC60jgFpZiv12bERAFKkZoWfvDDDiwwj4xVsAJOz6G5favTSmmwLCCdkfHTRI8J9VVC9eOsPkoLD
 J+eEggn8OUWDBVeBXPSeteqyhC9X8ulLOdueD6Eb2k+aoMieNA83BQ3FIULC8xq6FRn21MeZbAUfY
 AU29sIpNj78ftc3yFOZQmkWInIgI5/NCJOfUXZTHcLMrJj/xxq+MKSe/Hc46hrbglD4Pb5m7KlTOe
 jUhIY/iZ8h4YdqKOzKJsEq5UfEmOWdMy6nrQ==;
Date: Wed, 30 Dec 2026 16:27:35 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Luka Panio <lukapanio@gmail.com>
Cc: lee@kernel.org, danielt@kernel.org, jingoohan1@gmail.com,
 pavel@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 deller@gmx.de, griffin@kroah.com, junjie.cao@linux.dev,
 mitltlatltl@gmail.com, dri-devel@lists.freedesktop.org,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/6] dt-bindings: leds: backlight: Add Awinic AW99703
 backlight
Message-ID: <20261230162735.60e64877@kemnade.info>
In-Reply-To: <20261228173021.55758-1-lukapanio@gmail.com>
References: <20261205105528.33771db4@kemnade.info>
 <20261228173021.55758-1-lukapanio@gmail.com>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 28 Dec 2026 18:30:21 +0100
Luka Panio <lukapanio@gmail.com> wrote:

> On Sat, 5 Dec 2026 10:55:28 +0100, Andreas Kemnade wrote:
> >> +  awinic,pwm-input:
> >> +    description:
> >> +      The PWM input pin is connected and its duty cycle is combined with the
> >> +      brightness set over I2C.
> >> +    type: boolean
> >> +  
> > Hmm, shouln't this be a type object and a phandle for a pwm intput.
> > But no idea what is a sane way to translate brightness input into pwm
> > duty cycle and brightness register setting.
> > The driver can just ignore that for now.  
> 
> Neither the Nexphone nor the Kobo uses the PWM input, so
> for v3 I can drop the property and the driver will keep the PWM input
> disabled, if you prefer that? If a board needs it later, it can be added as a proper
> "pwms" phandle together with a way to split the brightness between the
> two.
> 
Quoting writing-bindings.rst:
- DO attempt to make bindings complete even if a driver doesn't support some
  features. For example, if a device has an interrupt, then include the
  'interrupts' property even if the driver is only polled mode.

so as long as we know how to describe it, then add it. So I would
say a pwms phandle now in the bindings, but the code does not need to do
anything now. We cannot test it now anyways.

Regards,
Andreas
