Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 491A1606A322
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 12:16:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=LB70Gp9K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C5F210E058;
	Sat,  5 Dec 2026 12:16:19 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F008C10E058
 for <dri-devel@lists.freedesktop.org>; Sat,  5 Dec 2026 12:16:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
 Reply-To:Content-ID:Content-Description;
 bh=9w99WITR3V9JyVLOMOFVtLBrp6hMVfhfkhVzOZjF4YI=; t=1796472972; x=1797682572; 
 b=LB70Gp9KQrRRmuSGPdZq3V+CqMyeK6NQWEIBscVxFkrUniAziuxBwVoQwjwG/C2QaiYDrDRL/MN
 B+otTg0uHWY2AFHX7TtwowSMzqp+E6qzQZMTJc1lgPWfmWlHMfBGKaJ5jhC6ahQGwl3NQa7AYtO7E
 kLNGiQ2W70uSS1nNq7fNwKPmMSiBRD6Q3i1Xu3bC6YCuUngalY6Y8TNlconof4p7XhckNHrL93NGR
 6hsPPvV1KVw12RibencS1XvTta0JXBSrcCtd9KyJKWXjROD/aN/6kj0OE+XmseZGr7JNkhsosIfPe
 zoxuAhDwyyDpA2NMB3q589ekUQyLo2d9h2Lw==;
Date: Sat, 5 Dec 2026 13:16:01 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Luka Panio <lukapanio@gmail.com>
Cc: lee@kernel.org, danielt@kernel.org, jingoohan1@gmail.com,
 pavel@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 deller@gmx.de, griffin@kroah.com, junjie.cao@linux.dev,
 mitltlatltl@gmail.com, dri-devel@lists.freedesktop.org,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/6] backlight: aw99706: Add Awinic AW99703 support
Message-ID: <20261205131601.37d78f97@kemnade.info>
In-Reply-To: <20261205005118.884885-1-lukapanio@gmail.com>
References: <20261205005118.884885-1-lukapanio@gmail.com>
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

On Sat,  5 Dec 2026 01:51:12 +0100
Luka Panio <lukapanio@gmail.com> wrote:

> The Awinic AW99703 is a 3-channel WLED driver with an integrated boost
> converter and 11-bit brightness control over I2C, used for the panel
> backlight of the Nexphone (QCM6490).
> 
A general word to the process here:
My devicetree has something like this:

&i2c1 {
        pinctrl-names = "default","sleep";
        pinctrl-0 = <&pinctrl_i2c1>;
        pinctrl-1 = <&pinctrl_i2c1_sleep>;
        clock-frequency = <100000>;
        status = "okay";

        /* backlight aw99703 at 0x36 */
};

The idea is to describe the hardware as good as possible, as well as indicating
a source of possible testes and helpers. I buy the device after having the
impression that I could do what I want to do with it. Then I put together things
and am happy if they compile and basically work. Then I replace drivers with
cleaner ones.

I am wondering if the process can be more automated to that comments like that
would lead to being automatically added in driver submissions.

> As suggested on v1, this version adds the AW99703 to the existing aw99706
> driver instead of adding a new one. The two chips share the programming
> model but have different register maps, so the driver is first converted
> to per-chip data. Following the binding review, the AW99703 binding uses
> the standard led-sources and led-max-microamp properties, and the
> AW99706 binding gains led-max-microamp as well, with the vendor
> awinic,iled-max-microamp property deprecated but still read.
> 
> Patch 3 is a fix for the existing driver: the chip ID was read before
> HWEN was asserted.
> 
> Andreas, your Kobo Clara 2e series [1] adds a separate aw99703 driver
> and binding for the same chip. Hopefully we can settle  on 1 driver,
> please test this driver and let me know if it works for you, or you
> have any other ideas.
> 
I added the led-sources property and tested:

Issues found:
- After booting I found that backlight in sysfs is set to 1023, but
  backlight is off. After a suspend resume
  cycle, backlight is on. Test was done from a minimal initramfs system without
  any userspace controlling the backlight
  Expected behaviour: brightness value in sysfs matches the hardware
  state and is the same before and after suspend.
- hwen/regulator stays on even when backlight is off 
  (can be solved after this series is in with a bit more thought)

Regards,
Andreas
