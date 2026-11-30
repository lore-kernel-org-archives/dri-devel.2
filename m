Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 841DA606A33A
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 20:36:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=R4Jwf1Q1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E777110E087;
	Mon, 30 Nov 2026 20:36:07 +0000 (UTC)
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5557310F45D
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 20:36:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
 Reply-To:Content-ID:Content-Description;
 bh=BAXKv6XViuBwr63ApfyeFS2CBHiTFGso25jjIZELzfc=; t=1796070961; x=1797280561; 
 b=R4Jwf1Q1a0cRb9MbTpQBY4v5CVVWHxoQSjYMZ7t/uroVMAqmzaEmF+u5qmSjPqBjlDKXyWnTdfq
 bv46XDgHNDtETAFG46PqRLkYVOWPqonIOm8Q4ztjKK0wMYIew/zvZrY4e45htpTw23J4C230bQGtj
 Z1NguCU+9QbGK2bpuLa6ONF+ifS/SyaTO/R58fGAcpKJNsb380VLxKmL+zFF0+HcmDi23RacseU70
 GkLP3QDh0faMJdHoCpYYY6kMXEDkcXXP52S46AKDQfPeFJCfN+e5mRL5NckuF+wSDOWIxaQpXfhSa
 qno2TRl6uf+kkESIXuGAAhAULHpeR4WtSfBw==;
Date: Mon, 30 Nov 2026 21:35:53 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: sashiko-reviews@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 imx@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org,
 Frank.Li@kernel.org, lee@kernel.org
Subject: Re: [PATCH 2/4] video: backlight: Add Awinic AW99703
Message-ID: <20261130213553.344cb78c@kemnade.info>
In-Reply-To: <aw3aMx2A5I7o79m2@SMW015318>
References: <20261130-bl-aw99703-upstr-v1-0-986a15505ad7@kemnade.info>
 <20261130-bl-aw99703-upstr-v1-2-986a15505ad7@kemnade.info>
 <sashiko-outbox-241908@kernel.org> <aw3aMx2A5I7o79m2@SMW015318>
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 14:18:59 -0600
Frank Li <Frank.li@oss.nxp.com> wrote:

> On Mon, Nov 30, 2026 at 07:24:56PM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 11 potential
> > issues to consider:
> > - [High] backlight: aw99703: wrong pointer in PTR_ERR() in
> >   aw99703_probe()
> > - [Medium] backlight: aw99703: extra zero typo in ovp_level_vals[] table
> > - [Medium] backlight: aw99703: unchecked aw99703_get_dt_data() in
> >   aw99703_probe()
> > - [Medium] backlight: aw99703: error code overwritten in runtime PM
> >   rollback paths
> > - [Medium] backlight: aw99703: ignored error returns in init, resume,
> >   and brightness
> > - [Medium] backlight: aw99703: I2C access while suspended in
> >   aw99703_set_brightness()
> > - [Medium] backlight: aw99703: PM state desync and unlocked resume in
> >   aw99703_set_brightness()
> > - [Medium] backlight: aw99703: leaked PM and vin regulator enable on
> >   active driver unbind
> > - [Medium] backlight: aw99703: SET_RUNTIME_PM_OPS() without pm_ptr()
> >   breaks !CONFIG_PM
> > - [Low] backlight: aw99703: recursive standby write in
> >   aw99703_set_brightness() on resume
> > - [Low] backlight: aw99703: positional i2c_device_id initializer and
> >   dead struct fields
> > --  
> 
> Please these issues
> 
I think I will just drop that RPM stuff, have just system suspend and
disable that fade out stuff for now. It can come later maybe with a sysfs
proper interface.

Regards,
Andreas
